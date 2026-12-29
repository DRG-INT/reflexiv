"""Ki ül a böngésző előtt?"""

# #resz belepes
from typing import TypedDict

import reflex as rx

from ..adat import emberek
from ..adat.modellek import Ember


class BelepoLap(TypedDict):
    email: str
    jelszo: str


class Belepes(rx.State):
    jegy: str = rx.LocalStorage("", name="ugyelet_jegy", sync=True)
    nev: str = ""
    szerep: str = ""
    hiba: str = ""

    async def _ki(self) -> Ember | None:
        """A jegy tulajdonosa. Minden védett esemény ezt kérdezi meg, nem a `szerep` mezőt."""
        return await emberek.kie(self.jegy)

    @rx.event
    async def megnez(self):
        """Minden lap betöltésekor: ki ez?"""
        ember = await self._ki()
        self.nev, self.szerep = (ember.nev, ember.szerep) if ember else ("", "")
# #vege

    # #resz esemenyek
    @rx.event
    async def belep(self, lap: BelepoLap):
        self.hiba = ""
        try:
            titok = await emberek.belep(lap["email"], lap["jelszo"], self.router.session.client_ip)
        except emberek.TulSok:
            self.hiba = "Túl sok próbálkozás. Várj egy negyedórát."
            return
        if titok is None:
            self.hiba = "Nem jó az e-mail vagy a jelszó."
            return
        self.jegy = titok
        yield Belepes.megnez
        yield rx.redirect("/")

    @rx.event
    async def kilep(self):
        await emberek.kilep(self.jegy)
        self.reset()
        return rx.redirect("/belepes")

    @rx.event
    async def csak_belepve(self):
        if await self._ki() is None:
            return rx.redirect("/belepes")
    # #vege
