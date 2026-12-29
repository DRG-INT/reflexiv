"""A könyv rajzai, első fele (1–24. fejezet). rajz.py [név …]; név nélkül mindet elkészíti, a másik fájlét is."""

import os
import re
import sys

from rajzseged import ablak, ember, gomb, henger, ideg, iksz, kozep, pipa, szikra, torony
from svg import FENY, HFENY, HIDEG, HJEL, HOMOK, HTENGER, IDEG, JEL, KO, PAPIR, SFENY, SIDEG, SJEL, STENGER, SZURKE, TENGER, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(ITT, "../../02_ILLUSZTRACIOK")


# ---------- 1. fejezet ----------
def reflexiv():
    s = S(126, 68)
    for x, cim, L in (
        (0, "A térded", (("bőr, ín", "érzékelő"), "befutó ideg", ("gerincvelő", "kapcsolás"), "kifutó ideg", ("izom", "a láb lendül"))),
        (65, "A Reflex", (("gomb", "kattintás"), "esemény", ("állapot", "novel()"), "delta", ("képernyő", "0 helyett 1"))),
    ):
        s.rect(x, 0, 61, 68, HOMOK, r=1.4)
        s.txt(x + 4, 7, cim, 10.4, "B")
        kozep(s, x + 4, 13, 19, 14, HFENY, [(L[0][0], 8.8, "B", TINTA), (L[0][1], 7.6, "R", SZURKE)], st=FENY)
        kozep(s, x + 4, 47, 19, 14, HTENGER, [(L[4][0], 8.8, "B", TINTA), (L[4][1], 7.6, "R", SZURKE)], st=TENGER)
        kozep(s, x + 41, 13, 16, 48, IDEG, [(L[2][0], 7.8, "B", PAPIR), (L[2][1], 7.2, "K" if x else "R", PAPIR)])
        ideg(s, x + 24, 20, x + 40, 20, JEL)
        ideg(s, x + 40, 54, x + 24, 54, STENGER)
        s.txt(x + 32, 16.4, L[1], 8.2, "B", "c", SJEL)
        s.txt(x + 32, 60.4, L[3], 8.2, "B", "c", STENGER)
        for n, (a, b, c) in enumerate(((5, 13, SFENY), (32, 24.6, SJEL), (57, 13, SIDEG), (32, 49.6, STENGER), (5, 47, STENGER)), 1):
            gomb(s, x + a, b, n, c, 2, 7.6)
    return s


# ---------- 4. fejezet ----------
def muhely():
    s = S(126, 72)
    s.rect(0, 0, 126, 34, HFENY, r=1.4)
    s.rect(0, 38, 126, 34, HIDEG, r=1.4)
    s.txt(4, 6.6, "a felület ága: lefordul", 8.8, "B", szin=SFENY)
    s.txt(4, 67.6, "az állapot ága: Python marad", 8.8, "B", szin=SIDEG)
    kozep(s, 4, 12, 22, 15, PAPIR, [("def lap():", 8.2, "KB", TINTA), ("egyszer lefut", 7.6, "R", SZURKE)], st=FENY)
    s.nyil(27, 19.5, 34, 19.5, SFENY, 0.6)
    for a, b in (((46, 13), (40, 20)), ((46, 13), (52, 20)), ((40, 20), (37, 27)), ((40, 20), (43, 27))):
        s.line(*a, *b, SFENY, 0.6)
    for x, y in ((46, 13), (40, 20), (52, 20), (37, 27), (43, 27)):
        s.circ(x, y, 1.8, PAPIR, SFENY, 0.6)
    s.txt(53, 28.2, "a fa", 8, "I", szin=SFENY)
    s.nyil(56, 19.5, 63, 19.5, SFENY, 0.6)
    kozep(s, 64, 12, 23, 15, PAPIR, [(".web/app", 8.2, "KB", TINTA), ("JavaScript", 7.6, "R", SZURKE)], st=FENY)
    s.nyil(88, 19.5, 95, 19.5, SFENY, 0.6)
    kozep(s, 96, 12, 26, 15, FENY, [(".web/build", 8.2, "KB", TINTA), ("tömörített csomag", 7.2, "R", TINTA)])
    kozep(s, 4, 45, 34, 15, PAPIR, [("class Szamlalo", 8.2, "KB", TINTA), ("mezők és kezelők", 7.6, "R", SZURKE)], st=IDEG)
    s.nyil(39, 52.5, 95, 52.5, SIDEG, 0.6)
    s.txt(67, 50.6, "nem fordul le, nem megy ki", 8.2, "I", "c", SIDEG)
    torony(s, 96, 43, 26, 19, IDEG, PAPIR)
    s.txt(109, 67.6, "a kiszolgáló", 8, al="c", szin=SIDEG)
    s.nyil(109, 28, 109, 42.4, JEL, 0.6)
    s.nyil(114, 42.4, 114, 28, STENGER, 0.6)
    s.txt(105.4, 37.2, "esemény", 7.8, "I", "r", SJEL)
    s.txt(117, 37.2, "delta", 7.8, "I", "l", STENGER)
    return s


