"""Jelszó, belépőjegy, szerep."""

# #resz jelszo
import asyncio
import base64
import hashlib
import hmac
import os
import secrets
from datetime import timedelta

from sqlalchemy import delete, func, select

from .kapcsolat import Kapcsolat
from .modellek import Ember, Jegy, Kudarc, most

NAPOK = 14


def zar(jelszo: str) -> str:
    """Sózott scrypt-lenyomat. Ugyanaz a jelszó kétszer kétféle szöveget ad."""
    so = os.urandom(16)
    k = hashlib.scrypt(jelszo.encode(), salt=so, n=2**14, r=8, p=5, maxmem=64 * 2**20)
    return base64.b64encode(so + k).decode()


def nyit(jelszo: str, zart: str) -> bool:
    b = base64.b64decode(zart)
    k = hashlib.scrypt(jelszo.encode(), salt=b[:16], n=2**14, r=8, p=5, maxmem=64 * 2**20)
    return hmac.compare_digest(k, b[16:])
# #vege


def lenyomat(titok: str) -> str:
    return hashlib.sha256(titok.encode()).hexdigest()


_SENKI = zar(secrets.token_hex())  # ismeretlen e-mailnél is ugyanannyi ideig számolunk


# #resz fek
class TulSok(Exception):
    """Ugyanarról a gépről, ugyanazzal a címmel túl sokszor."""


async def _szamol(kulcs: str, hatar: int = 5) -> None:
    """Előbb fölírja a kísérletet, aztán számol. Így egyszerre érkezők sem csúsznak át."""
    async with Kapcsolat() as k:
        await k.execute(delete(Kudarc).where(Kudarc.mikor < most() - timedelta(minutes=15)))
        k.add(Kudarc(kulcs))
        await k.commit()
        if (await k.scalar(select(func.count(Kudarc.id)).where(Kudarc.kulcs == kulcs)) or 0) > hatar:
            raise TulSok
# #vege


# #resz belep
async def belep(email: str, jelszo: str, ip: str = "") -> str | None:
    """Új belépőjegy titka, vagy semmi, ha nem stimmel."""
    kulcs = lenyomat(f"{email.strip().lower()}|{ip}")
    await _szamol(kulcs)
    async with Kapcsolat() as k:
        e = await k.scalar(select(Ember).where(Ember.email == email.strip().lower()))
        jo = await asyncio.to_thread(nyit, jelszo, e.jelszo if e else _SENKI)
        if e is None or not jo:
            return None
        titok = secrets.token_urlsafe(32)
        await k.execute(delete(Jegy).where(Jegy.lejar < most()))
        await k.execute(delete(Kudarc).where(Kudarc.kulcs == kulcs))
        k.add(Jegy(lenyomat=lenyomat(titok), ember_id=e.id, lejar=most() + timedelta(days=NAPOK)))
        await k.commit()
        return titok


async def kie(titok: str) -> Ember | None:
    """Kié ez a jegy? A lejárt és az ismeretlen egyformán senkié."""
    if not titok:
        return None
    async with Kapcsolat() as k:
        return await k.scalar(select(Ember).join(Jegy, Jegy.ember_id == Ember.id).where(Jegy.lenyomat == lenyomat(titok), Jegy.lejar > most()))
# #vege


async def kilep(titok: str) -> None:
    async with Kapcsolat() as k:
        await k.execute(delete(Jegy).where(Jegy.lenyomat == lenyomat(titok)))
        await k.commit()
