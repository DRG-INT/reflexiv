"""A könyv rajzai, második fele (25–50. fejezet). A rajz.py hívja."""

import json
import os

from rajzseged import ablak, ember, gomb, henger, ideg, iksz, kozep, lakat, ora, pipa, szikra
from svg import FENY, HFENY, HIDEG, HJEL, HOMOK, HTENGER, IDEG, JEL, KO, PAPIR, SFENY, SIDEG, SJEL, STENGER, SZURKE, TENGER, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))


def adat(nev):
    with open(f"{ITT}/../../06_PELDAK/meres/{nev}.json", encoding="utf-8") as f:
        return json.load(f)


def ezres(n):
    return f"{n:,}".replace(",", " ") if n > 9999 else str(n)


def tized(v):
    return f"{v:g}".replace(".", ",")


# ---------- 25. fejezet ----------
def esemeny():
    s = S(126, 56)
    L = [
        ("name", "Eset.ertekel", "melyik kezelő", HJEL, JEL, SJEL),
        ("payload", '{"hany": 5}', "milyen adattal", HFENY, FENY, SFENY),
        ("router_data", '"/eset/7"', "melyik lapról", HIDEG, IDEG, SIDEG),
    ]
    s.rect(0, 12, 126, 20, PAPIR, TINTA, 0.6, 1.4)
    for i, (n, t, m, h, c, sc) in enumerate(L):
        x = 1.6 + i * 41.4
        kozep(s, x, 13.6, 40, 16.8, h, [(n, 7.8, "K", SZURKE), (t, 9.4, "KB", sc)], st=c, lw=0.6)
        s.txt(x + 20, 8, m, 8.8, "B", "c", sc)
        s.nyil(x + 20, 33, x + 20, 40, sc, 0.6)
    for i, (a, b) in enumerate((("kikeresi a névsorból", "ha nincs ott, elutasít"), ("típus szerint átalakít", "a tartalmat te ellenőrzöd"), ("beállítja a routert", "a self.router innen tud"))):
        x = 21.6 + i * 41.4
        s.txt(x, 45, a, 8.4, "B", "c")
        s.txt(x, 49.6, b, 8, "I", "c", SZURKE)
    return s


# ---------- 26. fejezet ----------
def lancolat():
    s = S(126, 66)
    for x, cim in ((0, "yield"), (65, "return")):
        s.rect(x, 0, 61, 66, HOMOK, r=1.4)
        s.txt(x + 4, 7, cim, 10, "KB", szin=SIDEG if not x else SJEL)
        s.line(x + 54, 12, x + 54, 62, SFENY, 0.6)
        s.txt(x + 57, 7, "böngésző", 7.8, al="r", szin=SFENY)
    kozep(s, 6, 12, 26, 48, HIDEG, [("egy kezelő", 8.6, "B", SIDEG), ("végig fut", 7.8, "R", SZURKE)], st=IDEG, lw=0.6)
    for y, t in ((18, "töltöm…"), (36, "félkész"), (54, "kész")):
        s.nyil(32.8, y, 53, y, STENGER, 0.6)
        s.txt(43, y - 1.6, t, 7.8, "I", "c", STENGER)
    for y, t, c, h, sc in ((12, "belep", JEL, HJEL, SJEL), (29, "valaki más", KO, PAPIR, SZURKE), (46, "udvozol", JEL, HJEL, SJEL)):
        kozep(s, 71, y, 26, 13, h, [(t, 8.4, "KB" if c == JEL else "I", sc)], st=c, lw=0.6)
        s.nyil(97.8, y + 6.5, 118, y + 6.5, STENGER if c == JEL else KO, 0.6)
    s.path("M71 20C66.5 30 66.5 42 69.6 50", None, JEL, 0.6, "1.4 1.1")
    s.nyil(69.2, 48.6, 70.6, 51.6, JEL, 0.6, 1.8)
    return s


# ---------- 27. fejezet ----------
def hatter():
    s = S(126, 66)
    for k, cim in enumerate(("Közönséges kezelő", "Háttérkezelő")):
        y = 2 + k * 34
        s.txt(0, y + 3, cim, 9.2, "B", szin=SIDEG if k else SJEL)
        for q, t in enumerate(("munka", "zár", "más kattint")):
            s.txt(0, y + 10.6 + q * 7, t, 8, szin=SZURKE)
            s.line(22, y + 9.4 + q * 7, 126, y + 9.4 + q * 7, KO, 0.35)
        s.rect(26, y + 7, 84, 4.8, IDEG if k else JEL, r=0.7)
        if not k:
            s.rect(26, y + 14, 84, 4.8, JEL, r=0.7)
            s.txt(68, y + 17.5, "végig fogja", 7.8, "B", "c", PAPIR)
            s.circ(48, y + 23.4, 1.3, FENY, SFENY, 0.4)
            s.line(49.4, y + 23.4, 111, y + 23.4, SFENY, 0.5, "1.3 1.1")
            szikra(s, 113, y + 23.4, SJEL, 1.2)
            s.txt(80, y + 27.8, "várakozik", 7.8, "I", "c", SFENY)
        else:
            for x in (50, 77, 104):
                s.rect(x, y + 14, 6, 4.8, JEL, r=0.7)
                s.line(x + 3, y + 11.8, x + 3, y + 14, SJEL, 0.4)
            for x in (38, 66, 92):
                s.circ(x, y + 23.4, 1.3, FENY, SFENY, 0.4)
                pipa(s, x + 4.4, y + 23.4, m=0.9)
            s.txt(26.4, y + 15.4, "async with self", 7, "K", szin=SJEL)
    return s


# ---------- 28. fejezet ----------
def reakcio():
    """Vonalábra: a mért reakcióidő a hálózat késésének függvényében."""
    s = S(126, 66)
    D = adat("ut")["sorok"]

    def X(r):
        return 14 + r / 200 * 76

    def Y(v):
        return 56 - (v - 150) / 300 * 50

    for v in (150, 200, 250, 300, 350, 400, 450):
        s.line(14, Y(v), 90, Y(v), KO, 0.25)
        s.txt(12, Y(v) + 1, str(v), 7.8, al="r", szin=SZURKE)
    for r in (0, 50, 100, 150, 200):
        s.txt(X(r), 60.4, str(r), 7.8, al="c", szin=SZURKE)
    s.txt(52, 65, "a hálózat oda-vissza útja, ezredmásodperc", 8, "I", "c", SZURKE)
    for k, c, sc, t in (("kiszolgalo", JEL, SJEL, ("a kiszolgáló órája", "a játékos ideje és az út")), ("helyi", IDEG, SIDEG, ("a böngésző órája", "a játékos ideje"))):
        P = [(X(d["rtt"]), Y(d[k])) for d in D]
        s.poly(P, None, c, 0.8, False)
        for x, y in P:
            s.circ(x, y, 1.3, c, PAPIR, 0.5)
        s.txt(93, P[-1][1] + 0.4, t[0], 8.4, "B", szin=sc)
        s.txt(93, P[-1][1] + 4.4, t[1], 7.8, szin=SZURKE)
        s.txt(P[-1][0], P[-1][1] - 2.6, str(D[-1][k]), 8, "B", "r", sc)
    s.txt(14, 3.4, "mért reakcióidő, ezredmásodperc", 8, "I", szin=SZURKE)
    return s