# ---------- 5. fejezet ----------
def ketido():
    s = S(126, 64)
    s.rect(0, 0, 58, 64, HIDEG, r=1.4)
    s.rect(68, 0, 58, 64, HFENY, r=1.4)
    s.txt(4, 7, "Fordításkor", 10.4, "B", szin=SIDEG)
    s.txt(4, 11.6, "Python, egyszer, a te gépeden", 8, szin=SZURKE)
    s.txt(72, 7, "Futás közben", 10.4, "B", szin=SFENY)
    s.txt(72, 11.6, "JavaScript, a látogatónál", 8, szin=SZURKE)
    s.line(63, 1, 63, 63, SZURKE, 0.5, "1.6 1.4")
    for y, bal, jobb, jo, m in (
        (17, 'rx.cond(eg, "ég", "sötét")', 'eg ? "ég" : "sötét"', 1, "a kérdés megy át: ott dől el, minden változáskor"),
        (39, "str(datetime.now())", '"2026-12-29 11:32"', 0, "a válasz megy át: örökre ez az időpont marad"),
    ):
        c = STENGER if jo else SJEL
        kozep(s, 4, y, 50, 9, PAPIR, [(bal, 7.6, "K", TINTA)], st=IDEG)
        s.nyil(54.8, y + 4.5, 71, y + 4.5, c, 0.7)
        kozep(s, 72, y, 50, 9, PAPIR, [(jobb, 7.6, "K", TINTA)], st=c, lw=0.6)
        (pipa if jo else iksz)(s, 118.4, y + 4.5, c, 1.2, 0.8)
        s.txt(63, y + 15, m, 8.4, "I", "c", c, halo=PAPIR)
    return s


# ---------- 6. fejezet ----------
def drot():
    s = S(126, 92)
    s.rect(0, 0, 26, 92, HFENY, r=1.2)
    s.rect(100, 0, 26, 92, HIDEG, r=1.2)
    s.txt(13, 6, "böngésző", 9, "B", "c", SFENY)
    s.txt(113, 6, "kiszolgáló", 9, "B", "c", SIDEG)
    s.line(20, 10, 20, 90, SFENY, 0.5)
    s.line(106, 10, 106, 90, SIDEG, 0.5)
    L = [
        (14, 1, SZURKE, "GET /", "kérem a lapot"),
        (22, 0, SZURKE, "HTML és JavaScript", "kész csomag, adat nélkül"),
        (30, 1, SZURKE, "POST /_reflex/session", "ki vagyok?"),
        (38, 0, SZURKE, "aláírt süti és fülazonosító", ""),
        (50, 1, JEL, "betöltöttem", "az első esemény"),
        (58, 0, STENGER, "a fül állapota", ""),
        (72, 1, JEL, "Szamlalo.novel", "minden kattintás ennyi"),
        (80, 0, STENGER, '{"darab": 1}', "a delta"),
    ]
    s.rect(28, 42.4, 70, 47.6, HOMOK, r=1.2)
    s.txt(96, 87.6, "nyitva marad: a WebSocket", 8, "I", "r", SZURKE)
    for i, (y, oda, c, t, m) in enumerate(L):
        (s.nyil if i < 4 else lambda *a: ideg(s, *a[:5]))(*((21, y, 105, y) if oda else (105, y, 21, y)), c, 0.5)
        w = s.szel(t, 8, "KB")
        ossz = w + (2 + s.szel(m, 7.8) if m else 0)
        s.txt(63 - ossz / 2, y - (1.9 if i < 4 else 2.4), t, 8, "KB", szin=c if c != SZURKE else TINTA)
        if m:
            s.txt(63 - ossz / 2 + w + 2, y - (1.9 if i < 4 else 2.4), m, 7.8, szin=SZURKE)
        gomb(s, 14, y, i + 1, SFENY if oda else SIDEG, 1.9, 7.2)
    return s


# ---------- 7. fejezet ----------
def retegek():
    s = S(126, 58)
    L = [
        ("lapok, elemek", "csak kép, döntés nélkül", "from ..allapot", HFENY, FENY, SFENY),
        ("allapot", "ki kéri, mit kér, szabad-e", "from ..adat", HIDEG, IDEG, SIDEG),
        ("adat", "sima függvények, Reflex nélkül", "sqlalchemy", HTENGER, TENGER, STENGER),
    ]
    for i, (n, t, imp, h, c, sc) in enumerate(L):
        y = 1 + i * 20
        s.rect(0, y, 82, 14, h, c, 0.5, 1)
        s.txt(4, y + 6, n, 9.6, "KB", szin=sc)
        s.txt(4, y + 11, t, 8.4)
        s.txt(78, y + 6, imp, 7.8, "K", "r", SZURKE)
        if i < 2:
            s.nyil(36, y + 14.6, 36, y + 19.4, sc, 0.9, 2.6)
    henger(s, 100, 38, 20, 19, HTENGER, TENGER, 0.5)
    s.txt(110, 50, "ugyelet.db", 7.2, "K", "c")
    s.nyil(82.8, 48, 99, 48, STENGER, 0.9, 2.6)
    s.path("M110 37V8H86", None, JEL, 0.5, "1.4 1.2")
    s.nyil(88, 8, 83.4, 8, JEL, 0.5)
    iksz(s, 110, 20, m=2, lw=0.9)
    s.txt(106.6, 21, "visszafelé nem", 8.4, "I", "r", SJEL, halo=PAPIR)
    return s


