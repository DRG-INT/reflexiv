"""Közös rajzelemek: dobozok, ablak, kiszolgáló, idegrost, számozott gombok, lakat. Minden méret milliméter, a betű pontban."""

import math

from svg import FENY, HFENY, HIDEG, HOMOK, IDEG, JEL, KO, PAPIR, SFENY, SJEL, STENGER, SZURKE, TINTA


def doboz(s, x, y, w, h, fill, cim, test="", csz=9.6, tsz=8, szin=TINTA, cszin=None, st=None, pad=2.6, r=0.8, lw=0.35, f="B"):
    """Címkés doboz tördelt szöveggel; visszaadja az utolsó sor alját."""
    s.rect(x, y, w, h, fill, st, lw, r)
    yy = y + pad + csz * 0.27
    if cim:
        yy = s.tor(x + pad, yy, cim, w - 2 * pad, csz, f, szin=cszin or szin) + 0.5
    if test:
        yy = s.tor(x + pad, yy, test, w - 2 * pad, tsz, "R", szin=szin)
    if yy - tsz * 0.35 > y + h + 0.3:
        print("TÚLLÓG a doboz szövege:", cim, round(yy - y - h, 1))
    return yy


def kozep(s, x, y, w, h, fill, L, sz=8.4, f="B", szin=TINTA, st=None, r=0.8, lw=0.35, sk=1.22):
    """Doboz, benne középre zárt sorok; egy sor lehet (szöveg, méret, betű, szín) is."""
    s.rect(x, y, w, h, fill, st, lw, r)
    L = [q if isinstance(q, tuple) else (q, sz, f, szin) for q in L]
    m = [q[1] * 25.4 / 72 * sk for q in L]
    yy = y + (h - sum(m)) / 2
    for q, a in zip(L, m, strict=True):
        s.txt(x + w / 2, yy + a * 0.76, q[0], q[1], q[2], "c", q[3])
        if s.szel(q[0], q[1], q[2]) > w - 1.6:
            print("SZÉLES a dobozhoz:", q[0], round(s.szel(q[0], q[1], q[2]) - w, 1))
        yy += a


def sorok(s, x, y, L, sz=8, f="R", al="l", szin=TINTA, sk=1.24, halo=None):
    for i, q in enumerate(L):
        s.txt(x, y + i * sz * 25.4 / 72 * sk, q, sz, f, al, szin, halo=halo)
    return y + len(L) * sz * 25.4 / 72 * sk


def gomb(s, x, y, n, szin=TINTA, r=2.5, sz=8.6):
    s.circ(x, y, r, szin)
    s.txt(x, y + sz * 0.122, str(n), sz, "B", "c", PAPIR)


def pipa(s, x, y, szin=STENGER, m=1.0, lw=0.6):
    s.poly([(x - 1.3 * m, y), (x - 0.35 * m, y + 1.0 * m), (x + 1.4 * m, y - 1.2 * m)], None, szin, lw, False)


def iksz(s, x, y, szin=SJEL, m=1.0, lw=0.6):
    s.line(x - m, y - m, x + m, y + m, szin, lw)
    s.line(x - m, y + m, x + m, y - m, szin, lw)


def ablak(s, x, y, w, h, cim="", c=FENY, fill=PAPIR, lw=0.45, sz=7.6, fej=None):
    """Böngészőablak: fejléc három ponttal és a címmel; visszaadja a tartalom tetejét."""
    s.rect(x, y, w, h, fill, c, lw, 1.1)
    s.path(f"M{x:.2f} {y + 5:.2f}V{y + 1.1:.2f}a1.1 1.1 0 0 1 1.1 -1.1H{x + w - 1.1:.2f}a1.1 1.1 0 0 1 1.1 1.1V{y + 5:.2f}Z", fej or c, c, lw)
    for i in range(3):
        s.circ(x + 2.2 + i * 1.9, y + 2.5, 0.55, fill)
    if cim:
        s.txt(x + 8.4, y + 3.5, cim, sz, "K", szin=TINTA if (fej or c) in (FENY, HFENY, KO, HOMOK) else PAPIR)
    return y + 5


def torony(s, x, y, w, h, c=IDEG, fill=HIDEG, polc=3, lw=0.45):
    """Kiszolgáló: álló szekrény polcokkal és egy-egy jelzőfénnyel."""
    s.rect(x, y, w, h, fill, c, lw, 0.9)
    m = h / polc
    for i in range(polc):
        yy = y + i * m
        if i:
            s.line(x, yy, x + w, yy, c, lw)
        s.line(x + w * 0.16, yy + m / 2, x + w * 0.6, yy + m / 2, c, lw)
        s.circ(x + w * 0.8, yy + m / 2, min(0.7, m * 0.18), c)