# ---------- 29. fejezet ----------
def fekek():
    s = S(126, 50)
    K = [2, 5, 7.5, 10, 13, 15.5, 18, 21, 23.5, 26, 52, 55, 57.5, 60, 62.5]
    s.txt(0, 5.6, "kattintás", 8, szin=SZURKE)
    for x in K:
        s.rect(30 + x * 1.3, 2, 1.1, 5, KO, r=0.4)
    ritka, volt = [], -99
    for x in K:
        if x - volt >= 9:
            ritka.append(x)
            volt = x
    for i, (n, L, c, sc, m) in enumerate(
        (("fék nélkül", K, JEL, SJEL, "mind"), ("throttle", ritka, FENY, SFENY, "az eleje, aztán szünet"), ("debounce", [26 + 7, 62.5 + 7], TENGER, STENGER, "csak a vége, ha csend lett"))
    ):
        y = 16 + i * 13
        s.txt(0, y + 1.2, n, 8.4, "KB" if i else "B", szin=sc)
        s.line(30, y, 124, y, KO, 0.35)
        for x in L:
            s.circ(30.5 + x * 1.3, y, 1.35, c)
        s.txt(30, y + 5.6, m, 7.8, "I", szin=SZURKE)
        s.txt(125, y - 2.6, str(len(L)), 9.4, "B", "r", sc)
    return s


# ---------- 30. fejezet ----------
def utvonal():
    s = S(126, 60)
    s.rect(0, 0, 80, 60, HFENY, r=1.4)
    s.rect(86, 0, 40, 60, HIDEG, r=1.4)
    s.txt(4, 6.4, "a böngészőben, helyben", 8.6, "B", szin=SFENY)
    s.txt(122, 6.4, "kiszolgáló", 8.6, "B", "r", SIDEG)
    for x, t, c in ((4, "/", KO), (45, "/eset/7", FENY)):
        ablak(s, x, 12, 31, 32, t, c)
    for i in range(4):
        s.rect(7, 20 + i * 5.4, 25, 3.4, HJEL if i == 1 else HOMOK, JEL if i == 1 else None, 0.4, 0.6)
    s.rect(48, 20, 18, 3, KO, r=0.8)
    s.rect(48, 26, 25, 13, HTENGER, TENGER, 0.4, 0.8)
    s.nyil(35.8, 26, 44, 26, SFENY, 0.8, 2.6)
    s.txt(40, 51, "a kód már itt van, csak a kép cserélődik", 8, "I", "c", SZURKE)
    kozep(s, 92, 20, 28, 12, IDEG, [("on_load", 8.8, "KB", PAPIR)])
    ideg(s, 76.8, 23, 91, 23, JEL, 1)
    ideg(s, 91, 29.6, 76.8, 29.6, STENGER, 1)
    s.txt(106, 38, "csak az eset", 8, "I", "c", SIDEG)
    s.txt(106, 41.8, "adatait küldi", 8, "I", "c", SIDEG)
    s.txt(106, 53, "ugyanaz az állapot", 7.8, "B", "c", SIDEG)
    return s


# ---------- 31. fejezet ----------
def kozos():
    s = S(126, 66)
    s.rect(0, 0, 126, 34, HIDEG, r=1.4)
    s.txt(4, 6, "kiszolgáló", 8.4, "B", szin=SIDEG)
    kozep(s, 44, 7, 38, 16, IDEG, [("Fal „fal”", 8.8, "KB", PAPIR), ("jelenlevok: 2", 8, "K", PAPIR)])
    for x, n, c, t in ((6, "Ákos", JEL, "szuro: uj"), (92, "Emese", TENGER, "szuro: mind")):
        kozep(s, x, 11, 28, 12, PAPIR, [("saját State", 7.6, "R", SZURKE), (t, 7.8, "KB", TINTA)], st=c, lw=0.6)
        ablak(s, x - 2, 44, 32, 21, "", c)
        s.txt(x + 14, 55, n, 9.4, "B", "c")
        s.txt(x + 14, 60, "jelenlévő: 2", 8, al="c", szin=SIDEG)
        s.nyil(x + 8, 23.8, x + 8, 43, c, 0.5)
    ideg(s, 53, 24, 32, 43.4, SIDEG, 3)
    ideg(s, 73, 24, 94, 43.4, SIDEG, 3)
    s.txt(63, 50, "a közös mező", 8.2, "I", "c", SIDEG)
    s.txt(63, 54, "mindkettőhöz elér", 8.2, "I", "c", SIDEG)
    return s


def hirdeto():
    s = S(126, 74)
    ablak(s, 0, 2, 30, 22, "Ákos", JEL)
    kozep(s, 5, 12, 20, 7, JEL, [("Átveszem", 8.2, "B", PAPIR)])
    s.nyil(30.8, 12, 47, 12, JEL, 0.7)
    kozep(s, 48, 4, 30, 16, HIDEG, [("Tabla.atvesz", 8.2, "KB", SIDEG)], st=IDEG, lw=0.6)
    s.nyil(78.8, 12, 97, 12, STENGER, 0.7)
    henger(s, 98, 1, 22, 22, HTENGER, TENGER, 0.5)
    s.txt(109, 14.4, "adatbázis", 7.8, "B", "c", STENGER)
    kozep(s, 44, 31, 38, 12, IDEG, [("Hirdeto.valtozat", 7.8, "K", PAPIR), ("41 → 42", 9.8, "KB", PAPIR)])
    s.nyil(63, 20.8, 63, 30, SIDEG, 0.7)
    N = [("Ákos", "uj", 0), ("Emese", "mind", 44), ("Réka", "folyamatban", 88)]
    for n, sz, x in N:
        ablak(s, x, 54, 38, 20, "", FENY)
        s.txt(x + 19, 64, n, 8.8, "B", "c")
        s.txt(x + 19, 69.4, f"szűrő: {sz}", 7.8, "K", "c", SZURKE)
        s.nyil(63 + (x - 44) * 0.22, 43.8, x + 19, 53, SIDEG, 0.6)
    s.path("M124.6 53V12", None, STENGER, 0.6)
    s.nyil(124.6, 12, 120.6, 12, STENGER, 0.6)
    s.txt(122, 40, "ki-ki a magáét", 8, "I", "r", STENGER)
    s.txt(122, 44, "kérdezi le", 8, "I", "r", STENGER)
    for x, y, n, c in ((30, 5, 1, SJEL), (98, 5, 2, STENGER), (44, 31, 3, SIDEG), (124.6, 50, 4, STENGER)):
        gomb(s, x, y, n, c, 2, 7.6)
    return s


