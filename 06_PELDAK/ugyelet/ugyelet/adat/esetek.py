"""Amit az esetekkel tenni lehet. Itt nincs Reflex: sima függvények, sima válaszok."""

# #resz sor
import math
from collections.abc import Sequence
from dataclasses import dataclass, field
from datetime import timedelta
from typing import Any

from sqlalchemy import Select, func, or_, select, update
from sqlalchemy.orm import selectinload

from .kapcsolat import Kapcsolat
from .modellek import Bejegyzes, Eset, most

LAPMERET = 8


@dataclass
class Sor:
    """Egy eset, ahogy a tábla mutatja. Csak kész, kiírható adat."""

    id: int = 0
    cim: str = ""
    hely: str = ""
    allapot: str = ""
    surgos: bool = False
    felelos: str = ""
    mikor: str = ""


@dataclass
class Oldal:
    """Egy lapnyi sor, és hogy összesen hány van, hány lapon."""

    sorok: list[Sor] = field(default_factory=list)
    ossz: int = 0
    lapok: int = 1


def sorra(e: Eset) -> Sor:
    return Sor(e.id, e.cim, e.hely, e.allapot, e.surgos, e.felelos.nev if e.felelos else "", e.mikor.isoformat())
# #vege


# #resz lista
def szukit(q: Select[Any], szuro: str, keres: str) -> Select[Any]:
    if szuro == "nyitott":
        q = q.where(Eset.allapot != "kesz")
    elif szuro != "mind":
        q = q.where(Eset.allapot == szuro)
    if keres:
        q = q.where(or_(Eset.cim.contains(keres, autoescape=True), Eset.hely.contains(keres, autoescape=True)))
    return q


async def lista(szuro: str = "nyitott", keres: str = "", lap: int = 1) -> Oldal:
    """Egy lapnyi eset: a sürgős elöl, utána a legfrissebb."""
    q = szukit(select(Eset), szuro, keres).options(selectinload(Eset.felelos))
    q = q.order_by(Eset.surgos.desc(), Eset.mikor.desc(), Eset.id.desc())
    async with Kapcsolat() as k:
        ossz = await k.scalar(szukit(select(func.count(Eset.id)), szuro, keres)) or 0
        sorok = await k.scalars(q.limit(LAPMERET).offset((lap - 1) * LAPMERET))
        return Oldal([sorra(e) for e in sorok], ossz, max(1, math.ceil(ossz / LAPMERET)))
# #vege


async def egy(szam: int) -> Eset | None:
    async with Kapcsolat() as k:
        return await k.scalar(select(Eset).where(Eset.id == szam).options(selectinload(Eset.felelos), selectinload(Eset.bejegyzesek)))


async def uj(cim: str, hely: str, leiras: str, *, surgos: bool = False, kep: str = "", bejelento: int | None = None) -> int:
    async with Kapcsolat() as k:
        e = Eset(cim=cim, hely=hely, leiras=leiras, surgos=surgos, kep=kep, bejelento_id=bejelento)
        k.add(e)
        await k.commit()
        return e.id


# #resz atvesz
async def atvesz(szam: int, ember_id: int, nev: str) -> bool:
    """Igaz, ha sikerült. Ha ketten nyúlnak érte egyszerre, csak az egyik kap igazat."""
    async with Kapcsolat() as k:
        r = await k.execute(update(Eset).where(Eset.id == szam, Eset.allapot == "uj").values(allapot="folyamatban", felelos_id=ember_id).returning(Eset.id))
        if r.first() is None:
            return False
        k.add(Bejegyzes(eset_id=szam, ki=nev, szoveg="Átvettem."))
        await k.commit()
        return True
# #vege


async def lezar(szam: int, nev: str, szoveg: str) -> bool:
    async with Kapcsolat() as k:
        r = await k.execute(update(Eset).where(Eset.id == szam, Eset.allapot != "kesz").values(allapot="kesz", lezarva=most()).returning(Eset.id))
        if r.first() is None:
            return False
        k.add(Bejegyzes(eset_id=szam, ki=nev, szoveg=szoveg or "Lezárva."))
        await k.commit()
        return True


async def bejegyez(szam: int, nev: str, szoveg: str) -> None:
    async with Kapcsolat() as k:
        k.add(Bejegyzes(eset_id=szam, ki=nev, szoveg=szoveg))
        await k.commit()


# #resz szamok
async def helyenkent() -> list[dict[str, str | int]]:
    """Helyenként a nyitott és a kész esetek száma, a grafikonnak."""
    kesz = func.sum(func.iif(Eset.allapot == "kesz", 1, 0))
    async with Kapcsolat() as k:
        r = await k.execute(select(Eset.hely, func.count(Eset.id), kesz).group_by(Eset.hely).order_by(func.count(Eset.id).desc()))
        return [{"hely": h, "nyitott": o - z, "kesz": z} for h, o, z in r.all()]
# #vege


async def mind_adagban(adag: int = 50) -> list[Sequence[Eset]]:
    async with Kapcsolat() as k:
        s = (await k.scalars(select(Eset).options(selectinload(Eset.felelos)).order_by(Eset.id))).all()
        return [s[i : i + adag] for i in range(0, len(s), adag)]


async def regota_var(perc: int) -> int:
    """Hány sürgős eset vár átvételre ennyi ideje."""
    async with Kapcsolat() as k:
        return await k.scalar(select(func.count(Eset.id)).where(Eset.allapot == "uj", Eset.surgos, Eset.mikor < most() - timedelta(minutes=perc))) or 0
