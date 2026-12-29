"""Egy eset lapja: /eset/[szam]."""

# #resz eset
import reflex as rx

from ..adat import esetek
from ..adat.esetek import Sor
from .belepes import Belepes
from .hirdeto import Hirdeto


class EsetLap(rx.State):
    fej: Sor = Sor()
    leiras: str = ""
    kep: str = ""
    naplo: list[dict[str, str]] = []

    def _szam(self) -> int:
        """A cím utolsó tagja. Azt a látogató írja, ezért itt lesz belőle szám."""
        nyers = self.router.url.path.rstrip("/").rpartition("/")[2]
        return int(nyers) if nyers.isdecimal() else 0

    @rx.event
    async def betolt(self):
        e = await esetek.egy(self._szam())
        if e is None:
            self.fej = Sor()
            return
        self.fej, self.leiras, self.kep = esetek.sorra(e), e.leiras, e.kep
        self.naplo = [{"ki": b.ki, "szoveg": b.szoveg, "mikor": b.mikor.isoformat()} for b in e.bejegyzesek]
# #vege

    async def _ugyeletes(self) -> str:
        ember = await (await self.get_state(Belepes))._ki()
        return ember.nev if ember and ember.szerep != "lako" else ""

    # #resz bejegyez
    @rx.event
    async def bejegyez(self, lap: dict[str, str]):
        nev, szoveg = await self._ugyeletes(), lap.get("szoveg", "").strip()[:1000]
        if not nev:
            yield rx.toast.error("Ezt csak ügyeletes teheti.")
            return
        if szoveg:
            await esetek.bejegyez(self._szam(), nev, szoveg)
            yield EsetLap.betolt

    @rx.event
    async def lezar(self):
        nev = await self._ugyeletes()
        if not nev:
            yield rx.toast.error("Ezt csak ügyeletes teheti.")
            return
        if await esetek.lezar(self._szam(), nev, ""):
            (await self.get_state(Hirdeto)).szol()
        yield EsetLap.betolt
    # #vege