# ---------- 32. fejezet ----------
def hibak():
    s = S(126, 56)
    P = [("a naplóban", "te, utólag", SIDEG, IDEG), ("fejlesztéskor", "te, azonnal", SFENY, FENY), ("élesben", "a látogató", SJEL, JEL)]
    for i, (a, b, sc, c) in enumerate(P):
        x = i * 43
        s.txt(x, 4, a, 9.2, "B", szin=sc)
        s.txt(x + 40, 4, b, 7.8, "I", "r", SZURKE)
        if i:
            ablak(s, x, 7, 40, 48, "", c)
        else:
            s.rect(x, 7, 40, 48, TINTA, r=1.1)
    for j, t in enumerate(("11:32:07 ERROR", "Hibajel: 7c1f0a", "Traceback:", "  tabla.py, 88", "  esetek.py, 41", "ValueError:", "  'hetvenhet'")):
        s.txt(2.6, 13 + j * 5.6, t, 7.6, "KB" if j in (1, 5) else "K", szin="#f3a9b8" if j in (1, 5) else PAPIR)
    s.rect(46, 15, 34, 24, HJEL, JEL, 0.5, 0.8)
    for j, t in enumerate(("ValueError", "'hetvenhet'", "Tabla.nyit")):
        s.txt(48.4, 20.4 + j * 6, t, 8, "KB" if j == 0 else "K", szin=SJEL if j == 0 else TINTA)
    s.txt(63, 46, "a kivétel szövege is", 7.8, "I", "c", SZURKE)
    for j in range(4):
        s.rect(89, 15 + j * 4.4, 30 - j * 4, 2.2, KO, r=0.9)
    s.rect(89, 36, 34, 15.6, PAPIR, JEL, 0.6, 1)
    s.txt(91.4, 41, "Ez most nem ment.", 7.8, "B")
    s.txt(91.4, 45, "Hibajel:", 7.8, szin=SZURKE)
    s.txt(91.4, 49.2, "7c1f0a", 9, "KB", szin=SJEL)
    return s


# ---------- 33. fejezet ----------
def idozona():
    s = S(126, 46)
    s.txt(63, 3.6, "ugyanaz a pillanat", 8.4, "I", "c", SZURKE)
    for i, (cim, t, al, h, c, sc, p) in enumerate(
        (
            ("kiszolgáló", "10:32 UTC", "datetime.now(UTC)", HIDEG, IDEG, SIDEG, 632),
            ("adatbázis", "10:32", "időzóna nélkül, ezért kell a szabály", HTENGER, TENGER, STENGER, 632),
            ("látogató", "11:32", "rx.moment, a saját órája", HFENY, FENY, SFENY, 692),
        )
    ):
        x = i * 44
        s.rect(x, 6, 38, 38, h, c, 0.5, 1.2)
        ora(s, x + 19, 17, 8, p, sc)
        s.txt(x + 19, 30, t, 10, "KB", "c", sc)
        s.txt(x + 19, 35.6, cim, 8.6, "B", "c")
        s.tor(x + 19, 39.4, al, 36, 7.2, al="c", szin=SZURKE)
        if i:
            s.nyil(x - 5.4, 17, x - 0.6, 17, SZURKE, 0.7)
    return s


# ---------- 34. fejezet ----------
def nplusz():
    s = S(126, 50)
    s.txt(0, 4, "soronként: 21 út", 9.2, "B", szin=SJEL)
    for i in range(21):
        x = i * 6
        s.rect(x, 8, 3.9, 7, HJEL, JEL, 0.3, 0.4)
        s.rect(x + 3.9, 8, 1.3, 7, JEL, r=0.2)
    s.txt(0, 27, "együtt: 1 út", 9.2, "B", szin=STENGER)
    s.rect(0, 31, 3.9, 7, HTENGER, TENGER, 0.3, 0.4)
    s.rect(3.9, 31, 4.2, 7, TENGER, r=0.2)
    s.rect(70, 31, 3.9, 7, HOMOK, SZURKE, 0.3, 0.4)
    s.txt(76, 36, "az út oda és vissza", 8.2)
    s.rect(70, 41, 3.9, 7, SZURKE, r=0.2)
    s.txt(76, 46, "maga a keresés", 8.2)
    s.txt(12, 36, "idő →", 8, "I", szin=SZURKE)
    return s


def verseny():
    s = S(126, 72)
    for x, cim, c in ((0, "Két lépésben", SJEL), (65, "Egy lépésben", STENGER)):
        s.rect(x, 0, 61, 72, HOMOK, r=1.4)
        s.txt(x + 4, 7, cim, 9.6, "B", szin=c)
        for d, n in ((15, "Ákos"), (46, "Emese")):
            s.txt(x + d, 13.4, n, 8.4, "B", "c")
            s.line(x + d, 15, x + d, 60, KO, 0.5)
    for y, d, t, h, c in ((17, 15, "szabad?", HFENY, FENY), (25, 46, "szabad?", HFENY, FENY), (35, 15, "igen, enyém", HJEL, JEL), (44, 46, "igen, enyém", HJEL, JEL)):
        kozep(s, d - 12, y, 24, 7, h, [(t, 8, "B", TINTA)], st=c, lw=0.5)
    s.txt(30.5, 66, "Emese felülírta Ákost", 8.4, "I", "c", SJEL)
    kozep(s, 68, 20, 27, 14, HTENGER, [("UPDATE … WHERE", 7.4, "KB", STENGER), ("felelos IS NULL", 7.4, "KB", STENGER)], st=TENGER, lw=0.6)
    kozep(s, 68, 36, 27, 7, TENGER, [("1 sor: enyém", 8, "B", TINTA)])
    kozep(s, 98, 36, 27, 14, HTENGER, [("UPDATE … WHERE", 7.4, "KB", STENGER), ("felelos IS NULL", 7.4, "KB", STENGER)], st=TENGER, lw=0.6)
    kozep(s, 98, 52, 27, 7, PAPIR, [("0 sor: elkésett", 8, "B", TINTA)], st=SZURKE)
    s.txt(95.5, 66, "pontosan egy nyer", 8.4, "I", "c", STENGER)
    return s


