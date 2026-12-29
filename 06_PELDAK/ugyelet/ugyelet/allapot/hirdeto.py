"""Az élő tábla: ami minden megnyitott lapra egyszerre érvényes."""

# #resz hirdeto
import reflex as rx

from .belepes import Belepes

TABLA = "tabla"


class Hirdeto(rx.SharedState):
    valtozat: int = 0
    _itt: dict[str, str] = {}

    @rx.var
    def nezok(self) -> list[str]:
        return sorted(set(self._itt.values()))

    def szol(self) -> None:
        """Valami változott az esetek között. Nem esemény: böngészőből nem hívható."""
        self.valtozat += 1

    @rx.event
    async def csatlakozik(self):
        """Fölírja ezt a fület a nézők közé, és kihúzza, akit egy újraindítás ott felejtett."""
        nev = (await self.get_state(Belepes)).nev
        kozos = self if self._linked_to else await self._link_to(TABLA)
        kapcsolatok = rx.get_token_manager()
        maradt = {j: n for j, n in kozos._itt.items() if await kapcsolatok.is_token_connected(j)}
        kozos._itt = maradt | {self.router.session.client_token: nev or "vendég"}
        return Hirdeto.figyel

    @rx.event(background=True)
    async def figyel(self):
        """Kihúzza, ha a kapcsolat megszakad."""
        jel = self.router.session.client_token
        await rx.get_token_manager().when_token_disconnects(jel).wait()
        async with self:
            self._itt.pop(jel, None)
# #vege
