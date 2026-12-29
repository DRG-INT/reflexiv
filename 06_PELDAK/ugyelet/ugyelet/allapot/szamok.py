"""Grafikon és kivitel."""

# #resz szamok
import asyncio
import csv
import io

import reflex as rx

from ..adat import esetek
from .belepes import Belepes


class Szamok(rx.State):
    helyek: list[dict[str, str | int]] = []
    kesz: int = 0
    megy: bool = False

    @rx.event
    async def betolt(self):
        self.helyek = await esetek.helyenkent()
# #vege

    # #resz kivitel
    @rx.event(background=True)
    async def kivitel(self):
        """Táblázat az összes esetről. Közben a lap használható marad."""
        async with self:
            belepes = await self.get_state(Belepes)
            if self.megy or await belepes._ki() is None:
                return
            self.megy, self.kesz = True, 0
        try:
            adagok = await esetek.mind_adagban()
            ki = io.StringIO()
            w = csv.writer(ki, delimiter=";")
            w.writerow(["szám", "cím", "hely", "állapot", "felelős", "mikor"])
            for i, adag in enumerate(adagok, 1):
                w.writerows([e.id, vedett(e.cim), vedett(e.hely), e.allapot, e.felelos.nev if e.felelos else "", e.mikor.isoformat()] for e in adag)
                async with self:
                    self.kesz = 100 * i // len(adagok)
                await asyncio.sleep(0)
            yield rx.download(data=ki.getvalue().encode("utf-8-sig"), filename="esetek.csv")
        finally:
            async with self:
                self.megy = False


def vedett(cella: str) -> str:
    """A táblázatkezelő az `=`, `+`, `-`, `@` jellel kezdődő cellát képletnek venné."""
    return "'" + cella if cella[:1] in "=+-@\t\r" else cella
    # #vege