# ---------- 35. fejezet ----------
def vandorlas():
    s = S(126, 52)
    A = ["ember", "eset", "bejegyzes", "jegy"]
    for i, (cim, T) in enumerate((("üres", []), ("0001", A), ("0002", [*A, "kudarc"]))):
        x = i * 47
        s.rect(x, 7, 32, 44, HTENGER if i else HOMOK, TENGER if i else KO, 0.6, 1.2)
        s.txt(x + 16, 4, cim, 9, "KB" if i else "B", "c", STENGER if i else SZURKE)
        for j, t in enumerate(T):
            uj = i == 2 and j == 4
            kozep(s, x + 4, 10.4 + j * 8, 24, 6.6, JEL if uj else PAPIR, [(t, 8, "KB", PAPIR if uj else TINTA)], st=JEL if uj else TENGER)
        if i:
            m = x - 7.5
            s.nyil(x - 14.2, 24, x - 0.8, 24, SIDEG, 0.8, 2.4)
            s.nyil(x - 0.8, 33, x - 14.2, 33, SZURKE, 0.5, 2)
            s.txt(m, 21.6, "upgrade", 7.2, "K", "c", SIDEG)
            s.txt(m, 37, "downgrade", 7.2, "K", "c", SZURKE)
    return s


# ---------- 36. fejezet ----------
def fiokok():
    s = S(126, 66)
    s.rect(0, 0, 66, 66, HFENY, r=1.4)
    s.rect(98, 0, 28, 66, HIDEG, r=1.4)
    s.txt(4, 6.6, "böngésző", 8.8, "B", szin=SFENY)
    s.txt(112, 6.6, "kiszolgáló", 8.8, "B", "c", SIDEG)
    for i, (n, _, m, c) in enumerate(
        (("süti", "Cookie", "lejáratig", JEL), ("helyi tároló", "LocalStorage", "amíg nem törlik", FENY), ("munkamenet-tároló", "SessionStorage", "amíg a fül él", TENGER))
    ):
        y = 11 + i * 18
        s.rect(4, y, 58, 15, PAPIR, c, 0.6, 1)
        s.rect(6, y + 2, 54, 11, None, KO, 0.35, 0.6)
        s.rect(46, y + 6.6, 9, 1.9, c, r=0.9)
        s.txt(9, y + 6.4, n, 8.8, "B")
        s.txt(9, y + 10.4, m, 7.8, "I", szin=SZURKE)
    kozep(s, 101, 12, 22, 34, IDEG, [("State", 8.8, "KB", PAPIR), ("három", 7.8, "R", PAPIR), ("mező", 7.8, "R", PAPIR)])
    ideg(s, 67, 22, 100, 22, JEL)
    ideg(s, 100, 36, 67, 36, STENGER)
    s.txt(82, 18.6, "a lap nyitásakor", 7.8, "B", "c", SJEL)
    s.txt(82, 41, "ha változott", 7.8, "B", "c", STENGER)
    s.path("M66 56H96", None, SJEL, 0.5, "1.4 1.1")
    s.nyil(94, 56, 98, 56, SJEL, 0.5)
    s.txt(82, 53.6, "a süti minden", 7.8, "I", "c", SJEL)
    s.txt(82, 60.4, "HTTP-kéréssel is", 7.8, "I", "c", SJEL)
    return s


# ---------- 37. fejezet ----------
def feltoltes():
    s = S(126, 56)
    s.rect(0, 26, 126, 8, HOMOK, r=1)
    K = [("méret", "túl nagy"), ("képpont", "felfújódik"), ("újrarajzol", "nem kép"), ("új név", "../../")]
    kozep(s, 0, 22, 17, 16, HJEL, [("foto.png", 7.4, "KB", SJEL), ("azt mondja", 7, "I", SZURKE)], st=JEL, lw=0.6)
    for i, (k, r) in enumerate(K):
        x = 24 + i * 20.5
        s.rect(x, 14, 3, 32, IDEG, r=0.6)
        s.rect(x, 26, 3, 8, PAPIR, IDEG, 0.4)
        s.txt(x + 1.5, 10.6, k, 8.4, "B", "c", SIDEG)
        s.nyil(x - 3.4 if i else 18, 30, x + 5, 30, STENGER, 0.7, 2.2)
        s.nyil(x - 1.4, 37, x - 1.4, 50, JEL, 0.4, 1.6)
        s.txt(x - 1.4, 54, r, 7.6, "I", "c", SJEL)
    s.rect(107, 18, 19, 24, HTENGER, TENGER, 0.6, 1)
    s.txt(116.5, 26, "képek/", 8, "KB", "c", STENGER)
    s.txt(116.5, 31, "8c3f…webp", 7, "K", "c")
    pipa(s, 116.5, 37, m=1.5, lw=0.8)
    s.nyil(89.6, 30, 106, 30, STENGER, 0.7, 2.2)
    s.txt(116, 47, "rögzített típus", 7.4, "I", "c", SZURKE)
    s.txt(116.5, 50.6, "nosniff", 7.4, "K", "c", SZURKE)
    return s


# ---------- 38. fejezet ----------
def api():
    s = S(126, 58)
    ember(s, 12, 9, 1.5, SFENY)
    s.txt(12, 25, "ember", 8.4, "B", "c", SFENY)
    s.rect(3, 34, 18, 12, PAPIR, SZURKE, 0.6, 1)
    s.txt(12, 41.8, "28", 11, "B", "c", SJEL)
    s.line(12, 46, 12, 49, SZURKE, 0.6)
    s.txt(12, 54, "kijelző", 8.4, "B", "c", SZURKE)
    s.rect(52, 2, 6, 54, IDEG, r=1)
    s.txt(56.2, 29, ":8000", 8.4, "KB", "c", PAPIR, -90)
    ideg(s, 24, 14, 51, 14, JEL)
    s.txt(37, 10.4, "WebSocket", 8, "B", "c", SJEL)
    s.nyil(24, 40, 51, 40, SZURKE, 0.7)
    s.txt(37, 37.6, "GET /helyzet", 7.8, "KB", "c", TINTA)
    kozep(s, 70, 4, 56, 20, HIDEG, [("Reflex", 9.6, "B", SIDEG), ("fül, állapot, események, védelem", 7.8, "R", SZURKE)], st=IDEG, lw=0.6)
    kozep(s, 70, 32, 56, 20, HFENY, [("felulet.py", 9.2, "KB", SFENY), ("se fül, se állapot:", 7.8, "R", SZURKE), ("magadnak kell ellenőrizned", 7.8, "R", SZURKE)], st=FENY, lw=0.6)
    s.nyil(58.8, 14, 69, 14, JEL, 0.7)
    s.nyil(58.8, 40, 69, 42, SZURKE, 0.7)
    return s