def tabla(s, x, y, w, nev, L, c, h):
    s.rect(x, y, w, 6.4 + len(L) * 4.3 + 1, PAPIR, c, 0.45, 0.8)
    s.rect(x, y, w, 6, c, c, 0.45, 0.8)
    s.txt(x + 2, y + 4.2, nev, 8.6, "KB", szin=PAPIR)
    for i, (a, k) in enumerate(L):
        yy = y + 9.8 + i * 4.3
        if k:
            s.rect(x + 0.4, yy - 3, w - 0.8, 4, h)
        s.txt(x + 2, yy, a, 7.8, "KB" if k else "K", szin=c if k else TINTA)


def villa(s, x, y, ir, c):
    """A „több” jele egy kapcsolat végén."""
    for d in (-1.5, 0, 1.5):
        s.line(x, y + d, x + ir * 2.4, y, c, 0.45)


def tablak():
    s = S(126, 66)
    tabla(s, 0, 2, 30, "ember", [("id", 1), ("nev", 0), ("email", 0), ("jelszo", 0), ("szerep", 0)], SIDEG, HIDEG)
    tabla(s, 48, 2, 32, "eset", [("id", 1), ("cim", 0), ("hely", 0), ("bejelento_id", 1), ("felelos_id", 1), ("surgos", 0), ("allapot", 0), ("kep", 0), ("mikor, lezarva", 0)], SJEL, HJEL)
    tabla(s, 97, 2, 29, "bejegyzes", [("id", 1), ("eset_id", 1), ("ki", 0), ("szoveg", 0), ("mikor", 0)], STENGER, HTENGER)
    tabla(s, 0, 44, 30, "jegy", [("lenyomat", 1), ("ember_id", 1), ("lejar", 0)], SFENY, HFENY)
    s.path("M30 10.6H39V23.4H48", None, SZURKE, 0.45)
    s.path("M39 23.4V27.7H48", None, SZURKE, 0.45)
    villa(s, 48, 23.4, -1, SZURKE)
    villa(s, 48, 27.7, -1, SZURKE)
    s.path("M80 10.6H88.5V15H97", None, SZURKE, 0.45)
    villa(s, 97, 15, -1, SZURKE)
    s.path("M15 31.6V44", None, SZURKE, 0.45)
    for d in (-1.5, 0, 1.5):
        s.line(15 + d, 44, 15, 41.6, SZURKE, 0.45)
    s.tor(48, 57, "A villás vég a „több”: egy embernek több esete, egy esetnek több bejegyzése lehet.", 76, 8.4, "I", szin=SZURKE)
    return s


# ---------- 8. fejezet ----------
def fa():
    s = S(126, 76)
    F = [
        (0, "container", FENY),
        (1, "flex  (fejléc)", FENY),
        (2, "link, link, link", KO),
        (2, "button", KO),
        (1, "el.main", IDEG),
        (2, "heading", IDEG),
        (2, "flex  (szűrő)", TENGER),
        (3, "segmented_control", KO),
        (3, "input", KO),
        (2, "table.root", JEL),
        (3, "foreach → row", JEL),
    ]
    y = [6 + i * 6.3 for i in range(len(F))]
    for i, (m, _, _) in enumerate(F):
        if m:
            j = max(k for k in range(i) if F[k][0] == m - 1)
            s.path(f"M{2 + (m - 1) * 6} {y[j] + 1:.1f}V{y[i] - 1:.1f}H{6.4 + (m - 1) * 6}", None, SZURKE, 0.35)
    for i, (m, t, c) in enumerate(F):
        s.circ(2 + m * 6, y[i] - 1, 1.5, c)
        s.txt(5 + m * 6, y[i], t, 8.4, "KB" if m < 2 else "K")
    s.nyil(51, 36, 58, 36, SZURKE, 0.7, 2.6)
    ablak(s, 61, 2, 65, 72, "localhost:3000")
    s.rect(64, 9.6, 59, 61.4, None, FENY, 0.6, 1)
    s.rect(66, 12, 55, 7, HFENY, FENY, 0.4, 0.6)
    for i in range(3):
        s.rect(68 + i * 10, 14.6, 8, 1.8, KO, r=0.9)
    s.rect(111, 13.6, 8, 3.8, KO, r=0.8)
    s.rect(66, 21.4, 55, 47.4, None, IDEG, 0.5, 0.8)
    s.rect(68, 23.8, 20, 3.4, IDEG, r=0.8)
    s.rect(68, 30, 51, 7, HTENGER, TENGER, 0.4, 0.6)
    s.rect(70, 31.8, 20, 3.4, KO, r=0.8)
    s.rect(93, 31.8, 24, 3.4, PAPIR, KO, 0.5, 0.8)
    s.rect(68, 40, 51, 26.4, HJEL, JEL, 0.4, 0.6)
    for i in range(5):
        yy = 43 + i * 4.8
        s.rect(70, yy, 47, 3.2, PAPIR, r=0.5)
        s.rect(71.4, yy + 0.9, 14 + (i * 5) % 9, 1.4, JEL if i == 0 else KO, r=0.6)
        s.rect(104, yy + 0.7, 10, 1.8, [HJEL, HFENY, HTENGER][i % 3], r=0.8)
    return s


