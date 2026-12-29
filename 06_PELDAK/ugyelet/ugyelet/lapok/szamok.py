"""Grafikon és kivitel."""

# #resz szamok
import reflex as rx

from ..allapot.belepes import Belepes
from ..allapot.szamok import Szamok
from ..elemek.keret import keret


def grafikon() -> rx.Component:
    return rx.recharts.bar_chart(
        rx.recharts.bar(data_key="nyitott", name="nyitott", stack_id="a", fill=rx.color("ruby", 9)),
        rx.recharts.bar(data_key="kesz", name="kész", stack_id="a", fill=rx.color("gray", 7)),
        rx.recharts.x_axis(data_key="hely"),
        rx.recharts.y_axis(allow_decimals=False),
        rx.recharts.legend(),
        rx.recharts.graphing_tooltip(),
        data=Szamok.helyek,
        width="100%",
        height=320,
    )


def szamok() -> rx.Component:
    return keret(
        "Számok",
        grafikon(),
        rx.cond(
            Belepes.nev,
            rx.flex(
                rx.button("Táblázat készítése", loading=Szamok.megy, on_click=Szamok.kivitel),
                rx.cond(Szamok.megy, rx.progress(value=Szamok.kesz, width="12em")),
                spacing="4",
                align="center",
                margin_top="var(--space-5)",
            ),
        ),
    )
# #vege