# ---------- 39. fejezet ----------
def ajtok():
    s = S(126, 66)
    s.txt(0, 4, "ahogy te látod", 9, "B", szin=SFENY)
    ablak(s, 0, 8, 50, 50, "localhost:3000")
    for i, t in enumerate(("Átveszem", "Lezárom")):
        kozep(s, 6, 19 + i * 12, 26, 8, SFENY, [(t, 8.4, "B", PAPIR)])
    s.rect(6, 43, 26, 8, None, KO, 0.5, 0.8, "1.4 1.1")
    s.txt(19, 48.2, "elrejtve", 8, "I", "c", SZURKE)
    s.txt(72, 4, "ahogy a kiszolgáló látja", 9, "B", szin=SIDEG)
    for i, (n, zar) in enumerate((("Tabla.atvesz", 1), ("EsetLap.lezar", 1), ("Rossz.allit", 0), ("Tabla.lapoz", 1), ("Belepes.belep", 1))):
        y = 8 + i * 11.6
        s.rect(72, y, 54, 9.4, HIDEG if zar else HJEL, IDEG if zar else JEL, 0.6, 0.8)
        s.txt(76, y + 6.2, n, 8.8, "KB", szin=SIDEG if zar else SJEL)
        lakat(s, 120, y + 5.9, 0.62, nyitva=not zar, fill=HFENY if zar else HJEL, st=SFENY if zar else JEL)
    s.nyil(32.8, 23, 71, 12.7, SFENY, 0.5)
    s.nyil(32.8, 35, 71, 24.3, SFENY, 0.5)
    s.path("M31 64H62L70 38", None, JEL, 0.7, "1.6 1.1")
    s.nyil(68.6, 42.4, 71, 36.6, JEL, 0.7)
    s.txt(0, 65, "gomb nélkül, kézzel", 8.2, "B", szin=SJEL)
    return s


# ---------- 40. fejezet ----------
def belepes():
    s = S(126, 72)
    s.txt(17, 4, "látogató", 8.8, "B", "c", SFENY)
    s.txt(63, 4, "kiszolgáló", 8.8, "B", "c", SIDEG)
    s.txt(110, 4, "adatbázis", 8.8, "B", "c", STENGER)
    s.rect(38, 7, 50, 65, HIDEG, r=1.4)
    kozep(s, 2, 11, 30, 13, HFENY, [("e-mail, jelszó", 8.4, "B", TINTA)], st=FENY)
    kozep(s, 44, 11, 38, 13, PAPIR, [("scrypt(jelszó, só)", 8, "KB", SIDEG), ("szándékosan lassú", 7.6, "I", SZURKE)], st=IDEG)
    kozep(s, 95, 11, 30, 13, HTENGER, [("só + lenyomat", 8, "B", STENGER)], st=TENGER)
    s.nyil(32.8, 17.5, 43, 17.5, JEL, 0.7)
    s.nyil(94.2, 17.5, 83, 17.5, STENGER, 0.7)
    s.txt(88.6, 15.4, "ugyanaz?", 7.4, "I", "c", STENGER, halo=PAPIR)
    s.nyil(63, 24.8, 63, 35, SIDEG, 0.7)
    s.txt(65, 31.4, "igen", 8, "I", szin=SIDEG)
    kozep(s, 44, 36, 38, 12, PAPIR, [("32 bájt véletlen", 8.4, "B", SIDEG)], st=IDEG)
    kozep(s, 2, 36, 30, 12, HFENY, [("a jegy", 8.6, "B", TINTA)], st=FENY)
    kozep(s, 95, 36, 30, 12, HTENGER, [("SHA-256(jegy)", 7.6, "KB", STENGER)], st=TENGER)
    s.nyil(43, 42, 33, 42, STENGER, 0.7)
    s.nyil(82.8, 42, 94, 42, STENGER, 0.7)
    s.path("M17 48.6V61H42", None, JEL, 0.6)
    s.nyil(40, 61, 43.4, 61, JEL, 0.6)
    kozep(s, 44, 55, 38, 12, PAPIR, [("ki ez, és él-e még?", 8.2, "B", SIDEG)], st=IDEG)
    s.path("M110 48.6V61H85", None, STENGER, 0.6)
    s.nyil(86, 61, 82.8, 61, STENGER, 0.6)
    s.txt(4, 66, "minden új lapnál", 7.8, "I", szin=SZURKE)
    return s


# ---------- 41. fejezet ----------
def munkamenet():
    s = S(126, 54)
    ablak(s, 0, 4, 40, 46, "böngésző", FENY)
    kozep(s, 4, 14, 32, 13, HFENY, [("fülazonosító", 8.4, "B", TINTA), ("8a120f4a…", 7.6, "K", SZURKE)], st=FENY)
    kozep(s, 4, 32, 32, 13, HJEL, [("aláírt süti", 8.4, "B", SJEL), ("HttpOnly", 7.6, "K", SZURKE)], st=JEL)
    kozep(s, 58, 18, 26, 22, IDEG, [("összetartozik?", 8, "B", PAPIR), ("aláírás jó?", 8, "B", PAPIR)])
    s.nyil(36.8, 20.5, 57, 26, SFENY, 0.7)
    s.nyil(36.8, 38.5, 57, 32, JEL, 0.7)
    kozep(s, 100, 6, 26, 16, HTENGER, [("az állapot", 8.6, "B", STENGER)], st=TENGER, lw=0.6)
    kozep(s, 100, 36, 26, 16, HOMOK, [("új, üres", 8.6, "B", SZURKE), ("munkamenet", 8, "R", SZURKE)], st=KO, lw=0.6)
    s.nyil(84.8, 25, 99, 15, STENGER, 0.7)
    s.nyil(84.8, 33, 99, 43, SZURKE, 0.7)
    s.txt(90, 17, "igen", 8.2, "I", "c", STENGER)
    s.txt(90, 43.6, "nem", 8.2, "I", "c", SZURKE)
    return s