# ---------- 9. fejezet ----------
def dobozok():
    s = S(126, 44)
    P = [
        ("vstack", [(4, 12, 14, 5), (4, 19, 9, 5), (4, 26, 18, 5), (4, 33, 12, 5)]),
        ("hstack", [(4, 12, 4, 26), (9.4, 12, 6, 15), (16.8, 12, 4, 21), (22.2, 12, 4, 11)]),
        ("grid", [(4, 12, 10, 12), (16, 12, 10, 12), (4, 26, 10, 12), (16, 26, 10, 12)]),
        ("center", [(9, 16.5, 12, 3.6), (11, 21.3, 8, 3.6), (8, 26.1, 14, 3.6), (10.5, 30.9, 9, 3.6)]),
    ]
    C = [JEL, FENY, TENGER, IDEG]
    for i, (n, L) in enumerate(P):
        x = i * 32
        s.rect(x, 0, 30, 41, HOMOK, r=1.2)
        s.txt(x + 4, 7, "rx." + n, 8.8, "KB")
        s.rect(x + 2.6, 10.4, 24.8, 29, None, SZURKE, 0.3, 0.6, "1.1 1")
        for (a, b, w, h), c in zip(L, C, strict=True):
            s.rect(x + a, b, w, h, c, r=0.7)
    for x1, y1, x2, y2 in ((3, 18, 27, 18), (40.7, 12, 40.7, 38), (79, 11.4, 79, 38.6)):
        s.line(x1, y1, x2, y2, TINTA, 0.3, "0.7 0.6")
    return s


# ---------- 10. fejezet ----------
def radix(nev, mod="light"):
    """Egy Radix-szín tizenkét foka a letöltött csomagból kimásolva (05_KUTATAS/adat/radix_*.css)."""
    with open(f"{ITT}/../../05_KUTATAS/adat/radix_{nev}.css", encoding="utf-8") as f:
        t = f.read()
    t = t[t.index(".dark") :] if mod == "dark" else t[: t.index("@supports")]
    return [re.search(rf"--{nev}-{i}: (#[0-9a-f]+)", t)[1] for i in range(1, 13)]


def szinek():
    s = S(126, 58)
    for k, (n, mod) in enumerate((("ruby", "light"), ("ruby", "dark"), ("indigo", "light"), ("indigo", "dark"))):
        y = 6 + k * 9
        s.rect(0, y - 0.8, 126, 9, "#ffffff" if mod == "light" else "#111113")
        s.txt(2, y + 4.8, f"{n}, {'világos' if mod == 'light' else 'sötét'}", 7.8, "K", szin=TINTA if mod == "light" else PAPIR)
        for i, c in enumerate(radix(n, mod)):
            s.rect(33 + i * 7.7, y, 7.1, 7.2, c, r=0.6)
    for i in range(12):
        s.txt(36.5 + i * 7.7, 4, str(i + 1), 8.2, "B", "c", SZURKE)
    for a, b, t in ((0, 2, "háttér"), (2, 5, "elem"), (5, 8, "keret"), (8, 10, "tiszta szín"), (10, 12, "szöveg")):
        x1, x2 = 33 + a * 7.7, 33 + b * 7.7 - 0.6
        s.path(f"M{x1:.1f} 44.4V46.4H{x2:.1f}V44.4", None, SZURKE, 0.4)
        s.txt((x1 + x2) / 2, 50.6, t, 8.4, "B", "c")
    s.txt(126, 56.6, "Ugyanaz a név, kétféle érték: a mód választ köztük.", 8.4, "I", "r", SZURKE)
    return s


# ---------- 11. fejezet ----------
def teglak():
    s = S(126, 66)
    for x, mod, cim in ((0, "light", "világos"), (65, "dark", "sötét")):
        r, g, a, gr = (radix(n, mod) for n in ("ruby", "grass", "amber", "slate"))
        ablak(s, x, 0, 61, 56, cim, KO, gr[0], fej=HOMOK)
        s.rect(x + 4, 9, 22, 4, gr[11], r=0.8)
        s.rect(x + 45, 9, 12, 4, r[8], r=1)
        for i, (sz, n) in enumerate(((r, "Új"), (a, "Folyamatban"), (g, "Kész"))):
            y = 17 + i * 12.4
            s.rect(x + 4, y, 53, 10.4, gr[1], gr[5], 0.35, 1)
            s.rect(x + 7, y + 2.4, 20 - i * 3, 1.9, gr[11], r=0.8)
            s.rect(x + 7, y + 6, 14 + i * 2, 1.6, gr[10], r=0.7)
            w = s.szel(n, 7.8, "B") + 4
            s.rect(x + 54 - w, y + 2.7, w, 5, sz[2], r=1)
            s.txt(x + 54 - w / 2, y + 6.2, n, 7.8, "B", "c", sz[10])
    s.txt(63, 62.6, 'rx.color("ruby", 3) háttér, rx.color("ruby", 11) szöveg: a kód ugyanaz', 7.6, "K", "c", SZURKE)
    return s


