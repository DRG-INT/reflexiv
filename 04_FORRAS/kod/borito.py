"""Borítók (puha, keménytáblás), előzékek, részelválasztók és fejezetsávok. borito.py [oldalszám]"""

import csv
import datetime
import json
import math
import os
import random
import re
import shutil
import sys

import typst
from PIL import Image, ImageOps

from elemzo import ALCIM, CIM, RESZEK, SZERZO
from svg import KO, PAPIR, SZURKE, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
KI = GY + "/01_BORITO_ELOZEK"
KEP = GY + "/03_KEPEK_RENDEREK/kesz"
PAPIRVASTAG = 0.12  # mm egy lapra, 115 g-os matt műnyomó
NF = 50
RSZIN = ["#2b3080", "#a5203f", "#1a655f", "#5a3d82", "#7c5607", "#7a2c66", "#47611a", "#2c4a66"]
GERINC = "#a5203f"
KERDES = "Mi történik, amikor megnyomsz egy gombot?"
HAT = [
    "Az orvos a térded alá koppint, és a lábad kilendül. A jel megjárta a gerincvelőt, téged senki sem kérdezett. A Reflex ugyanígy épül fel: a gomb a böngészőben van, a döntés a kiszolgálón születik, és a kettő között egy nyitott vonal fut. Az egészet Pythonban írod.",
    "Ötven fejezet az első számlálótól az éles kiszolgálóig. Közben felépül az Ügyelet, egy működő hibabejelentő: adatbázissal, belépéssel, élő táblával, képfeltöltéssel, próbákkal. A példák lefutottak a 0.12.1-es kiadáson, és a gép válasza ott áll alattuk.",
    "Mérések a dróton, az üzenetek szó szerint, a nyitva felejtett ajtók, puskalap, hibaüzenetek, átállási tábla és feladatok megoldással.",
]
FENY = "#fcfaf5"
ARANY = "#f6c65b"
EJ, PIROS, PIROSF, KEK = "#14152f", "#f0506e", "#a5203f", "#343a94"


def reszszam(n):
    """Az n. fejezet részének sorszáma, nullától."""
    return max(k for k, x in enumerate(RESZEK) if x[2] <= n)


# ---------- fejezetsávok és részelválasztók ----------
def hullam(t):
    """Az idegrost íve a sávon: t = 0 bal oldalt, t = 1 jobb oldalt. Visszaadja a pontot és az irányt (radián)."""

    def p(u):
        return 10 + 156 * u, 17 + 17 * u + 6.5 * math.sin(u * 2 * math.pi * 1.25)

    (a, b), (c, d) = p(t - 0.004), p(t + 0.004)
    return *p(t), math.atan2(d - b, c - a)


def ag(s, r, x, y, f, h, v, m, szin, op):
    """Elágazó nyúlvány: x, y a töve, f az iránya, h a hossza, v a vastagsága, m a további elágazások száma."""
    P = [(x, y)]
    for _ in range(6):
        f += r.gauss(0, 0.13)
        x, y = x + math.cos(f) * h / 6, y + math.sin(f) * h / 6
        P.append((x, y))
    s.poly(P, None, szin, v, False, op=op)
    if m:
        for j in (-1, 1) if r.random() < 0.85 else (-1, 0, 1):
            ag(s, r, x, y, f + j * r.uniform(0.28, 0.62), h * r.uniform(0.62, 0.88), v * 0.66, m - 1, szin, op)


