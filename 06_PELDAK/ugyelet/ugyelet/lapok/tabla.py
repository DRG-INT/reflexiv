"""A kezdőlap: az élő tábla."""

# #resz sor
import reflex as rx

from ..adat.esetek import Sor
from ..allapot.belepes import Belepes
from ..allapot.hirdeto import Hirdeto
from ..allapot.tabla import Tabla
from ..elemek.jelek import jelveny, mikor, ures
from ..elemek.keret import keret
from ..elemek.valtozaskor import valtozaskor


def sor(s: Sor) -> rx.Component:
    return rx.table.row(
        rx.table.row_header_cell(
            rx.link(s.cim, href=f"/eset/{s.id}"),
            rx.cond(s.surgos, rx.badge("sürgős", color_scheme="red", margin_left="var(--space-2)")),
        ),
        rx.table.cell(s.hely),
        rx.table.cell(jelveny(s.allapot)),
        rx.table.cell(mikor(s.mikor)),
        rx.table.cell(
            rx.cond(
                (s.allapot == "uj") & (Belepes.szerep != "") & (Belepes.szerep != "lako"),
                rx.button("Átveszem", size="1", on_click=Tabla.atvesz(s.id)),
                rx.text(s.felelos, size="2"),
            )
        ),
        align="center",
    )
# #vege


# #resz szuro
def szuro() -> rx.Component:
    return rx.flex(
        rx.segmented_control.root(
            rx.segmented_control.item("Nyitott", value="nyitott"),
            rx.segmented_control.item("Új", value="uj"),
            rx.segmented_control.item("Kész", value="kesz"),
            rx.segmented_control.item("Mind", value="mind"),
            value=Tabla.szuro,
            on_change=Tabla.szur,
        ),
        rx.input(
            rx.input.slot(rx.icon("search", size=16)),
            placeholder="Keresés címben, helyben",
            value=Tabla.keres,
            on_change=Tabla.keress,
            debounce_timeout=300,
            type="search",
            aria_label="Keresés",
            flex="1",
            min_width="12em",
        ),
        spacing="3",
        wrap="wrap",
        margin_bottom="var(--space-4)",
    )
# #vege


# #resz lap
def tabla() -> rx.Component:
    return keret(
        "Esetek",
        valtozaskor(mire=Hirdeto.valtozat, on_valtozas=Tabla.frissit),
        szuro(),
        rx.table.root(
            rx.table.header(rx.table.row(*[rx.table.column_header_cell(f) for f in ("Mi történt?", "Hol?", "Állapot", "Mikor?", "Ki viszi?")])),
            rx.table.body(rx.foreach(Tabla.oldal.sorok, lambda s: sor(s))),
            variant="surface",
        ),
        rx.cond(Tabla.oldal.ossz == 0, ures("Nincs ilyen eset.")),
        rx.flex(
            rx.button("Előző", variant="soft", disabled=Tabla.lap <= 1, on_click=Tabla.lapoz(-1)),
            rx.text(Tabla.lap, " / ", Tabla.oldal.lapok),
            rx.button("Következő", variant="soft", disabled=Tabla.lap >= Tabla.oldal.lapok, on_click=Tabla.lapoz(1)),
            rx.spacer(),
            rx.text(Tabla.oldal.ossz, " eset, nézi: ", Hirdeto.nezok.join(", "), size="2", color_scheme="gray"),
            spacing="3",
            align="center",
            margin_top="var(--space-4)",
            wrap="wrap",
        ),
        szeles="4",
    )
# #vege