# ---------- 12. fejezet ----------
def elagazas():
    s = S(126, 60)
    for x, n, k, L, v in (
        (0, "rx.cond", "Belepes.nev?", [("Kilépés", "igaz"), ("Belépés", "hamis")], 0),
        (65, "rx.match", "Eset.allapot", [("Új", '"uj"'), ("Dolgozunk", '"folyamatban"'), ("Kész", '"kesz"'), ("ismeretlen", "egyébként")], 2),
    ):
        s.rect(x, 0, 61, 60, HFENY, r=1.4)
        s.txt(x + 4, 7, n, 9.6, "KB", szin=SFENY)
        s.txt(x + 57, 7, "a böngészőben", 7.8, "I", "r", SZURKE)
        kozep(s, x + 3, 27, 21, 9, IDEG, [(k, 7.4, "KB", PAPIR)])
        m = 48 / len(L)
        for i in sorted(range(len(L)), key=lambda i: i == v):  # az élő ág kerül legfölülre
            (t, f), y, jo = L[i], 10.5 + (i + 0.5) * m, i == v
            s.path(f"M{x + 24} 31.5H{x + 28}V{y:.1f}H{x + 32}", None, JEL if jo else KO, 0.9 if jo else 0.5)
            kozep(
                s,
                x + 32,
                y - 4.6,
                26,
                9.2,
                PAPIR if jo else HOMOK,
                [(f, 7, "K", SJEL if jo else SZURKE), (t, 8.2, "B" if jo else "R", TINTA if jo else SZURKE)],
                st=JEL if jo else KO,
                lw=0.7 if jo else 0.35,
            )
    return s


# ---------- 13. fejezet ----------
def foreach():
    s = S(126, 58)
    torony(s, 0, 8, 6, 40, IDEG)
    s.txt(0, 4.6, "a kiszolgálón: adat", 8.8, "B", szin=SIDEG)
    for i, t in enumerate(('"Csöpög a csap"', '"Nem nyílik a kapu"', '"Áll a lift"')):
        kozep(s, 8, 10 + i * 13, 31, 9, HIDEG, [(t, 7, "K", TINTA)], st=IDEG)
    s.txt(48, 4.6, "a csomagban: egy minta", 8.8, "B", szin=SFENY)
    s.rect(50, 20, 28, 15, HFENY, SFENY, 0.6, 1, "1.6 1.1")
    s.txt(64, 26, "rx.text(e)", 8.2, "KB", "c", SFENY)
    s.txt(64, 31, "egyszer fut le", 7.8, "I", "c", SZURKE)
    ablak(s, 92, 8, 34, 42, "")
    s.txt(92, 4.6, "a képernyőn: sorok", 8.8, "B", szin=STENGER)
    for i, t in enumerate(("Csöpög a csap", "Nem nyílik a kapu", "Áll a lift")):
        kozep(s, 94, 16 + i * 11, 30, 8, HTENGER, [(t, 7.8, "R", TINTA)], st=TENGER)
        s.nyil(39.8, 14.5 + i * 13, 49, 25 + i * 2.6, SIDEG, 0.45)
        s.nyil(78.8, 25 + i * 2.6, 93, 20 + i * 11, STENGER, 0.45)
    s.txt(63, 56, "Ha a lista nő, csak adat megy át. A minta már ott van.", 8.6, "I", "c", SZURKE)
    return s


# ---------- 14. fejezet ----------
def toresek():
    s = S(126, 62)
    k = 124 / 1440
    for px, t in ((480, "480"), (768, "768"), (992, "992"), (1280, "1280")):
        s.line(px * k, 5, px * k, 58, JEL, 0.45, "1.4 1.1")
        s.txt(px * k, 3.6, t, 8.2, "B", "c", SJEL)
    s.txt(0, 3.6, "képpont", 7.8, "I", szin=SZURKE)
    for i, (w, t) in enumerate(((390, "telefon"), (600, "nagy telefon"), (820, "táblagép"), (1100, "hordozható"), (1440, "asztali kijelző"))):
        y, x2 = 7.6 + i * 10.4, w * k
        s.rect(0.2, y, x2, 8.8, PAPIR, SFENY, 0.5, 0.9)
        if i < 2:
            s.rect(1.4, y + 1.2, x2 - 2.4, 2.9, IDEG, r=0.5)
            s.rect(1.4, y + 4.9, x2 - 2.4, 2.9, TENGER, r=0.5)
        else:
            f = (x2 - 3.4) / 2
            s.rect(1.4, y + 1.2, f, 6.5, IDEG, r=0.5)
            s.rect(2.4 + f, y + 1.2, f, 6.5, TENGER, r=0.5)
        if i < 4:
            s.txt(x2 + 2.4, y + 5.5, f"{t}, {w}", 8.2, szin=TINTA, halo=PAPIR)
        else:
            s.txt(7, y + 5.4, f"{t}, {w}", 8.2, szin=PAPIR)
    return s


# ---------- 15. fejezet ----------
def mezo():
    s = S(126, 66)
    U = [6, 9, 12.5, 15, 18, 34, 37, 40.5, 43, 46.5, 62, 65, 68]
    for k, (cim, al) in enumerate((("Szabad mező, űrlapban", "on_submit"), ("Kötött mező, késleltetve", "on_change, 300 ms csend után"))):
        y = 2 + k * 34
        s.txt(0, y + 3, cim, 9.2, "B", szin=SIDEG if k else SFENY)
        s.txt(126, y + 3, al, 8, "K", "r", SZURKE)
        s.txt(0, y + 11.4, "betűk", 8, szin=SZURKE)
        s.txt(0, y + 25.4, "esemény", 8, szin=SZURKE)
        s.line(18, y + 13, 126, y + 13, KO, 0.4)
        s.line(18, y + 24, 126, y + 24, KO, 0.4)
        for u in U:
            s.rect(18 + u, y + 8, 2, 4.4, FENY, r=0.4)
        for x in (100,) if not k else (18 + 18 + 11, 18 + 46.5 + 11, 18 + 68 + 11):
            if k:
                s.path(f"M{x - 10:.1f} {y + 13}v2.2H{x:.1f}", None, SZURKE, 0.35)
            s.nyil(x, y + 15.2 if k else y + 8, x, y + 22.6, JEL, 0.5, 1.8)
            szikra(s, x, y + 24, JEL, 1.3)
        if not k:
            kozep(s, 93, y + 6.4, 14, 6.4, SFENY, [("Küldés", 8, "B", PAPIR)])
    return s