def savok():
    """Fejezetenként egy sáv: ötvenszemes idegrost, rajta annyi szem teli, ahányadiknál a könyv tart."""
    os.makedirs(KI + "/sav", exist_ok=True)
    for n in range(1, NF + 1):
        s = S(176, 58, RSZIN[reszszam(n)])
        s.kivag(0, 0, 176, 58)
        r = random.Random(n)
        for _ in range(4):
            ag(s, r, r.uniform(50, 176), r.choice((-2, 60)), r.uniform(0.6, 2.5) * r.choice((-1, 1)), 17, 0.9, 4, FENY, 0.10)
        V = [hullam(i / 200)[:2] for i in range(-14, 215)]
        s.poly(V, None, FENY, 0.45, False, op=0.8)
        for k in range(1, NF + 1):
            x, y, f = hullam((k - 0.5) / NF)
            kesz, w, h = k < n, 2.5, 1.05 if k != n else 1.5
            s.o.append(f'<g transform="translate({x:.2f} {y:.2f})rotate({math.degrees(f):.2f})">')
            s.rect(
                -w / 2, -h, w, 2 * h, ARANY if k == n else FENY if kesz else RSZIN[reszszam(n)], None if k <= n else FENY, 0.35, h, op=1 if k == n else round(0.45 + 0.45 * k / n, 2) if kesz else 0.75
            )
            s.o.append("</g>")
        x, y, _ = hullam((n - 0.5) / NF)
        for i in range(12):
            a = i * math.pi / 6
            s.line(x + 3.4 * math.cos(a), y + 3.4 * math.sin(a), x + (6.2 if i % 2 else 4.9) * math.cos(a), y + (6.2 if i % 2 else 4.9) * math.sin(a), ARANY, 0.5)
        s.vege()
        s.ment(f"{KI}/sav/fej_{n:02d}.svg")


def mintak():
    """Részelválasztók: idegsejt nyolc nyúlvánnyal; annyi világít, ahány résznél a könyv tart."""
    for n in range(1, len(RESZEK) + 1):
        c = RSZIN[n - 1]
        s = S(176, 246, c)
        s.kivag(0, 0, 176, 246)
        sx, sy = 142, 222
        for i in range(7, -1, -1):
            r = random.Random(40 + i)
            f = math.radians(176 + 17.5 * i)
            ag(s, r, sx + 5 * math.cos(f), sy + 5 * math.sin(f), f, 20 + 4 * math.sin(i * 1.3), 2.3 if i < n else 1.1, 5, ARANY if i == n - 1 else FENY, 1 if i == n - 1 else 0.6 if i < n else 0.2)
        s.poly([(sx, sy + 4), (sx + 2, sy + 16), (sx - 1, sy + 26), (sx + 3, sy + 40)], None, FENY, 2.2, False)
        for y in (13, 21.5, 30):
            s.rect(sx - 1.4 + (y == 21.5) * 0.4, sy + y - 3, 4, 6.6, FENY, r=2)
        s.circ(sx, sy, 8, FENY)
        s.circ(sx, sy, 2.7, c)
        s.vege()
        s.ment(f"{KI}/minta_resz_{n}.svg")


# ---------- első előzék: a Reflex 0.12.1 minden eleme egy idegsejt nyúlványain ----------
CSOPORT = (
    ("Radix: ablakok, menük", r"themes\.components\.(alert_dialog|dialog|popover|hover_card|tooltip|dropdown_menu|context_menu)$"),
    ("Radix: bevitel", r"themes\.components\.(button|icon_button|checkbox.*|radio.*|segmented_control|select|slider|switch|text_.*|tabs)$"),
    ("Radix: megjelenítés", r"themes\.components\."),
    ("Radix: elrendezés", r"themes\.layout"),
    ("Radix: szöveg", r"themes\.typography"),
    ("Radix: téma", r"themes\.(base|color_mode)"),
    ("Radix: alapelemek", r"radix\.primitives"),
    ("Recharts: diagramok", r"recharts"),
    ("Plotly", r"plotly"),
    ("HTML: űrlap", r"elements\.forms"),
    ("HTML: soron belül", r"elements\.inline"),
    ("HTML: kép, hang, SVG", r"elements\.media"),
    ("HTML: bekezdések", r"elements\.typography"),
    ("HTML: szakaszok", r"elements\.sectioning"),
    ("HTML: táblázat", r"elements\.tables"),
    ("HTML: a többi", r"core\.el\."),
    ("A lap váza", r"core\.(base|react_router)\."),
    ("Vezérlés", r"core\.core\.|reflex_base"),
    ("Külön csomagok", r"."),
)
OSZLOP = 9


