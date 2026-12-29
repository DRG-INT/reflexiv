"""Új bejelentés űrlapja."""

# #resz mezo
import reflex as rx

from ..allapot.bejelentes import HELYEK, Bejelentes
from ..elemek.keret import keret


def mezo(felirat: str, nev: str, bevitel: rx.Component) -> rx.Component:
    """Felirat, beviteli elem és alatta a hiba, ha van."""
    return rx.el.label(
        rx.text(felirat, weight="medium", size="2", margin_bottom="var(--space-1)", as_="div"),
        bevitel,
        rx.cond(Bejelentes.hibak.contains(nev), rx.text(Bejelentes.hibak[nev], color_scheme="red", size="2", role="alert")),
        width="100%",
    )
# #vege


# #resz fenykep
def fenykep() -> rx.Component:
    return rx.flex(
        rx.upload(
            rx.text("Húzz ide egy fényképet, vagy kattints a választáshoz.", size="2"),
            id="fenykep",
            accept={"image/jpeg": [".jpg", ".jpeg"], "image/png": [".png"], "image/webp": [".webp"]},
            max_files=1,
            multiple=False,
            on_drop=Bejelentes.fenykep(rx.upload_files(upload_id="fenykep")),
            border="1px dashed var(--gray-8)",
            border_radius="var(--radius-3)",
            padding="1.5em",
            width="100%",
        ),
        rx.cond(Bejelentes.kep, rx.image(src="/kep/" + Bejelentes.kep, alt="A feltöltött kép", height="96px", border_radius="var(--radius-3)")),
        rx.cond(Bejelentes.hibak.contains("kep"), rx.text(Bejelentes.hibak["kep"], color_scheme="red", size="2", role="alert")),
        spacing="3",
        direction="column",
    )
# #vege


# #resz urlap
def bejelentes() -> rx.Component:
    return keret(
        "Új bejelentés",
        rx.form(
            rx.flex(
                mezo("Mi történt?", "cim", rx.input(name="cim", required=True, max_length=120, placeholder="Megállt a lift")),
                mezo("Hol?", "hely", rx.select(HELYEK, name="hely", default_value=HELYEK[0], width="100%")),
                mezo("Részletek", "leiras", rx.text_area(name="leiras", rows="5")),
                rx.text(rx.flex(rx.checkbox(name="surgos"), "Sürgős", spacing="2"), as_="label", size="2"),
                fenykep(),
                rx.button("Elküldöm", type="submit", size="3"),
                direction="column",
                spacing="4",
            ),
            on_submit=Bejelentes.elkuld,
            reset_on_submit=False,
        ),
        szeles="2",
    )
# #vege