# ---------- 16. fejezet ----------
def horog():
    s = S(126, 62)
    s.rect(0, 0, 82, 62, HFENY, r=1.4)
    s.rect(88, 0, 38, 62, HIDEG, r=1.4)
    s.txt(4, 6.4, "böngésző", 8.8, "B", szin=SFENY)
    s.txt(122, 6.4, "kiszolgáló", 8.8, "B", "r", SIDEG)
    kozep(s, 4, 12, 26, 11, PAPIR, [("valtozat", 7.8, "K", SZURKE), ("3 → 4", 9.6, "KB", SJEL)], st=JEL, lw=0.6)
    kozep(s, 42, 12, 32, 11, SFENY, [("useEffect", 8.4, "KB", PAPIR), ("más, mint az előbb?", 7.4, "R", PAPIR)])
    kozep(s, 94, 12, 28, 11, IDEG, [("Tabla.frissit", 8, "KB", PAPIR)])
    kozep(s, 94, 34, 28, 11, PAPIR, [("lekérdezés", 8.2, "B", TINTA), ("a saját szűrővel", 7.4, "R", SZURKE)], st=IDEG)
    s.nyil(30.8, 17.5, 41, 17.5, JEL, 0.7)
    s.nyil(74.8, 17.5, 93, 17.5, JEL, 0.7)
    s.nyil(108, 23.8, 108, 33, SIDEG, 0.7)
    s.path("M93 39.5H78", None, STENGER, 0.7)
    s.nyil(80, 39.5, 74.6, 39.5, STENGER, 0.7)
    s.rect(4, 30, 70, 19, PAPIR, TENGER, 0.6, 0.8)
    for i in range(4):
        s.rect(7, 32.6 + i * 4, 28 + (i * 7) % 12, 2, TENGER if i == 1 else KO, r=0.8)
        s.rect(56, 32.6 + i * 4, 14, 2, TENGER if i == 1 else KO, r=0.8)
    for x, y, n, c in ((4, 12, 1, SJEL), (42, 12, 2, SFENY), (94, 12, 3, SIDEG), (94, 34, 4, SIDEG), (4, 30, 5, STENGER)):
        gomb(s, x, y, n, c, 2.1, 7.8)
    s.txt(4, 57, "Az 1. az első delta, az 5. a második: két kör.", 8.4, "I", szin=SZURKE)
    return s


# ---------- 18. fejezet ----------
def gerinc():
    s = S(126, 78)
    kozep(s, 43, 0, 40, 10, PAPIR, [("class Jegyzet", 8.8, "KB", SIDEG)], st=IDEG, lw=0.7)
    s.txt(86, 6.2, "egy terv", 8.4, "I", szin=SZURKE)
    s.rect(4, 18, 118, 24, HIDEG, r=1.4)
    s.txt(27, 23, "a kiszolgáló memóriája", 7.8, "I", szin=SZURKE)
    for i, (n, t, v) in enumerate((("Ákos, 1. fül", '["tej", "vaj"]', JEL), ("Ákos, 2. fül", '["kenyér"]', FENY), ("Réka", "[]", TENGER))):
        x = 6 + i * 39
        kozep(s, x, 26, 36, 13, PAPIR, [("sorok", 7.6, "K", SZURKE), (t, 8.2, "KB", TINTA)], st=v, lw=0.7)
        s.path(f"M63 10.6V14H{x + 18}V24.6", None, SZURKE, 0.4, "1.2 1")
        ideg(s, x + 14, 55, x + 14, 41, JEL, 1)
        ideg(s, x + 22, 41, x + 22, 55, STENGER, 1)
        ablak(s, x + 3, 56, 30, 21, "", v)
        s.txt(x + 18, 66, n, 8.4, "B", "c")
        for q in range((2, 1, 0)[i]):
            s.rect(x + 8, 69 + q * 3.4, 16 - q * 4, 1.9, KO, r=0.8)
    for x in (43.5, 82.5):
        s.line(x, 25.4, x, 39.6, SJEL, 0.7)
    return s


# ---------- 19. fejezet ----------
def muveletek():
    s = S(126, 52)
    L = [
        ("te írod", "Ar.netto * 1.27", HIDEG, IDEG, SIDEG, "Python"),
        ("a Reflex írja", "(Ar.netto * 1.27)", HFENY, FENY, SFENY, "JavaScript"),
        ("a látogató látja", "1905", HTENGER, TENGER, STENGER, "kész szám"),
    ]
    for i, (a, b, h, c, sc, m) in enumerate(L):
        x = i * 44
        kozep(s, x, 6, 38, 17, h, [(b, 8.4 if i < 2 else 13, "KB", TINTA), (m, 7.8, "R", SZURKE)], st=c, lw=0.6)
        s.txt(x + 19, 3.4, a, 8.6, "B", "c", sc)
        if i:
            s.nyil(x - 5.4, 14.5, x - 0.6, 14.5, SZURKE, 0.8, 2.4)
    s.txt(41, 28, "fordításkor, egyszer", 8, "I", "c", SZURKE)
    s.path("M107 24V38H63V24.6", None, STENGER, 0.6)
    s.nyil(63, 27, 63, 23.8, STENGER, 0.6)
    kozep(s, 70, 33.4, 30, 9.2, PAPIR, [('{"netto": 2000}', 7.8, "KB", STENGER)], st=TENGER)
    s.txt(85, 47.6, "ha jön egy új érték, a böngésző újraszámol: 2540", 8.2, "I", "c", SZURKE)
    return s


