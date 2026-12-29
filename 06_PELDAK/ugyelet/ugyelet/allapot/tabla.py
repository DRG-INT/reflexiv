"""Az ügyeleti tábla: szűrés, keresés, lapozás, átvétel."""

# #resz tabla
import reflex as rx

from ..adat import esetek
from ..adat.esetek import Oldal
from .belepes import Belepes
from .hirdeto import Hirdeto


class Tabla(rx.State):
    szuro: str = "nyitott"
    keres: str = ""
    lap: int = 1
    oldal: Oldal = Oldal()

    @rx.event
    async def frissit(self):
        """Ez kérdezi le az adatbázist, más nem. A lap hívja, ha a `Hirdeto.valtozat` lép egyet."""
        self.oldal = await esetek.lista(self.szuro, self.keres.strip(), self.lap)
        self.lap = min(self.lap, self.oldal.lapok)
# #vege

    # #resz szures
    @rx.event
    def szur(self, mire: str | list[str]):
        self.szuro, self.lap = str(mire), 1
        return Tabla.frissit

    @rx.event
    def keress(self, mit: str):
        self.keres, self.lap = mit[:60], 1
        return Tabla.frissit

    @rx.event
    def lapoz(self, merre: int):
        self.lap = min(max(1, self.lap + (1 if merre > 0 else -1)), self.oldal.lapok)
        return Tabla.frissit
    # #vege

    # #resz atvesz
    @rx.event
    async def atvesz(self, szam: int):
        belepes = await self.get_state(Belepes)
        ember = await belepes._ki()
        if ember is None or ember.szerep == "lako":
            return rx.toast.error("Ezt csak ügyeletes teheti.")
        sikerult = await esetek.atvesz(szam, ember.id, ember.nev)
        (await self.get_state(Hirdeto)).szol()
        return None if sikerult else rx.toast.warning("Valaki megelőzött.")
    # #vege
