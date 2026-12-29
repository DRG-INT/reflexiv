"""Az adatréteg: sima függvények, Reflex nélkül."""

# #resz verseny
import asyncio

import pytest


def test_huszan_nyulnak_erte_egyikuke_lesz(haz):
    from ugyelet.adat import esetek

    async def huszan():
        szam = await esetek.uj("Próba", "Udvar", "")
        return await asyncio.gather(*[esetek.atvesz(szam, 1 + i % 5, f"{i}. kéz") for i in range(20)])

    assert sum(asyncio.run(huszan())) == 1
# #vege


@pytest.mark.parametrize(("szuro", "keres", "ossz"), [("mind", "", 60), ("mind", "lift", 5), ("mind", "100%", 0), ("mind", "_", 0)])
def test_szures(haz, szuro, keres, ossz):
    from ugyelet.adat import esetek

    assert asyncio.run(esetek.lista(szuro, keres)).ossz == ossz


# #resz ido
def test_az_idoben_benne_van_az_idozona(haz):
    from ugyelet.adat import esetek

    assert asyncio.run(esetek.lista()).sorok[0].mikor.endswith("+00:00")
# #vege


def test_a_jelszo_lenyomata_mindig_mas():
    from ugyelet.adat.emberek import nyit, zar

    a, b = zar("bodza"), zar("bodza")
    assert a != b
    assert nyit("bodza", a)
    assert not nyit("Bodza", b)
