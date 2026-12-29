"""Az Ügyelet: itt áll össze az alkalmazás."""

import logging
import secrets

import reflex as rx

from .allapot.belepes import Belepes
from .allapot.eset import EsetLap
from .allapot.szamok import Szamok
from .felulet import nyilvanos
from .lapok.bejelentes import bejelentes
from .lapok.belepes import belepes
from .lapok.eset import eset
from .lapok.szamok import szamok
from .lapok.tabla import tabla

naplo = logging.getLogger("ugyelet")


# #resz hibara
def hibara(exception: Exception) -> rx.event.EventSpec:
    """Ami az eseményekben elszáll: a részletek a naplóba, a látogatónak egy mondat és egy jel."""
    jel = secrets.token_hex(3)
    naplo.error("eseményhiba %s", jel, exc_info=exception)
    return rx.toast.error(f"Valami elromlott. Próbáld újra egy perc múlva. (Hibajel: {jel})")
# #vege


# #resz app
app = rx.App(
    backend_exception_handler=hibara,
    api_transformer=nyilvanos,
    html_lang="hu",
)
app.add_page(tabla, route="/", title="Ügyelet", description="Hibák és teendők a házban.", on_load=Belepes.megnez)
app.add_page(bejelentes, route="/bejelentes", title="Bejelentés | Ügyelet", on_load=Belepes.megnez)
app.add_page(eset, route="/eset/[szam]", title="Eset | Ügyelet", on_load=[Belepes.megnez, EsetLap.betolt])
app.add_page(szamok, route="/szamok", title="Számok | Ügyelet", on_load=[Belepes.megnez, Szamok.betolt])
app.add_page(belepes, route="/belepes", title="Belépés | Ügyelet")
# #vege
