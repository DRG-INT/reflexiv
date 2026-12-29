"""Belépés."""

# #resz belepes
import reflex as rx

from ..allapot.belepes import Belepes
from ..elemek.keret import keret


def belepes() -> rx.Component:
    return keret(
        "Belépés",
        rx.form(
            rx.flex(
                rx.input(name="email", type="email", required=True, placeholder="E-mail", auto_complete="username", aria_label="E-mail"),
                rx.input(name="jelszo", type="password", required=True, placeholder="Jelszó", auto_complete="current-password", aria_label="Jelszó"),
                rx.cond(Belepes.hiba, rx.callout(Belepes.hiba, icon="triangle_alert", color_scheme="red", role="alert")),
                rx.button("Belépek", type="submit"),
                direction="column",
                spacing="3",
            ),
            on_submit=Belepes.belep,
        ),
        szeles="1",
    )
# #vege
