"""Apró, többször használt darabok."""

from typing import Any

import reflex as rx

# #resz jelveny
FELIRAT: dict[str, tuple[str, Any]] = {"uj": ("Új", "ruby"), "folyamatban": ("Folyamatban", "amber"), "kesz": ("Kész", "grass")}


def jelveny(allapot: str | rx.Var[str]) -> rx.Component:
    """A három állapot három színe. A felirat is ott van, a szín csak segít."""
    return rx.match(
        allapot,
        *[(k, rx.badge(felirat, color_scheme=szin, variant="soft")) for k, (felirat, szin) in FELIRAT.items()],
        rx.badge(allapot, color_scheme="gray"),
    )
# #vege


# #resz mikor
def mikor(ido: str | rx.Var[str]) -> rx.Component:
    """„4 perce”: a böngésző órája és nyelve szerint, a kiszolgáló nélkül."""
    return rx.text(rx.moment(ido, from_now=True, locale="hu"), size="2", color_scheme="gray", as_="span")
# #vege


def ures(szoveg: str) -> rx.Component:
    return rx.callout(szoveg, icon="moon", color_scheme="gray", width="100%")
