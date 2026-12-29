"""Reakcióidő: ugyanaz a játék kétféle idegpályán."""

# #resz allapot
import asyncio
import random
import statistics
import time

import reflex as rx


class Meres(rx.State):
    """A kiszolgáló órájával: benne van a hálózat oda-vissza útja."""

    szin: str = "all"
    idok: list[int] = []
    helyi_idok: list[int] = []
    _zold: float = 0

    @rx.var
    def kozep(self) -> int:
        return round(statistics.median(self.idok)) if self.idok else 0

    @rx.var
    def helyi_kozep(self) -> int:
        return round(statistics.median(self.helyi_idok)) if self.helyi_idok else 0

    @rx.event(background=True)
    async def indit(self):
        async with self:
            self.szin, self._zold = "var", 0
        await asyncio.sleep(1 + random.random() * 2.5)
        async with self:
            if self.szin == "var":
                self.szin, self._zold = "most", time.perf_counter()

    @rx.event
    def allj(self):
        if self.szin == "most":
            self.idok.append(round(1000 * (time.perf_counter() - self._zold)))
        self.szin = "all"

    @rx.event
    def helyi_eredmeny(self, ezred: int):
        if ezred > 0:
            self.helyi_idok.append(ezred)
# #vege


# #resz helyi
helyi_szin = rx.client_state("all", name="helyi_szin")

INDIT = rx.call_script(f"window.stopper.indit({helyi_szin.global_set!s})")
ALLJ = rx.call_script(f"window.stopper.allj({helyi_szin.global_set!s})", callback=Meres.helyi_eredmeny)
# #vege


# #resz lap
SZINEK = {"all": ("Indítás", "var(--gray-4)"), "var": ("Várj a zöldre…", "var(--ruby-8)"), "most": ("MOST!", "var(--grass-9)")}


def mezo(cim: str, szin: rx.Var, indit: rx.event.EventType, allj: rx.event.EventType, kozep: rx.Var, db: rx.Var) -> rx.Component:
    return rx.vstack(
        rx.heading(cim, size="5"),
        rx.el.button(
            rx.match(szin, *[(k, felirat) for k, (felirat, _) in SZINEK.items()], ""),
            background=rx.match(szin, *[(k, hatter) for k, (_, hatter) in SZINEK.items()], "var(--gray-4)"),
            on_mouse_down=rx.cond(szin == "all", indit, allj),
            width="100%",
            height="220px",
            font_size="1.6em",
            border_radius="var(--radius-4)",
            custom_attrs={"data-szin": szin},
        ),
        rx.text(rx.cond(db > 0, f"középérték {kozep} ms, {db} mérésből", "még nincs mérés")),
        flex="1",
        min_width="280px",
    )


def lap() -> rx.Component:
    return rx.container(
        rx.script(src="/stopper.js"),
        rx.heading("Reakcióidő", size="8", margin_bottom="var(--space-5)"),
        rx.flex(
            mezo("A gerincvelőn át", Meres.szin, Meres.indit, Meres.allj, Meres.kozep, Meres.idok.length()),
            mezo("Helyi reflex", helyi_szin.value, INDIT, ALLJ, Meres.helyi_kozep, Meres.helyi_idok.length()),
            spacing="5",
            wrap="wrap",
        ),
        size="3",
        padding_top="var(--space-6)",
    )


app = rx.App(html_lang="hu")
app.add_page(lap, route="/", title="Reakcióidő")
# #vege
