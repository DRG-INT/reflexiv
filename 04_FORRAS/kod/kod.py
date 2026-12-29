"""Programrészletek a könyvbe: a 06_PELDAK fájljaiból, a megjelölt résznél, színező osztályokkal.

Rész jelölése a forrásban: `# #resz név` … `# #vege`, más nyelvben a saját megjegyzésjelével."""

import os
import re
import sys
import textwrap

ITT = os.path.dirname(os.path.abspath(__file__))
sys.path.append(os.path.join(ITT, "csomag"))  # Pygments

from pygments import lex  # noqa: E402
from pygments.lexers import get_lexer_by_name  # noqa: E402
from pygments.token import Token  # noqa: E402

PELDA = os.path.abspath(os.path.join(ITT, "../../06_PELDAK"))
NYELV = {".py": "python", ".js": "js", ".sql": "sql", ".css": "css", ".json": "json", ".conf": "nginx", ".sh": "bash", ".toml": "toml", ".service": "systemd", ".minta": "bash"}
SOTET = {"sh", "futas"}  # ami a terminálban áll
PYK = {"python", "pythonuj", "pythonm"}  # a reflexproba.py futtatja; a pythonm blokkot nem
# az első illeszkedő szabály dönt
OSZTALY = [
    (Token.Comment.Preproc, "a"),
    (Token.Comment.PreprocFile, "s"),
    (Token.Comment, "c"),
    (Token.Literal.String.Doc, "c"),
    (Token.Literal.String.Escape, "n"),
    (Token.Literal.String, "s"),
    (Token.Literal.Number, "n"),
    (Token.Keyword.Constant, "n"),
    (Token.Keyword.Type, "t"),
    (Token.Keyword, "k"),
    (Token.Name.Variable, "l"),
    (Token.Name.Class, "t"),
    (Token.Name.Builtin, "t"),
    (Token.Name.Function, "f"),
    (Token.Name.Tag, "k"),
    (Token.Name.Attribute, "k"),
    (Token.Name.Decorator, "a"),
    (Token.Operator.Word, "k"),
]


def forras(ut, resz=None):
    with open(os.path.join(PELDA, ut), encoding="utf-8") as f:
        s = f.read()
    if resz:
        m = re.search(rf"^[ \t]*(?://|--|#|;)? ?#resz {re.escape(resz)}[ \t]*\n(.*?)^[ \t]*(?://|--|#|;)? ?#vege", s, re.S | re.M)
        if not m:
            raise KeyError(f"{ut}: nincs ilyen rész: {resz}")
        s = m[1]
    s = re.sub(r"(?m)^[ \t]*(?://|--|#|;)? ?#(resz|vege).*\n", "", s)
    return textwrap.dedent(s).strip("\n")


def osztaly(t):
    return next((o for k, o in OSZTALY if t in k), "")


def valasz(s):
    """Python-keret: a forrás színezve, a gép válasza (▸) külön osztállyal: v kimenet, e kivétel, w figyelmeztetés."""
    L = s.split("\n")
    forras = szinez("\n".join("" if x.startswith("▸") else x for x in L), "python")
    ki = []
    for x, q in zip(L, forras, strict=True):
        if not x.startswith("▸"):
            ki.append(q)
            continue
        o = "e" if re.match(r"▸ (\[\w+\] )?\w*(Exception|Error|Exit): ", x) else "w" if re.match(r"▸ \w*Warning: ", x) else "v"
        ki.append([(o, x)])
    return ki


def sorok(s, nyelv):
    """[[(osztály, szöveg), …], …]: soronként, egymás melletti azonos osztályok összevonva."""
    if nyelv in PYK:
        return valasz(s)
    if nyelv in ("txt", "futas"):
        return [[("k", x)] if x.startswith("$ ") else [("", x)] if x else [] for x in s.split("\n")]
    if nyelv == "sh":
        return [[("k", "$ "), ("", x)] for x in s.split("\n")]
    return szinez(s, nyelv)


def szinez(s, nyelv):
    ki = [[]]
    for t, x in lex(s, get_lexer_by_name({"jsx": "js", "pythonuj": "python", "pythonm": "python"}.get(nyelv, nyelv), stripnl=False, ensurenl=False)):
        o = osztaly(t)
        for i, d in enumerate(x.split("\n")):
            if i:
                ki.append([])
            if not d:
                continue
            u = ki[-1]
            if u and (u[-1][0] == o or not d.strip()):
                u[-1] = (u[-1][0], u[-1][1] + d)
            elif u and not u[-1][1].strip():
                u[-1] = (o, u[-1][1] + d)
            else:
                u.append((o, d))
    return ki


def fajl(hiv):
    """`út#rész` → (megjelenő út, nyelv, sorok)."""
    ut, _, resz = hiv.partition("#")
    ny = NYELV[os.path.splitext(ut)[1] or os.path.basename(ut)]
    return ut, ny, sorok(forras(ut, resz or None), ny)


if __name__ == "__main__":
    for h in sys.argv[1:]:
        u, n, L = fajl(h)
        print("==", u, n, len(L), "sor")
        for q in L:
            print("".join(f"{o or '·'}⟨{x}⟩" for o, x in q))