def kulcscsere():
    s = S(126, 50)

    def kulcs(x, y, c, nev, w=15):
        s.circ(x + 2.4, y, 2.4, None, c, 0.9)
        s.line(x + 4.8, y, x + w, y, c, 0.9)
        for d in (2.4, 4.6):
            s.line(x + w - d + 1.6, y, x + w - d + 1.6, y + 2, c, 0.9)
        s.txt(x + w + 2, y + 1.1, nev, 8, "B", szin=c)

    L = [("1. nap", (("régi", SJEL), ("új", STENGER))), ("2. nap", (("új", STENGER), ("régi", SJEL))), ("9. nap", (("új", STENGER),))]
    for i, (n, K) in enumerate(L):
        x = i * 44
        s.rect(x, 7, 38, 34, HOMOK, r=1.4)
        gomb(s, x + 4, 7, i + 1, SIDEG, 2.4, 8.4)
        s.txt(x + 8.4, 4.4, n, 8.6, "B")
        s.txt(x + 4, 15.4, "ezzel ír alá", 7.6, "I", szin=SZURKE)
        kulcs(x + 5, 20, K[0][1], K[0][0])
        if len(K) > 1:
            s.txt(x + 4, 30.4, "ezt is elfogadja", 7.6, "I", szin=SZURKE)
            kulcs(x + 5, 35, K[1][1], K[1][0])
        if i:
            s.nyil(x - 5.4, 24, x - 0.6, 24, SIDEG, 0.8)
    s.txt(63, 47.4, "a 2. és a 3. között hét nap: addig él a régi kulccsal aláírt süti", 8.2, "I", "c", SZURKE)
    return s


# ---------- 42. fejezet ----------
def kozlemenyek():
    s = S(126, 86)
    s.rect(42, 0, 84, 86, HIDEG, r=1.6)
    s.txt(122, 6, "a Reflex", 9, "B", "r", SIDEG)
    ember(s, 8, 36, 1.7, SJEL)
    s.txt(8.6, 52, "idegen adat", 8, "B", "c", SJEL)
    L = [
        ("fiókmező neve", "háttérmező az állapotban", "0.7.11"),
        ("cím a kérdőjel után", "átirányítás bárhová", "0.8.15"),
        ("feltöltött fájl", "weblap a te címedről", "0.9.0"),
        ("idegen webhely kérése", "a látogató sütijeivel", "0.11.0"),
        ("nyitott cím", "adatkezelő felület", "0.11.0"),
        ("X-Forwarded-For", "hamis IP-cím", "0.10.1"),
    ]
    for i, (a, b, v) in enumerate(L):
        y = 10 + i * 12.8
        s.path(f"M13 40C26 40 24 {y + 4.5:.1f} 36 {y + 4.5:.1f}H41", None, JEL, 0.45)
        s.rect(40, y, 4, 9, PAPIR, JEL, 0.6, 0.5, "1.2 0.9")
        gomb(s, 48.6, y + 4.5, i + 1, SJEL, 2.4, 8.4)
        s.txt(53, y + 3.8, a, 8.6, "B")
        s.txt(53, y + 8, b, 8, szin=SZURKE)
        s.txt(122, y + 5.8, f"javítva: {v}", 7.8, "K", "r", STENGER)
    s.txt(8, 70, "szaggatva:", 7.8, "I", "c", SZURKE)
    s.txt(0, 73.8, "a hiányzó kapu", 7.8, "I", szin=SZURKE)
    return s


# ---------- 43. fejezet ----------
def piramis():
    s = S(126, 62)
    P = [
        ("böngésző", "kézzel végigjárva", FENY, TINTA, "tizedpercek", "belép, átvesz, látja"),
        ("események", "7 próba", IDEG, PAPIR, "tizedmásodpercek", "jogosultság, állapot"),
        ("függvények", "13 próba", TENGER, TINTA, "ezredmásodpercek", "szabályok, adatbázis, képek"),
    ]
    for i, (n, db, c, f, _, mit) in enumerate(P):
        y1, y2 = 2 + i * 19.6, 2 + i * 19.6 + 18.4
        a, b = (y1 - 2) / 58 * 33 + (5 if i == 0 else 0), (y2 - 2) / 58 * 33
        s.poly([(36 - max(a, 5), y1), (36 + max(a, 5), y1), (36 + max(b, 5), y2), (36 - max(b, 5), y2)], c)
        s.txt(36, y1 + 12.4, n if i else "", 9.4, "B", "c", f)
        s.txt(74, y1 + 6, n if not i else db, 9.4, "B", szin=TINTA)
        s.txt(74, y1 + 10.6, mit, 8.2, szin=SZURKE)
        s.txt(74, y1 + 15, db if not i else "", 8.2, "I", szin=SZURKE)
    s.nyil(4, 58, 4, 6, SZURKE, 0.6)
    s.txt(2.8, 32, "lassabb, többet lát", 8, "I", "c", SZURKE, -90)
    return s


# ---------- 44. fejezet ----------
def portas():
    s = S(126, 58)
    for i in range(3):
        ember(s, 8, 9 + i * 16, 1.2, SFENY)
        s.nyil(14, 13 + i * 16, 32, 20 + i * 8, JEL, 0.6)
    s.txt(8, 55, "látogatók", 8, "B", "c", SFENY)
    s.rect(33, 4, 40, 48, HFENY, FENY, 0.7, 1.2)
    s.txt(53, 11, "nginx", 10, "B", "c", SFENY)
    for i, (t, m) in enumerate((("443", "titkosítás"), ("9m", "méretkorlát"), ("limit_req", "lassító"), ("immutable", "gyorstár"))):
        y = 15 + i * 9
        s.rect(36, y, 34, 7.4, PAPIR, KO, 0.35, 0.6)
        s.txt(38, y + 4.9, t, 7.6, "KB", szin=SFENY)
        s.txt(68, y + 4.9, m, 7.6, al="r")
    s.rect(82, 0, 44, 56, HIDEG, r=1.4)
    s.txt(104, 6, "csak a gépen belülről", 7.8, "I", "c", SZURKE)
    kozep(s, 88, 10, 32, 18, IDEG, [("Reflex", 9.6, "B", PAPIR), ("127.0.0.1:3000", 7.2, "K", PAPIR)])
    henger(s, 88, 36, 14, 16, PAPIR, TENGER, 0.5)
    s.txt(95, 46.4, "adat", 7.6, "B", "c", STENGER)
    kozep(s, 106, 38, 16, 12, PAPIR, [("képek", 7.8, "B", STENGER)], st=TENGER)
    s.nyil(95, 28.8, 95, 35.6, STENGER, 0.5)
    s.nyil(113, 28.8, 113, 37, STENGER, 0.5)
    ideg(s, 73.8, 19, 87, 19, JEL, 1)
    return s


