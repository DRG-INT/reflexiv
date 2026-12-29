"""Ami minden lapon ott van: fejléc, menü, szélesség."""

# #resz keret
from typing import Literal

import reflex as rx

from ..allapot.belepes import Belepes
from ..allapot.hirdeto import Hirdeto


def menupont(felirat: str, hova: str) -> rx.Component:
    return rx.link(felirat, href=hova, weight="medium", high_contrast=True)


def fejlec() -> rx.Component:
    return rx.flex(
        rx.link(rx.heading("Ügyelet", size="6", as_="span"), href="/", underline="none"),
        rx.flex(
            menupont("Tábla", "/"),
            menupont("Bejelentés", "/bejelentes"),
            menupont("Számok", "/szamok"),
            spacing="4",
        ),
        rx.spacer(),
        rx.cond(
            Belepes.nev,
            rx.flex(rx.text(Belepes.nev), rx.button("Kilépés", variant="soft", size="1", on_click=Belepes.kilep), spacing="3", align="center"),
            rx.link("Belépés", href="/belepes"),
        ),
        rx.color_mode.button(size="2", variant="ghost", aria_label="Világos vagy sötét"),
        spacing="5",
        align="center",
        wrap="wrap",
        padding_y="var(--space-4)",
    )


def keret(cim: str, *tartalom: rx.Component, szeles: Literal["1", "2", "3", "4"] = "3") -> rx.Component:
    return rx.container(
        fejlec(),
        rx.el.main(rx.heading(cim, size="7", margin_bottom="var(--space-4)"), *tartalom),
        size=szeles,
        padding_bottom="var(--space-8)",
        on_mount=Hirdeto.csatlakozik,
    )
# #vege