# ---------- 20. fejezet ----------
def fuggosegek():
    s = S(126, 52)
    s.txt(17, 4, "mezők", 8.8, "B", "c", SIDEG)
    s.txt(63, 4, "számított értékek", 8.8, "B", "c", SIDEG)
    s.txt(110, 4, "a delta", 8.8, "B", "c", STENGER)
    for y, m, sz, k, jo in ((9, "a: 0 → 1", "ketszer", "self.a * 2", 1), (32, "mas: 0", "cimke", 'f"{self.mas} db"', 0)):
        c = JEL if jo else KO
        kozep(s, 2, y, 30, 14, HJEL if jo else HOMOK, [(m, 9, "KB", SJEL if jo else SZURKE)], st=c, lw=0.8 if jo else 0.4)
        kozep(s, 46, y, 34, 14, HJEL if jo else HOMOK, [(sz, 9, "KB", SJEL if jo else SZURKE), (k, 7.4, "K", SZURKE)], st=c, lw=0.8 if jo else 0.4)
        s.nyil(45, y + 7, 33, y + 7, c if jo else SZURKE, 0.8 if jo else 0.4)
        s.txt(39, y + 5, "olvassa", 7.4, "I", "c", SZURKE)
    s.path("M80.8 16H96", None, STENGER, 0.8)
    s.nyil(92, 16, 97.4, 16, STENGER, 0.8)
    kozep(s, 98, 9, 28, 14, HTENGER, [('"a": 1', 8, "KB", STENGER), ('"ketszer": 2', 8, "KB", STENGER)], st=TENGER, lw=0.6)
    s.txt(98, 40.4, "alszik, nem küld", 8.2, "I", szin=SZURKE)
    return s


# ---------- 21. fejezet ----------
def jeghegy():
    s = S(126, 84)
    s.rect(0, 26, 126, 58, HIDEG)
    s.poly([(60, 3), (70, 9), (75, 16), (88, 26), (34, 26), (42, 17), (50, 11)], PAPIR, IDEG, 0.6)
    s.poly([(34, 26), (88, 26), (101, 38), (98, 54), (86, 68), (70, 80), (54, 76), (36, 66), (24, 50), (25, 36)], IDEG, IDEG, 0.6)
    s.poly([(60, 3), (62, 14), (56, 26), (34, 26), (42, 17), (50, 11)], "#e9ebf6")
    for a, b in (((62, 26), (68, 44)), ((68, 44), (60, 60)), ((68, 44), (90, 50))):
        s.line(*a, *b, "#4d53ad", 0.5)
    d = "M0 26" + "".join(f"q2.25 {-1.1 if i % 2 else 1.1} 4.5 0" for i in range(28))
    s.path(d, None, SIDEG, 0.7)
    s.txt(62, 18.6, "lap: 0", 8.6, "KB", "c", SIDEG)
    s.txt(62, 23, "latszik: 3 sor", 8.6, "KB", "c", SIDEG)
    s.txt(62, 40, "_sorok: 10 000 sor", 9, "KB", "c", PAPIR)
    s.txt(62, 50, "_szerep", 9, "KB", "c", PAPIR)
    s.txt(62, 60, "_keszul", 9, "KB", "c", PAPIR)
    s.txt(4, 20, "a böngésző", 8.8, "B", szin=SFENY)
    s.txt(4, 24, "ezt kapja meg", 8.2, szin=SZURKE)
    s.txt(4, 76, "a kiszolgáló", 8.8, "B", szin=SIDEG)
    s.txt(4, 80, "ezt senkinek sem adja", 8.2, szin=SZURKE)
    s.txt(114, 23, "a vízvonal:", 8.2, "I", "r", SZURKE)
    s.txt(122, 21.6, "_", 18, "KB", "r", SJEL)
    return s