def ideg(s, x1, y1, x2, y2, c, db=0, lw=0.5, hd=2.4, r=0.95):
    """Idegrost velőshüvellyel: vonal, rajta hosszúkás szemek, a végén nyíl. Ezt a jelet használja a könyv a nyitott vonalra."""
    s.nyil(x1, y1, x2, y2, c, lw, hd)
    h = math.hypot(x2 - x1, y2 - y1)
    db = db or max(1, int((h - 5) / 7))
    f = math.degrees(math.atan2(y2 - y1, x2 - x1))
    lep = (h - hd - 1.4) / db
    for i in range(db):
        t = (0.9 + (i + 0.5) * lep) / h
        s.o.append(f'<g transform="translate({x1 + (x2 - x1) * t:.2f} {y1 + (y2 - y1) * t:.2f})rotate({f:.2f})">')
        s.rect(-lep * 0.4, -r, lep * 0.8, 2 * r, PAPIR, c, lw * 0.8, r)
        s.o.append("</g>")


def szikra(s, x, y, c=JEL, r=1.5):
    """Egy jel: pont, körülötte rövid sugarak."""
    s.circ(x, y, r, c)
    for i in range(8):
        a = i * math.pi / 4
        s.line(x + 1.5 * r * math.cos(a), y + 1.5 * r * math.sin(a), x + 2.1 * r * math.cos(a), y + 2.1 * r * math.sin(a), c, 0.35)


def ora(s, x, y, r, perc, c=TINTA, fill=PAPIR, lw=0.4):
    """Óralap; perc az éjfél óta eltelt idő."""
    s.circ(x, y, r, fill, c, lw)
    for a, h, v in ((perc / 720, 0.52, 1.5), (perc % 60 / 60, 0.78, 1.0)):
        s.line(x, y, x + h * r * math.sin(a * 2 * math.pi), y - h * r * math.cos(a * 2 * math.pi), c, lw * v)


def lap(s, x, y, w, h, fill=PAPIR, st=SZURKE, sorszam=4, lw=0.35):
    """Papírlap behajtott sarokkal, benne sorok."""
    q = min(w, h) * 0.24
    s.poly([(x, y), (x + w - q, y), (x + w, y + q), (x + w, y + h), (x, y + h)], fill, st, lw)
    s.poly([(x + w - q, y), (x + w - q, y + q), (x + w, y + q)], None, st, lw)
    for i in range(sorszam):
        yy = y + q + 1.2 + i * (h - q - 3) / max(sorszam - 1, 1)
        s.line(x + w * 0.16, yy, x + w * (0.84 if i % 2 == 0 else 0.62), yy, st, lw)


def henger(s, x, y, w, h, fill, st, lw=0.4):
    """Adatbázis jele: álló henger, (x, y) a bal felső sarok."""
    e = w * 0.16
    s.path(f"M{x:.2f} {y + e:.2f}V{y + h - e:.2f}A{w / 2:.2f} {e:.2f} 0 0 0 {x + w:.2f} {y + h - e:.2f}V{y + e:.2f}", fill, st, lw)
    s.circ(x + w / 2, y + e, w / 2, fill, st, lw, ry=e)


def ember(s, x, y, m=1.0, fill=SZURKE):
    """Alak: (x, y) a fej közepe."""
    s.circ(x, y, 1.7 * m, fill)
    s.path(f"M{x - 3.1 * m:.2f} {y + 6.6 * m:.2f}C{x - 3.1 * m:.2f} {y + 1.4 * m:.2f} {x + 3.1 * m:.2f} {y + 1.4 * m:.2f} {x + 3.1 * m:.2f} {y + 6.6 * m:.2f}Z", fill)


def kulcslyuk(s, x, y, m=1.0, szin=TINTA):
    """Kulcslyuk; (x, y) a kör közepe."""
    s.path(f"M{x - 0.75 * m:.2f} {y + 0.9 * m:.2f}L{x - 1.35 * m:.2f} {y + 4 * m:.2f}H{x + 1.35 * m:.2f}L{x + 0.75 * m:.2f} {y + 0.9 * m:.2f}Z", szin)
    s.circ(x, y, 1.45 * m, szin)


def lakat(s, x, y, m=1.0, fill=HFENY, st=SFENY, nyitva=False, lw=0.45):
    """Lakat; (x, y) a test közepe."""
    e = 2.6 * m if nyitva else 0
    s.path(
        f"M{x - 2.6 * m:.2f} {y - 2.6 * m:.2f}V{y - 5 * m - e:.2f}A{2.6 * m:.2f} {2.6 * m:.2f} 0 0 1 {x + 2.6 * m:.2f} {y - 5 * m - e:.2f}V{y - (2.6 * m if not nyitva else 4.4 * m):.2f}",
        None,
        st,
        lw * 1.9,
    )
    s.rect(x - 4 * m, y - 2.8 * m, 8 * m, 6.4 * m, fill, st, lw, 0.9 * m)
    kulcslyuk(s, x, y - 0.4 * m, 0.62 * m, st)


def jelmagy(s, x, y, L, sz=8, koz=4.5, negyzet=False):
    """Vízszintes jelmagyarázat: (szín, felirat) párok."""
    for c, t in L:
        if negyzet:
            s.rect(x, y - 2.1, 3.2, 2.4, c, r=0.3)
            x += 4.4
        else:
            s.circ(x + 1.2, y - 0.95, 1.2, c)
            x += 3.6
        x += s.txt(x, y, t, sz) + koz
    return x