def szotag(s, nev, w, sz):
    """Hosszú név két vagy több sorban, a nagybetűk előtt törve."""
    ki = [""]
    for d in re.findall(r"[A-Z]+(?![a-z])|[A-Z][a-z0-9]*|[a-z0-9_]+", nev):
        if ki[-1] and s.szel(ki[-1] + d, sz) > w:
            ki.append(d)
        else:
            ki[-1] += d
    return ki


def elozek():
    """Minden csoport egy nyúlvány, minden elem egy tüske rajta."""
    with open(GY + "/05_KUTATAS/adat/elemek.csv", encoding="utf-8") as f:
        L = list(csv.reader(f, delimiter=";"))[1:]
    G = {n: [] for n, _ in CSOPORT}
    for m, n, e in L:
        G[next(a for a, b in CSOPORT if re.search(b, m))].append((n, bool(e)))
    s = S(346, 246, EJ)
    sz, sor, w, bal = 7.8, 3.32, 330 / OSZLOP, 8
    # oszlopokba rakás: a leghosszabb csoport mindig a legrövidebb oszlopba
    O = [[0, []] for _ in range(OSZLOP)]
    K = {}
    for n, X in G.items():
        X.sort()
        K[n] = [(szotag(s, a, w / 2 - 3.4, sz), b) for a, b in X]
    for n in sorted(K, key=lambda k: -sum(len(a) for a, _ in K[k])):
        o = min(O, key=lambda q: q[0])
        o[0] += (sum(len(a) for a, _ in K[n]) / 2 + 1) * sor + 8
        o[1].append(n)
    O.sort(key=lambda q: -q[0])
    rend = [None] * OSZLOP
    for i, o in enumerate(O):  # a legmagasabb középen
        rend[OSZLOP // 2 + (i + 1) // 2 * (1 if i % 2 else -1)] = o
    test, alja = (173, 224), 190
    r, cimek = random.Random(5), []
    for i, (_, N) in enumerate(rend):
        kx = bal + w * (i + 0.5)

        def ing(y, k=kx, q=i):
            return k + 1.3 * math.sin(y / 15 + q * 1.7)

        y = alja
        for j, n in enumerate(N):
            y0 = y + (7.5 if j else 0)
            b = [y - 1.0, y - 1.0 - sor * 0.3]
            for nev, e in K[n]:
                o = 0 if b[0] >= b[1] else 1
                yy = b[o]
                j2 = -1 if o == 0 else 1
                x = ing(yy)
                s.line(x, yy + 0.5, x + j2 * 1.7, yy - 0.7, KO if not e else PIROS, 0.32)
                s.circ(x + j2 * 1.8, yy - 0.75, 0.5, PIROS if e else KO)
                for q, t in enumerate(nev[::-1]):
                    s.txt(x + j2 * 2.6, yy - q * sor * 0.88, t, sz, "R", "r" if o == 0 else "l", "#ffb3bf" if e else "#dcdcea")
                b[o] -= len(nev) * sor * (0.88 if len(nev) > 1 else 1) + (0.3 if len(nev) > 1 else 0)
            top = min(b) + 1.2
            s.poly([(ing(q), q) for q in [y0 - (y0 - top) * k / 30 for k in range(31)]], None, "#8f93c9", 0.75, False)
            cimek.append((ing(top), top - 1.6, f"{n} {len(K[n])}"))
            y = top - 6.4
        # a vastag ág a sejttestig
        x = ing(alja)
        s.path(f"M{x:.1f} {alja:.1f}C{x:.1f} {alja + 17:.1f} {test[0] + (x - test[0]) * 0.42:.1f} {test[1] - 10:.1f} {test[0]} {test[1]}", None, "#8f93c9", 2.1 - 0.12 * abs(i - 4))
        for _ in range(2):
            ag(s, r, x, alja + 1, math.pi / 2 + r.uniform(-1.1, 1.1), 3.4, 0.35, 1, "#8f93c9", 0.6)
    for x, y, t in cimek:
        s.txt(x, y, t, 8.2, "B", "c", ARANY, halo=EJ)
    s.path(f"M{test[0]} {test[1]}q3 10 -1 26", None, "#8f93c9", 2.4)
    s.circ(*test, 7.5, "#c9cbe8", ry=6.6)
    s.circ(*test, 2.5, PIROS)
    ossz, van = len(L), sum(1 for q in L if q[2])
    s.txt(12, 222, f"Egy sejt, {ossz} elem", 19, "X", szin=FENY)
    s.tor(
        12,
        228.5,
        f"A Reflex 0.12.1 csomagjainak minden elemosztálya, csoportonként egy nyúlványon. A piros tüskéknek saját eseményük is van: {van} ilyen osztály van, és összesen {len({x for q in L for x in q[2].split()})} külön eseményt ismernek.",
        122,
        9,
        szin="#d5d5e2",
    )
    s.tor(
        222,
        224,
        "A forma mintája a kisagy Purkinje-sejtje, ahogy Santiago Ramón y Cajal lerajzolta. A 22. fejezetben ott van az eredeti. A rajzon a belső osztályok is szerepelnek, amelyekkel programozás közben nem találkozol.",
        112,
        9,
        szin="#d5d5e2",
    )
    s.ment(KI + "/elozek_elso.svg")


# ---------- hátsó előzék: minden kiadás egy tüske ----------
HONAPOK = "jan. febr. márc. ápr. máj. jún. júl. aug. szept. okt. nov. dec.".split()


def kiadasok():
    """(idő, név, fajta): 2 új sorozat első végleges kiadása, 1 végleges, 0 próbakiadás. A két csomagnév közös sorban."""
    ki, volt = {}, set()
    for f in ("pypi_pynecone", "pypi_reflex"):
        with open(f"{GY}/05_KUTATAS/adat/{f}.json", encoding="utf-8") as x:
            for v, q in json.load(x)["releases"].items():
                t = min(datetime.datetime.fromisoformat(z["upload_time"]) for z in q)
                ki[f, v] = t
    L = []
    for (f, v), t in sorted(ki.items(), key=lambda q: q[1]):
        m = re.fullmatch(r"(\d+\.\d+)\.\d+(?:\.post\d+)?", v)
        k = 0 if not m else 1 if m[1] in volt else 2
        if m:
            volt.add(m[1])
        L.append((t, v, k, f[5:]))
    return L


def elozek2():
    L = kiadasok()
    s = S(346, 246, PAPIR)
    s.txt(14, 20, f"{len(L)} tüske", 19, "X")
    hetf = sum(1 for q in L if q[0].weekday() == 0)
    vege = sum(1 for q in L if q[0].weekday() > 4)
    nap = len({q[0].date() for q in L})
    s.tor(
        14,
        27,
        f"Az idegkutatók így rajzolják le egy sejt működését: minden kisülés egy függőleges vonal. Itt minden vonal egy kiadás a Python csomagtárában, 2023 januárjától 2026 decemberéig, előbb Pynecone, aztán Reflex néven. Egy sor egy hónap. A kiadások {nap} napra esnek, hétfőre {hetf}, szombatra és vasárnapra összesen {vege}.",
        236,
        9.4,
    )
    for i, (h, c, t) in enumerate(((5.0, PIROS, "új sorozat első végleges kiadása"), (3.4, KEK, "végleges kiadás"), (1.9, "#8a8ca3", "próbakiadás"))):
        x, y = 268, 17 + i * 6.2
        s.line(x, y, x, y - h * 0.8, c, 0.9)
        s.txt(x + 4, y, f"{t}: {sum(1 for q in L if q[2] == 2 - i)}", 8.8)
    x0, w, y0, m = 44, 288, 51, 3.94
    for d in range(1, 32):
        x = x0 + (d - 1) * w / 31
        if d % 5 == 0 or d == 1:
            s.txt(x, y0 - 4.6, str(d) + ".", 7.8, "R", "c", SZURKE)
            s.line(x, y0 - 3.6, x, y0 + 48 * m, "#e7e1d2", 0.25)
    for i in range(48):
        e, h = 2023 + i // 12, i % 12
        y = y0 + (i + 1) * m
        if h == 0:
            s.txt(14, y, str(e), 13, "X")
            if i:
                s.line(14, y - m + 0.35, x0 + w, y - m + 0.35, KO, 0.4)
        s.txt(x0 - 4, y - 0.3, HONAPOK[h], 7.8, "R", "r", SZURKE)
        s.line(x0, y, x0 + w, y, "#ddd8ca", 0.2)
    hely = []
    for t, v, k, _ in sorted(L, key=lambda q: q[2]):
        y = y0 + ((t.year - 2023) * 12 + t.month) * m
        x = x0 + (t.day - 1 + (t.hour + t.minute / 60) / 24) * w / 31
        s.line(x, y, x, y - (1.6, 2.7, 3.7)[k], ("#8a8ca3", KEK, PIROS)[k], (0.32, 0.42, 0.95)[k])
        if k == 2:
            hely.append((x, y, v))
    osszes = [(x0 + (t.day - 1 + (t.hour + t.minute / 60) / 24) * w / 31, y0 + ((t.year - 2023) * 12 + t.month) * m) for t, *_ in L]
    for x, y, v in hely:  # a felirat arra az oldalra kerül, ahol nem takar tüskét
        b, j = (sum(1 for a, c in osszes if c == y and 0.3 < o * (a - x) < 12) for o in (-1, 1))
        s.txt(x + (1.4 if j <= b else -1.4), y - 0.7, v, 8.2, "KB", "l" if j <= b else "r", PIROSF)
    s.ment(KI + "/elozek_hatso.svg")


def forditsd(nev, t):
    p = f"{GY}/04_FORRAS/typst/{nev}.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=f"{KI}/{nev}.pdf", root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def elozekpdf():
    for nev, szin in (("elozek_elso", EJ), ("elozek_hatso", PAPIR)):
        forditsd(
            nev,
            f'#set document(title: "{CIM}, előzék", author: "{SZERZO}")\n#set page(width: 346mm, height: 246mm, margin: 0mm, fill: rgb("{szin}"))\n#image("/01_BORITO_ELOZEK/{nev}.svg", width: 346mm)\n',
        )


def kepek():
    """A renderek a helyükre, a keménytáblás kötéshez 18 mm tükrözött behajtással."""
    os.makedirs(KEP, exist_ok=True)
    for n in ("boritokep", "hatkep", "cimkep", "kozelkep"):
        with Image.open(f"{GY}/03_KEPEK_RENDEREK/{n}.jpg") as k:
            k.convert("RGB").save(f"{KEP}/{n}.jpg", quality=92, optimize=True)
    shutil.copyfile(f"{KEP}/boritokep.jpg", KI + "/boritokep.jpg")
    for n, bal, jobb in (("boritokep", 0, 180), ("hatkep", 180, 0)):
        with Image.open(f"{KEP}/{n}.jpg") as k:
            w, h = k.size
            v = Image.new("RGB", (w + bal + jobb, h + 360))
            f, t = ImageOps.flip(k), ImageOps.mirror(k)
            v.paste(k, (bal, 180))
            v.paste(t.crop((0, 0, jobb, h)) if jobb else t.crop((w - bal, 0, w, h)), (w if jobb else 0, 180))
            v.paste(f.crop((0, h - 180, w, h)), (bal, 0))
            v.paste(f.crop((0, 0, w, 180)), (bal, h + 180))
            sarok = v.crop((w - 180, 0, w, h + 360)) if jobb else v.crop((bal, 0, bal + 180, h + 360))
            sarok = ImageOps.mirror(sarok)
            for a, b in ((0, 180), (h + 180, h + 360)):
                v.paste(sarok.crop((0, a, 180, b)), (w if jobb else 0, a))
            v.save(f"{KI}/{n}_behajtas.jpg", quality=90)


def borito(nev, w, h, ger, kif, perem=0.0):
    """w x h: egy tábla mérete, ger: gerinc, kif: kifutó vagy behajtás, perem: a kötés nyílása."""
    W, H = 2 * w + ger + 2 * kif, h + 2 * kif
    ex = kif + w + ger
    if perem:
        kepek = f'#place(top + left, image("/01_BORITO_ELOZEK/hatkep_behajtas.jpg", width: 194mm))\n#place(top + left, dx: {ex}mm, image("/01_BORITO_ELOZEK/boritokep_behajtas.jpg", width: 194mm))'
    else:
        kepek = f'#place(top + left, image("/03_KEPEK_RENDEREK/kesz/hatkep.jpg", width: 176mm))\n#place(top + left, dx: {ex - 3}mm, image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 176mm))'
    t = f"""#set page(width: {W}mm, height: {H}mm, margin: 0mm, fill: rgb("{TINTA}"))
#set document(title: "{CIM}, borító", author: "{SZERZO}")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("{PAPIR}"), hyphenate: false)
#set par(justify: false)
{kepek}
#place(top + left, dx: {kif + w}mm, rect(width: {ger}mm, height: {H + 1}mm, fill: rgb("{GERINC}")))
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 13}mm, text(size: 14pt, weight: 500)[{SZERZO}])
#place(top + left, dx: {ex + perem + 15}mm, dy: {kif + 24}mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 52pt, weight: 800)[{CIM}])
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 44}mm, block(width: 128mm, text(size: 14pt, weight: 500)[{ALCIM}]))
#place(top + left, dx: {kif + 18}mm, dy: {kif + 16}mm, block(width: {w - 36 - perem}mm)[
  #text(size: 19pt, weight: 800, fill: rgb("{ARANY}"))[{KERDES}]
  #v(2mm)
  #set text(font: "Konyv Serif", size: 11.8pt)
  #set par(leading: 0.68em, spacing: 1.05em)
  {(chr(10) * 2).join(HAT)}

  #v(2mm) #text(font: "Recursive Sans", size: 10.6pt, weight: 500)[Minősítés: doktrína]
])
"""
    if ger >= 7:
        t += f"""#place(top + left, dx: {kif + w}mm, dy: 0mm, box(width: {ger}mm, height: {H}mm, align(center + horizon, rotate(90deg, reflow: true, box(width: {h - 34}mm)[#set align(horizon)
#text(size: {min(17, ger * 1.5):.1f}pt, weight: 800)[{CIM}] #h(1fr) #text(size: {min(12, ger):.1f}pt)[{SZERZO}]]))))
"""
    forditsd(nev, t)


def main(n):
    kepek()
    mintak()
    savok()
    elozek()
    elozek2()
    elozekpdf()
    ger = math.ceil(n / 2 * PAPIRVASTAG * 2) / 2 + 0.5
    borito("borito_puha", 170, 240, ger, 3)
    # keménytáblás: 3 mm-rel nagyobb tábla, 2,5 mm lemez, 8 mm nyílás, 18 mm behajtás
    borito("borito_kemenytablas", 176, 246, ger + 6, 18, 8)
    print("gerinc:", ger, "mm; keménytáblás gerinc:", ger + 6, "mm")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 256)