# ---------- 45. fejezet ----------
def terheles():
    """Három kis ábra közös tengellyel: a négy tároló, fülszámonként."""
    s = S(126, 62)
    D = adat("terheles")
    T = [("memória", IDEG, "memória"), ("lemez", TENGER, "lemez"), ("Redis, 1 folyamat", FENY, "Redis, 1"), ("Redis, több folyamat", JEL, "Redis, több")]
    for k, f in enumerate((1, 50, 300)):
        x = 21 + k * 36
        s.txt(x, 5, f"{f} fül", 9, "B")
        s.line(x, 8, x, 58, SZURKE, 0.35)
        for i, (t, c, _) in enumerate(T):
            v = next(d["esemeny_mp"] for d in D if d["tar"] == t and d["fulek"] == f)
            y, w = 10 + i * 12, v / 9363 * 21.6
            s.path(f"M{x} {y}H{x + w - 0.8:.2f}q.8 0 .8 .8V{y + 6.2}q0 .8 -.8 .8H{x}Z", c)
            s.txt(x + w + 1.4, y + 4.8, str(v), 8, "B")
    for i, (_, _, t) in enumerate(T):
        a, _, b = t.partition(", ")
        s.txt(19, 10 + i * 12 + (4.8 if not b else 3.2), a, 8.2, "B", "r")
        if b:
            s.txt(19, 10 + i * 12 + 7, b + " folyamat", 7.4, al="r", szin=SZURKE)
    return s


def tobbfolyamat():
    s = S(126, 64)
    s.rect(0, 0, 50, 64, HOMOK, r=1.4)
    s.rect(54, 0, 72, 64, HOMOK, r=1.4)
    s.txt(4, 7, "Egy folyamat", 9.4, "B", szin=SIDEG)
    s.txt(58, 7, "Három folyamat", 9.4, "B", szin=SIDEG)
    for i in range(3):
        ablak(s, 6 + i * 13.4, 12, 11, 9, "", FENY)
        s.nyil(11.5 + i * 13.4, 21.6, 25 + (i - 1) * 7, 31, JEL, 0.5)
    kozep(s, 10, 32, 30, 22, IDEG, [("Python", 8.8, "B", PAPIR), ("az állapot", 7.8, "R", PAPIR), ("idebent", 7.8, "R", PAPIR)])
    for i in range(3):
        x = 58 + i * 22.6
        ablak(s, x + 3, 12, 13, 9, "", FENY)
        kozep(s, x, 31, 19, 9, IDEG, [(f"Python {i + 1}", 8, "B", PAPIR)])
        s.nyil(x + 9.5, 40.6, 90 + (i - 1) * 8, 47.4, STENGER, 0.5)
    for a, b in ((0, 1), (1, 0), (1, 2), (2, 2)):
        s.nyil(67.5 + a * 22.6, 21.6, 67.5 + b * 22.6, 30.2, JEL, 0.5)
    kozep(s, 72, 48, 36, 11, HTENGER, [("Redis: a közös állapot", 7.8, "B", STENGER)], st=TENGER, lw=0.6)
    s.txt(4, 61, "gyors, de egy mag", 7.8, "I", szin=SZURKE)
    return s


# ---------- 46. fejezet ----------
def lassu():
    s = S(126, 46)
    R = [
        ("hálózat", 20, FENY, TINTA, "rövidítsd, vagy tedd", "a böngészőbe"),
        ("várakozás a zárra", 34, JEL, PAPIR, "háttérkezelő,", "rövid zár"),
        ("a kezelő", 38, IDEG, PAPIR, "kevesebb és jobb", "lekérdezés"),
        ("rajzolás", 20, TENGER, TINTA, "kulcs, lapozás,", "kisebb mezők"),
    ]
    x = 5
    s.txt(0, 4, "kattintás", 8, "B", szin=SJEL)
    s.txt(126, 4, "látszik", 8, "B", "r", STENGER)
    szikra(s, 2, 13, JEL, 1)
    for n, w, c, f, a, b in R:
        s.rect(x, 7, w - 0.6, 12, c, r=0.6)
        s.txt(x + w / 2, 14.2, n, 8.4, "B", "c", f)
        s.line(x + w / 2, 19.6, x + w / 2, 25, SZURKE, 0.4)
        s.txt(x + w / 2, 29, a, 7.8, al="c")
        s.txt(x + w / 2, 32.8, b, 7.8, al="c")
        x += w + 0.4
    pipa(s, 122.6, 13, m=1.4, lw=0.8)
    s.txt(63, 42, "A sávok aránya kitalált. A tiédet a mérés adja meg.", 8.2, "I", "c", SZURKE)
    return s


