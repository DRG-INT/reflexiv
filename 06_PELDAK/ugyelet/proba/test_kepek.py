"""Feltöltött kép: a rossz nem jut át, a jó sem változatlanul."""

import io
import re

import pytest
from PIL import Image


# #resz kepek
def png(meret=(3000, 200), **k) -> bytes:
    b = io.BytesIO()
    Image.new("RGB", meret, "teal").save(b, "PNG", **k)
    return b.getvalue()


def test_ujrarajzolva_veletlen_neven(haz):
    from ugyelet.adat import kepek

    nev = kepek.eltesz(png() + b"<script>alert(1)</script>")
    kesz = (kepek.MAPPA / nev).read_bytes()
    assert re.fullmatch(r"[0-9a-f]{24}\.jpg", nev)
    assert b"script" not in kesz
    assert Image.open(io.BytesIO(kesz)).size == (1600, 107)


@pytest.mark.parametrize("adat", [b"<svg onload=alert(1)>", b"GIF89a", b"", png()[:60]])
def test_ami_nem_kep_az_nem_jut_at(haz, adat):
    from ugyelet.adat import kepek

    with pytest.raises(kepek.RosszKep):
        kepek.eltesz(adat)
# #vege


def test_a_vegpont_csak_sajat_nevet_ad_ki(haz):
    from starlette.testclient import TestClient
    from ugyelet.adat import kepek
    from ugyelet.felulet import nyilvanos

    c = TestClient(nyilvanos)
    assert c.get("/kep/..%2Fproba.db").status_code == 404
    v = c.get("/kep/" + kepek.eltesz(png()))
    assert (v.status_code, v.headers["content-type"], v.headers["x-content-type-options"]) == (200, "image/jpeg", "nosniff")
    assert c.get("/helyzet").json()["nyitott"] == 28
