"""Állandó betűmetszetek két változó betűcsaládból (Source Serif 4, Recursive) és a JuliaMono kódbetűből.

A Source és a JuliaMono fenntartott név, ezért a belőlük készült metszet itt Konyv Serif és Konyv Mono néven fut."""

import os

from fontTools.ttLib import TTFont
from fontTools.varLib import instancer

ITT = os.path.dirname(os.path.abspath(__file__))
B = os.path.join(ITT, "../betuk")
S = {"CASL": 0, "CRSV": 0.5, "MONO": 0, "slnt": 0}
# fájl: (forrás, tengelyek, család, súly, dőlt)
KELL = {
    "KonyvSerif-Regular": ("SourceSerif4", {"opsz": 11, "wght": 400}, "Konyv Serif", 400, False),
    "KonyvSerif-Bold": ("SourceSerif4", {"opsz": 11, "wght": 700}, "Konyv Serif", 700, False),
    "KonyvSerif-Italic": ("SourceSerif4-Italic", {"opsz": 11, "wght": 400}, "Konyv Serif", 400, True),
    "RecursiveSans-Regular": ("Recursive", {**S, "wght": 400}, "Recursive Sans", 400, False),
    "RecursiveSans-Bold": ("Recursive", {**S, "wght": 700}, "Recursive Sans", 700, False),
    "RecursiveSans-ExtraBold": ("Recursive", {**S, "wght": 850}, "Recursive Sans", 800, False),
    "RecursiveSans-Italic": ("Recursive", {**S, "slnt": -15, "CRSV": 0, "wght": 400}, "Recursive Sans", 400, True),
    "KonyvMono-Regular": ("JuliaMono-Regular", None, "Konyv Mono", 400, False),
    "KonyvMono-Bold": ("JuliaMono-Bold", None, "Konyv Mono", 700, False),
    "KonyvMono-Italic": ("JuliaMono-RegularItalic", None, "Konyv Mono", 400, True),
}
STILUS = {(400, False): "Regular", (400, True): "Italic", (700, False): "Bold", (800, False): "ExtraBold"}


def keszit(nev, forras, tengely, csalad, suly, dolt):
    f = TTFont(f"{B}/eredeti/{forras}.ttf")
    if tengely:
        f = instancer.instantiateVariableFont(f, tengely, inplace=False)
    else:
        del f["GSUB"]  # a kódban minden jel külön látszódjon, összevonás nélkül
    st = STILUS[suly, dolt]
    for i in list(f["name"].names):
        if i.nameID in (1, 2, 3, 4, 6, 7, 16, 17, 21, 22, 25):
            f["name"].removeNames(nameID=i.nameID)
    for i, s in (
        (1, csalad if st in ("Regular", "Bold", "Italic") else f"{csalad} {st}"),
        (2, st if st != "ExtraBold" else "Regular"),
        (3, nev),
        (4, f"{csalad} {st}"),
        (6, nev),
        (16, csalad),
        (17, st),
    ):
        f["name"].setName(s, i, 3, 1, 0x409)
    f["OS/2"].usWeightClass = suly
    s = f["OS/2"].fsSelection & ~0b1100001
    f["OS/2"].fsSelection = s | (1 if dolt else 0) | (32 if suly == 700 else 0) | (64 if suly == 400 and not dolt else 0)
    f["head"].macStyle = (1 if suly >= 700 else 0) | (2 if dolt else 0)
    if not dolt:
        f["post"].italicAngle = 0
    if "STAT" in f:
        del f["STAT"]
    f.save(f"{B}/{nev}.ttf")
    k = f.getBestCmap()
    hiany = [c for c in "áéíóöőúüűÁÉÍÓÖŐÚÜŰ„”–…→×≤•ñçãß«»©®™°½≈" if ord(c) not in k]
    print(f"{nev:26s} {os.path.getsize(f'{B}/{nev}.ttf') // 1024} KB", "hiányzik: " + "".join(hiany) if hiany else "minden jel megvan")


if __name__ == "__main__":
    for n, a in KELL.items():
        keszit(n, *a)