# ---------- 47. fejezet ----------
def meresek():
    """Négy kis oszlopábra, mindegyik a maga tengelyével; csak a Reflex színes."""
    s = S(126, 76)
    D = adat("keretek")
    for k, (kulcs, cim, me) in enumerate(
        (("indulas_mp", "indulás, másodperc", 1), ("bajt", "letöltés, kilobájt", 1000), ("kattintas_ms_0", "kattintás, ezredmásodperc", 1), ("memoria_mb", "memória, megabájt", 1))
    ):
        x, y0 = (k % 2) * 65, (k // 2) * 40
        s.txt(x, y0 + 4, cim, 8.8, "B")
        leg = max(d[kulcs] for d in D)
        s.line(x + 17, y0 + 6.6, x + 17, y0 + 34.6, SZURKE, 0.35)
        for i, d in enumerate(D):
            y, w, r = y0 + 7.6 + i * 6.8, d[kulcs] / leg * 32, d["nev"] == "Reflex"
            s.path(f"M{x + 17} {y:.2f}H{x + 17 + max(w - 0.8, 0.2):.2f}q.8 0 .8 .8V{y + 3.8:.2f}q0 .8 -.8 .8H{x + 17}Z", JEL if r else KO)
            s.txt(x + 15.6, y + 3.9, d["nev"], 7.8, "B" if r else "R", "r")
            v = d[kulcs] / me
            s.txt(x + 18.4 + w, y + 3.9, tized(round(v, 2) if me == 1 else round(v)), 7.8, "B" if r else "R")
    return s


# ---------- 48. fejezet ----------
def idovonal():
    s = S(126, 76)
    s.o.append('<g transform="translate(0 8)">')

    def X(ev, ho, nap=1):
        return 3 + (ev + (ho - 1) / 12 + nap / 365 - 2022.75) * 27.8

    veg = X(2026, 12, 29)
    s.rect(X(2022, 12, 9), 30, X(2023, 6, 28) - X(2022, 12, 9) - 0.4, 8, KO, r=0.6)
    s.rect(X(2023, 6, 28), 30, veg - X(2023, 6, 28), 8, IDEG, r=0.6)
    s.txt((X(2022, 12, 9) + X(2023, 6, 28)) / 2, 35.3, "Pynecone", 7.6, "B", "c")
    s.txt((X(2023, 6, 28) + veg) / 2, 35.4, "Reflex", 9, "B", "c", PAPIR)
    F = [
        ("0.4", 2024, 2, 16, "Radix", 0),
        ("0.6", 2024, 9, 24, "új változórendszer", 1),
        ("0.7", 2025, 2, 11, "", 0),
        ("0.8", 2025, 7, 1, "", 0),
        ("0.9", 2026, 4, 20, "eseménysor", 1),
        ("0.10", 2026, 10, 8, "", 0),
        ("0.12", 2026, 12, 10, "munkamenet", 2),
    ]
    for v, e, h, n, t, nagy in F:
        x = X(e, h, n)
        y = {0: 22, 1: 14, 2: 5}[nagy]
        s.line(x, y + 1, x, 30, SIDEG, 0.45)
        s.circ(x, y + 1, 1.2 if t else 0.8, JEL if t else SIDEG)
        s.txt(x, y - 1.6, v, 8.6, "KB", "c", SIDEG)
        if t:
            s.txt(min(x, 126 - s.szel(t, 7.8, "B") / 2), y - 5.4, t, 7.8, "B", "c", SJEL)
    for e, h, n, t, a in ((2022, 12, 9, "bemutatkozás", 1), (2023, 8, 2, "5 millió dollár", 0), (2026, 11, 5, "14 millió dollár", 0)):
        x, y = X(e, h, n), 46 + a * 6.4
        s.line(x, 38, x, y - 3, SFENY, 0.45)
        s.circ(x, 38, 0.9, FENY)
        s.txt(max(x, 0.4) if x < 100 else min(x + 3, 126), y, t, 8, "B", "l" if x < 100 else "r", SFENY)
    s.line(X(2022, 10), 61, X(2027, 1), 61, SZURKE, 0.35)
    for e in range(2023, 2028):
        s.line(X(e, 1), 60.2, X(e, 1), 61.8, SZURKE, 0.35)
        s.txt(X(e, 1), 66, str(e), 8, al="c", szin=SZURKE)
    s.vege()
    s.d = [(a, b + 8, c, d + 8, *r) for a, b, c, d, *r in s.d]
    return s


# ---------- 49. fejezet ----------
def frissites():
    s = S(126, 58)
    V = [("0.9", 4, 48), ("0.10", 40, 36), ("0.11", 76, 24), ("0.12", 108, 12)]
    for (_, x, y), (_, u, v) in zip(V, V[1:], strict=False):
        s.path(f"M{x} {y}H{u}V{v}", None, TENGER, 0.9)
    for i, (n, x, y) in enumerate(V):
        s.circ(x, y, 2.2, TENGER if i else SIDEG)
        s.txt(x + (3.4 if i < 3 else 0), y - 3.4, n, 9.4, "KB", "l" if i < 3 else "c", STENGER if i else SIDEG)
    for (x, y), t in (((25, 45.6), "próba"), ((62, 33.6), "próba"), ((97, 21.6), "próba")):
        pipa(s, x - 3, y - 0.8, m=0.9)
        s.txt(x, y, t, 8, "I", szin=STENGER)
    s.path("M4 50.4C50 62 104 54 108 15", None, JEL, 0.8, "1.8 1.3")
    s.nyil(107.4, 19.6, 108, 14.6, JEL, 0.8, 2.4)
    s.txt(112, 40, "minden törés", 8.2, "B", "c", SJEL)
    s.txt(112, 44, "egyszerre", 8.2, "B", "c", SJEL)
    iksz(s, 98, 46, m=1.6, lw=0.9)
    return s


# ---------- 50. fejezet ----------
def merleg():
    s = S(126, 70)
    s.txt(0, 5, "Nem, ha…", 10.4, "B", szin=SJEL)
    s.txt(126, 5, "Igen, ha…", 10.4, "B", "r", STENGER)
    L = [
        ("Hol van a látogató?", "messze, és minden mozdulat számít", "ismert hálózaton, tíz-kétszáz ember"),
        ("Mi a lap dolga?", "tartalmat mutat sokaknak", "adatot kezeltet kevesekkel"),
        ("Mindig van kapcsolat?", "nem lesz, vagy nem biztos", "van, sőt élő frissítés kell"),
        ("Miben erős a csapat?", "Reactban", "Pythonban"),
    ]
    for i, (k, n, j) in enumerate(L):
        y = 9 + i * 15.4
        s.rect(0, y, 126, 13, HOMOK, r=1.2)
        s.rect(41, y, 44, 13, IDEG, r=1.2)
        s.txt(63, y + 7.8, k, 8.4, "B", "c", PAPIR)
        for t, x, al, c, f in ((n, 37, "r", SJEL, iksz), (j, 89, "l", STENGER, pipa)):
            sorok_ = []
            for w in t.split(" "):
                if sorok_ and s.szel(sorok_[-1] + " " + w, 8) < 31:
                    sorok_[-1] += " " + w
                else:
                    sorok_.append(w)
            for q, r in enumerate(sorok_):
                s.txt(x, y + 7.6 + (q - (len(sorok_) - 1) / 2) * 3.7, r, 8, al=al)
            f(s, 3.6 if al == "r" else 122.4, y + 6.5, c, 1.2, 0.8)
    return s


RAJZOK = [
    esemeny, lancolat, hatter, reakcio, fekek, utvonal, kozos, hirdeto, hibak, idozona, nplusz, verseny, vandorlas, fiokok, feltoltes, api, ajtok, belepes, munkamenet, kulcscsere, kozlemenyek, piramis, portas, terheles, tobbfolyamat, lassu, meresek,
    idovonal, frissites, merleg,
]  # fmt: skip
