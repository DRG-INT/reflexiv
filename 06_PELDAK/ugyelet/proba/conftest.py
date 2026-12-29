"""A próbák saját, ideiglenes adatbázissal és kép-mappával futnak."""

# #resz conftest
import asyncio
import os
import sys
from pathlib import Path

import pytest
import reflex as rx

GYOKER = Path(__file__).parents[1]
sys.path[:0] = [str(GYOKER), str(GYOKER.parent / "probapad")]


@pytest.fixture(scope="session", autouse=True)
def _kulon_mappa(tmp_path_factory):
    os.chdir(GYOKER)
    rx.config.get_config()  # az rxconfig.py innen látszik, a próba mappájából már nem
    os.chdir(tmp_path_factory.mktemp("ugyelet"))


@pytest.fixture
def haz(_kulon_mappa):
    """Frissen feltöltött ház, 60 esettel."""
    from ugyelet.adat.minta import feltolt

    asyncio.run(feltolt())
# #vege


# #resz belepve
@pytest.fixture
def ful(haz):
    """Függvény: `ful("akos")` egy belépett lap, `ful()` egy vendégé."""
    import ugyelet.ugyelet  # noqa: F401
    from probapad import Ful
    from ugyelet.adat.minta import JELSZO
    from ugyelet.allapot.belepes import Belepes

    def nyit(nev: str = "", cim: str = "/") -> Ful:
        f = Ful(cim, csendes=True)
        if nev:
            f(Belepes.belep({"email": f"{nev}@ugyelet.example", "jelszo": JELSZO}))
        f.parancsok.clear()
        return f

    return nyit
# #vege
