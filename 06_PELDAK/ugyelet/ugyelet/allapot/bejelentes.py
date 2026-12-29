"""Új bejelentés, fényképpel vagy anélkül."""

# #resz bejelentes
import asyncio
from typing import NotRequired, TypedDict

import reflex as rx

from ..adat import esetek, kepek
from .belepes import Belepes
from .hirdeto import Hirdeto

HELYEK = ["A lépcsőház", "B lépcsőház", "C lépcsőház", "Pince", "Padlás", "Udvar", "Porta"]


class Lap(TypedDict):
    cim: str
    hely: str
    leiras: str
    surgos: NotRequired[bool]


class Bejelentes(rx.State):
    hibak: rx.Field[dict[str, str]] = rx.field(default_factory=dict)
    kep: str = ""

    @rx.event
    async def elkuld(self, lap: Lap):
        cim, leiras = lap["cim"].strip(), lap["leiras"].strip()
        self.hibak = {}
        if not 3 <= len(cim) <= 120:
            self.hibak["cim"] = "3 és 120 betű között legyen."
        if lap["hely"] not in HELYEK:
            self.hibak["hely"] = "Válassz a listából."
        if len(leiras) > 2000:
            self.hibak["leiras"] = "Legfeljebb 2000 betű."
        if self.hibak:
            return None
        belepes = await self.get_state(Belepes)
        ember = await belepes._ki()
        szam = await esetek.uj(cim, lap["hely"], leiras, surgos=bool(lap.get("surgos")), kep=self.kep, bejelento=ember.id if ember else None)
        self.kep = ""
        (await self.get_state(Hirdeto)).szol()
        return rx.redirect(f"/eset/{szam}")
# #vege

    # #resz fenykep
    @rx.event
    async def fenykep(self, files: list[rx.UploadFile]):
        for f in files[:1]:
            try:
                adat = await f.read(kepek.MAXBAJT + 1)
                self.kep = await asyncio.to_thread(kepek.eltesz, adat)
                self.hibak.pop("kep", None)
            except kepek.RosszKep as h:
                self.hibak["kep"] = str(h)
        return rx.clear_selected_files("fenykep")
    # #vege