# ---------- 22. fejezet ----------
def allapotfa():
    s = S(126, 64)
    s.rect(0, 0, 61, 64, HOMOK, r=1.4)
    s.rect(65, 0, 61, 64, HOMOK, r=1.4)
    s.txt(4, 7, "Mély", 10, "B", szin=SJEL)
    s.txt(69, 7, "Lapos", 10, "B", szin=STENGER)
    M = {"State": (30, 14), "Alap": (30, 26), "Lista": (16, 38), "Fej": (45, 38), "Reszlet": (16, 50), "Szuro": (45, 50)}
    for a, b in (("State", "Alap"), ("Alap", "Lista"), ("Alap", "Fej"), ("Lista", "Reszlet"), ("Fej", "Szuro")):
        s.line(*M[a], *M[b], JEL, 0.7)
    for n, (x, y) in M.items():
        kozep(s, x - 9, y - 3.6, 18, 7.2, HJEL, [(n, 8, "KB", SJEL)], st=JEL, lw=0.6)
    szikra(s, 16, 56.4, JEL, 0.9)
    s.txt(4, 61.4, "egy esemény a Reszletben", 7.8, "I", szin=SZURKE)
    L = [("Lista", 1), ("Reszlet", 1), ("Fej", 0), ("Szuro", 0)]
    kozep(s, 86.5, 10.4, 18, 7.2, HTENGER, [("State", 8, "KB", STENGER)], st=TENGER, lw=0.6)
    for i, (_, jo) in enumerate(L):
        x = 80 + (i % 2) * 31
        y = 30 + (i // 2) * 15
        c = TENGER if jo else KO
        s.path(f"M95.5 17.6V{y:.1f}H{x + (9 if i % 2 == 0 else -9)}", None, c, 0.7 if jo else 0.4)
    for i, (n, jo) in enumerate(L):
        x, y = 80 + (i % 2) * 31, 30 + (i // 2) * 15
        kozep(s, x - 9, y - 3.6, 18, 7.2, HTENGER if jo else PAPIR, [(n, 8, "KB", STENGER if jo else SZURKE)], st=TENGER if jo else KO, lw=0.6)
    s.txt(95.5, 24, "get_state(Lista)", 7.4, "K", "c", SZURKE, halo=HOMOK)
    s.txt(69, 61.4, "csak az ébred, akit kérnek", 7.8, "I", szin=SZURKE)
    return s


# ---------- 23. fejezet ----------
def delta():
    s = S(126, 68)
    for x, cim, n, bajt, c, h, sc in ((0, "ezer sor egy mezőben", 34, "38 912 bájt", JEL, HJEL, SJEL), (65, "tíz sor, lapozva", 10, "392 bájt", TENGER, HTENGER, STENGER)):
        s.rect(x, 0, 61, 68, HOMOK, r=1.4)
        s.txt(x + 4, 6.6, cim, 9, "B", szin=sc)
        for i in range(n):
            o = i % 17
            s.rect(x + 4 + (i // 17) * 12, 11 + o * 2.9 if n > 20 else 11 + i * 4, 10.6 if n > 20 else 18, 1.9 if n > 20 else 2.6, FENY if i == 3 else h, c, 0.3, 0.5)
        ideg(s, x + 30, 32, x + 41, 32, c, 1)
        kozep(s, x + 42.4, 24, 16, 16, c, [("delta", 8.4, "B", PAPIR)])
        s.txt(x + 57, 63.6, bajt, 11, "B", "r", sc)
    s.txt(4, 63.6, "egy betű módosult", 7.8, "I", szin=SZURKE)
    s.txt(69, 63.6, "egy betű módosult", 7.8, "I", szin=SZURKE)
    return s


# ---------- 24. fejezet ----------
def kie():
    s = S(126, 62)
    s.path("M0 8L126 2V14Z", HIDEG)
    s.txt(3, 9, "gyors, magányos", 8.2, "B", szin=SFENY)
    s.txt(123, 9.2, "közös, lassabb", 8.2, "B", "r", SIDEG)
    L = [
        ("client_state", "egy elem", "csak a böngészőben", HFENY, FENY, SFENY),
        ("ComponentState", "egy lerakott elem", "a kiszolgálón", HJEL, JEL, SJEL),
        ("State", "egy fül", "a kiszolgálón", HJEL, JEL, SJEL),
        ("SharedState", "akik rákapcsolódnak", "a kiszolgálón", HIDEG, IDEG, SIDEG),
        ("adatbázis", "mindenki, holnap is", "a lemezen", HTENGER, TENGER, STENGER),
    ]
    for i, (n, k, h_, h, c, sc) in enumerate(L):
        x = i * 25.5
        s.rect(x, 18, 24, 44, h, c, 0.5, 1)
        s.txt(x + 12, 24, n, 7.5, "KB" if i < 4 else "B", "c", sc)
        if i == 0:
            s.rect(x + 7, 31, 10, 6, PAPIR, c, 0.6, 1)
        elif i == 1:
            for q in range(2):
                s.rect(x + 3.6 + q * 9, 31, 7.6, 6, PAPIR if q else c, c, 0.6, 1)
        elif i == 2:
            ablak(s, x + 4, 28.4, 16, 12, "", c)
        elif i == 3:
            for q in range(3):
                ember(s, x + 5.4 + q * 6.6, 31.4, 0.95, c)
        else:
            henger(s, x + 6.6, 27.6, 11, 13, PAPIR, c, 0.6)
        s.tor(x + 12, 48.6, k, 22, 8.2, "B", "c")
        s.tor(x + 12, 56.4, h_, 22, 7.6, al="c", szin=SZURKE)
    return s


RAJZOK = [reflexiv, muhely, ketido, drot, retegek, tablak, fa, dobozok, szinek, teglak, elagazas, foreach, toresek, mezo, horog, gerinc, muveletek, fuggosegek, jeghegy, allapotfa, delta, kie]


def ment(L, kell=()):
    os.makedirs(KI, exist_ok=True)
    for f in L:
        if not kell or f.__name__ in kell:
            f().ment(f"{KI}/{f.__name__}.svg", 0.4)


if __name__ == "__main__":
    import rajz2

    ment(RAJZOK + rajz2.RAJZOK, sys.argv[1:])
