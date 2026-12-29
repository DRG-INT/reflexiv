"""Egy eset lapja."""

# #resz eset
import reflex as rx

from ..adat.esetek import Sor
from ..allapot.belepes import Belepes
from ..allapot.eset import EsetLap
from ..elemek.jelek import jelveny, mikor, ures
from ..elemek.keret import keret


def bejegyzes(b: dict[str, str]) -> rx.Component:
    return rx.card(rx.flex(rx.text(b["ki"], weight="bold", size="2"), mikor(b["mikor"]), spacing="2"), rx.text(b["szoveg"]), width="100%")


def adatok(fej: Sor) -> rx.Component:
    return rx.flex(
        rx.heading(fej.cim, size="5"),
        rx.flex(jelveny(fej.allapot), rx.text(fej.hely), mikor(fej.mikor), spacing="3", align="center"),
        rx.text(EsetLap.leiras, white_space="pre-wrap"),
        rx.cond(EsetLap.kep, rx.image(src="/kep/" + EsetLap.kep, alt="A bejelentő fényképe", max_width="100%", border_radius="var(--radius-3)")),
        rx.foreach(EsetLap.naplo, lambda b: bejegyzes(b)),
        rx.cond((Belepes.szerep != "") & (Belepes.szerep != "lako") & (fej.allapot != "kesz"), intezo()),
        direction="column",
        spacing="4",
    )


def intezo() -> rx.Component:
    return rx.form(
        rx.flex(
            rx.input(name="szoveg", placeholder="Mi történt azóta?", aria_label="Bejegyzés", flex="1"),
            rx.button("Beírom", type="submit"),
            rx.button("Lezárom", type="button", color_scheme="grass", on_click=EsetLap.lezar),
            spacing="3",
        ),
        on_submit=EsetLap.bejegyez,
        reset_on_submit=True,
    )


def eset() -> rx.Component:
    return keret("Eset", rx.cond(EsetLap.fej.id > 0, adatok(EsetLap.fej), ures("Nincs ilyen eset.")), szeles="2")
# #vege
