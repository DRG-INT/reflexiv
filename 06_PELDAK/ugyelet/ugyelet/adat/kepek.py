"""Feltöltött fényképek: amit a látogató küldött, azt sosem adjuk vissza változatlanul."""

# #resz kepek
import io
import secrets
from pathlib import Path

from PIL import Image, ImageOps, UnidentifiedImageError

MAPPA = Path("kepek")
MAXBAJT = 8 * 2**20
MAXKEPPONT = 40_000_000


class RosszKep(ValueError):
    """A látogatónak is megmutatható hiba."""


def eltesz(adat: bytes) -> str:
    """Megnyitja, újrarajzolja és véletlen néven teszi el. A név a visszatérési érték."""
    if len(adat) > MAXBAJT:
        raise RosszKep("A kép nagyobb 8 megabájtnál.")
    try:
        with Image.open(io.BytesIO(adat), formats=["JPEG", "PNG", "WEBP"]) as nyers:
            if nyers.width * nyers.height > MAXKEPPONT:
                raise RosszKep("Túl sok képpont.")
            kep = ImageOps.exif_transpose(nyers).convert("RGB")
    except (UnidentifiedImageError, OSError) as h:
        raise RosszKep("Ez nem JPEG, PNG vagy WebP kép.") from h
    kep.thumbnail((1600, 1600))
    MAPPA.mkdir(exist_ok=True)
    nev = secrets.token_hex(12) + ".jpg"
    kep.save(MAPPA / nev, "JPEG", quality=82)
    return nev
# #vege
