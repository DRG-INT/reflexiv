"""Az állapotréteg: valódi események, böngésző nélkül."""

import asyncio


# #resz elo
def test_ami_az_egyik_fulon_tortenik_a_masikon_is_latszik(ful):
    from ugyelet.allapot.hirdeto import Hirdeto
    from ugyelet.allapot.tabla import Tabla

    akos, emese = ful("akos"), ful("emese")
    akos(Hirdeto.csatlakozik)
    emese(Hirdeto.csatlakozik)
    elotte = emese.latja(Hirdeto.valtozat)
    akos(Tabla.frissit)
    uj = next(s for s in akos.latja(Tabla.oldal)["sorok"] if s["allapot"] == "uj")

    akos(Tabla.atvesz(uj["id"]))

    assert emese.latja(Hirdeto.valtozat) == elotte + 1
    assert {"Balla Ákos", "Nyári Emese"} <= set(emese.latja(Hirdeto.nezok))
# #vege


# #resz jog
def test_lako_nem_vehet_at_esetet(ful):
    from ugyelet.adat import esetek
    from ugyelet.allapot.tabla import Tabla

    janka = ful("janka")
    szam = asyncio.run(esetek.uj("Próba", "Udvar", ""))
    janka(Tabla.atvesz(szam))
    assert asyncio.run(esetek.egy(szam)).allapot == "uj"
    assert "error" in janka.parancsok[-1].payload["function"]


def test_a_hirdeto_nem_kurtolheto_a_bongeszobol():
    from ugyelet.allapot.hirdeto import Hirdeto

    assert set(Hirdeto.event_handlers) == {"csatlakozik", "figyel", "setvar"}
# #vege


# #resz fek
def test_a_hatodik_kiserletet_mar_nem_nezi_meg(ful):
    from ugyelet.adat.minta import JELSZO
    from ugyelet.allapot.belepes import Belepes

    f = ful()
    for jelszo in ["rossz"] * 5 + [JELSZO]:
        f(Belepes.belep({"email": "reka@ugyelet.example", "jelszo": jelszo}))
    assert f.latja(Belepes.nev) == ""
    assert "Túl sok" in f.latja(Belepes.hiba)
    f(Belepes.belep({"email": "bence@ugyelet.example", "jelszo": JELSZO}))
    assert f.latja(Belepes.nev)
# #vege


def test_lapozas_nem_szalad_tul(ful):
    from ugyelet.allapot.tabla import Tabla

    f = ful()
    f(Tabla.szur("mind"))
    for _ in range(12):
        f(Tabla.lapoz(1))
    assert f.latja(Tabla.lap) == f.latja(Tabla.oldal)["lapok"] == 8
    f(Tabla.keress("lift"))
    assert f.latja(Tabla.lap) == 1


# #resz kivitel
def test_a_kivitelben_nincs_keplet(ful):
    from ugyelet.allapot.szamok import Szamok, vedett

    assert vedett("=HYPERLINK(1)").startswith("'")
    akos = ful("akos")
    akos(Szamok.kivitel)
    akos.varj(0.5)
    assert akos.latja(Szamok.kesz) == 100
    assert akos.parancsok[-1].name.endswith("_download")
# #vege


def test_rossz_urlap_visszajon(ful):
    from ugyelet.allapot.bejelentes import Bejelentes

    f = ful()
    f(Bejelentes.elkuld({"cim": " x ", "hely": "Hold", "leiras": ""}))
    assert set(f.latja(Bejelentes.hibak)) == {"cim", "hely"}
    assert f.parancsok == []
