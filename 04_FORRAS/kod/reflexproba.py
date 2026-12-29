"""A könyv Python-kereteinek futtatása és összevetése a nyomtatott válaszokkal.

reflexproba.py ell [fejezet…]    lefuttatja a kereteket, és összeveti a könyvvel
reflexproba.py tolt fejezet…     beírja a válaszokat a kéziratba

Egy fejezet keretei egymásra épülnek: a változók, az osztályok és az importok megmaradnak.
    ~~~python|Aláírás         a fejezet programjának folytatása
    ~~~pythonuj|Aláírás       tiszta lap: új folyamat, új mappa
    ~~~python@út/fájl.py|     fájl, amelyet a következő keretek használnak (más kiterjesztéssel is)
    ~~~futas|Aláírás          parancsok az Ügyelet friss másolatában; a „$ ” sorokat a program begépeli
    ~~~pythonm| ~~~txt| …     ezeket a program nem futtatja
A válasz az üres sorral lezárt bekezdés alatt áll, soronként „▸ ” jellel. A kifejezés értékét a keret kiírja:
a Reflex-változónak és a komponensnek azt a JavaScriptjét, ami a böngészőbe kerül, rövidített állapotnévvel."""

import ast
import contextlib
import glob
import json
import os
import re
import shutil
import signal
import socket
import subprocess
import sys
import tempfile
import time

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
PY = os.environ.get("REFLEX_PYTHON", sys.executable)
PROJEKT = GY + "/06_PELDAK/ugyelet"
JEL = "▸ "
KERET = re.compile(r"(?ms)^~~~(python|pythonuj|futas|\w+@[^|\n]+)\|([^\n]*)\n(.*?)\n~~~$")
KORNY = {"REFLEX_TELEMETRY_ENABLED": "false", "REFLEX_CHECK_LATEST_VERSION": "false", "TZ": "Europe/Budapest", "PYTHONDONTWRITEBYTECODE": "1", "NO_COLOR": "1", "COLUMNS": "400"}

FUTTATO = r"""
import contextlib, io, json, re, sys, traceback, types, warnings
ki = open(sys.argv[2], "w", encoding="utf-8")
sys.path[:0] = [sys.argv[3], "."]
import reflex as rx
from probapad import Ful
from reflex_base.vars.base import Var
from reflex_base.components.component import BaseComponent

def rovidit(s):
    s = re.sub(r"\\u([0-9a-f]{4})", lambda m: chr(int(m[1], 16)), s)
    nagy = lambda n: "".join(r[:1].upper() + r[1:] for r in n.split("_"))
    s = re.sub(r"reflex___state____state(?:__|\.)(?:reflex___istate___shared____shared_state_base_internal(?:__|\.))?bolt___bolt____(\w+?)(?=\.|\"|$)", lambda m: nagy(m[1]), s)
    return re.sub(r"index_[0-9a-f]{32}", "index", s.replace("_rx_state_", ""))

def alak(x):
    return rovidit(str(x)) if isinstance(x, (Var, BaseComponent)) else repr(x)

m = types.ModuleType("bolt.bolt")
m.__file__ = "bolt/bolt.py"  # a Reflex a forrásból is olvas, amikor a függőségeket keresi
sys.modules["bolt.bolt"] = m
m.__dict__.update(rx=rx, Ful=Ful, rovidit=rovidit)
warnings.showwarning = lambda w, k, *a, **q: print(f"{k.__name__}: {w}")
for hely, kod, ertek in json.load(open(sys.argv[1], encoding="utf-8")):
    b = io.StringIO()
    with contextlib.redirect_stdout(b), contextlib.redirect_stderr(b):
        try:
            if ertek:
                x = eval(compile(kod, "bolt/bolt.py", "eval"), m.__dict__)
                if x is not None:
                    print(alak(x))
            else:
                exec(compile(kod, "bolt/bolt.py", "exec"), m.__dict__)
        except BaseException as h:
            print(f"{type(h).__name__}: {rovidit(str(h))}")
    ki.write(json.dumps([hely, b.getvalue()], ensure_ascii=False) + "\n")
    ki.flush()
ki.close()
import os; os._exit(0)
"""


def programok(txt):
    """[[(kezdet a szövegben, vég, fajta, aláírás, sorok válasz nélkül)]]: egy elem egy folyamat."""
    ki = []
    for m in KERET.finditer(txt):
        if m[1] == "futas":
            continue
        if m[1] == "pythonuj" or not ki:
            ki.append([])
        L = m[3].split("\n")
        ki[-1].append((m.start(3), m.end(3), m[1], m[2], [s for s in L if not s.startswith(JEL.rstrip())] if "@" not in m[1] else L))
    return ki


def darabok(sorok, tol):
    """`tol`: hány sor előzi meg a fejezet programjában. [(melyik sor alá kerül a válasz, kód, kifejezés-e)]: a válasz mindig a bekezdés végére."""
    kod = "\n".join(sorok)
    U = ast.parse(kod).body
    ki = []
    for i, u in enumerate(U):
        kezd = min([u.lineno, *(d.lineno for d in getattr(u, "decorator_list", []))])
        j = i
        while (
            j + 1 < len(U)
            and all(s.strip() for s in sorok[U[j].end_lineno : U[j + 1].lineno - 1])
            and min([U[j + 1].lineno, *(d.lineno for d in getattr(U[j + 1], "decorator_list", []))]) - U[j].end_lineno < 2
        ):
            j += 1
        ki.append((U[j].end_lineno - 1, "\n" * (tol + kezd - 1) + "\n".join(sorok[kezd - 1 : u.end_lineno]), isinstance(u, ast.Expr)))
    return ki


def futtat(keretek):
    """A program kimenete helyenként: {(keret, sor): szöveg}."""
    with tempfile.TemporaryDirectory() as t:
        t = os.path.realpath(t)
        os.makedirs(t + "/munka/bolt")
        L, prog = [], []
        for i, k in enumerate(keretek):
            if "@" in k[2]:
                ut = f"{t}/munka/" + k[2].split("@", 1)[1]
                kod = f"import pathlib; p = pathlib.Path({ut!r}); p.parent.mkdir(parents=True, exist_ok=True); p.write_text({chr(10).join(k[4]) + chr(10)!r}, encoding='utf-8')"
                L.append(([i, -1], kod, False))
            else:
                L += [([i, s], kod, e) for s, kod, e in darabok(k[4], len(prog))]
                prog += k[4]
        with open(t + "/munka/bolt/bolt.py", "w", encoding="utf-8") as f:
            f.write("\n".join(prog) + "\n")
        with open(t + "/lista.json", "w", encoding="utf-8") as f:
            json.dump(L, f)
        with open(t + "/fut.py", "w", encoding="utf-8") as f:
            f.write(FUTTATO)
        r = subprocess.run(
            [PY, t + "/fut.py", t + "/lista.json", t + "/ki.jsonl", GY + "/06_PELDAK/probapad"],
            cwd=t + "/munka",
            capture_output=True,
            text=True,
            check=False,
            stdin=subprocess.DEVNULL,
            env=os.environ | KORNY,
        )
        ki, n = {}, 0
        with open(t + "/ki.jsonl", encoding="utf-8") as f:
            for x in f:
                h, s = json.loads(x)
                n += 1
                s = s.replace(t + "/munka/", "").replace(t + "/munka", ".").rstrip("\n")
                if s.strip():
                    ki[tuple(h)] = ki[tuple(h)] + "\n" + s if tuple(h) in ki else s
        if n != len(L) or r.stderr.strip():
            print("  ? a program nem futott végig:", (r.stderr or r.stdout)[-1500:])
        return ki


def valasz(t):
    return [(JEL + x).rstrip() for x in t.split("\n")]


def uj(k, i, U):
    """A keret szövege a friss válaszokkal."""
    ki = []
    for j, s in enumerate(k[4]):
        ki.append(s)
        if (i, j) in U:
            ki += valasz(U[i, j])
    return "\n".join(ki)


def norm(s):
    return re.sub(r"[ \t]+", " ", s)


def egyezik(regi, friss):
    """A kihagyás jele (⋮) bármennyi szövegnek felel meg, egy sorban vagy több soron át."""
    if "⋮" not in regi:
        return norm(regi) == norm(friss)
    return re.fullmatch(r"(?s)" + ".*".join(re.escape(x) for x in re.split(r"(?:\n▸ )?⋮(?=\n|$)|⋮", norm(regi))), norm(friss)) is not None


# ---------- parancssor a példaprojektben ----------
def szabad():
    with socket.socket() as s:
        s.bind(("127.0.0.1", 0))
        return s.getsockname()[1]


@contextlib.contextmanager
def projekt(kiszolgalo):
    """Az Ügyelet friss másolata, feltöltött adatbázissal, ha kell, futó kiszolgálóval. (mappa, környezet, kapu)"""
    with tempfile.TemporaryDirectory() as t:
        t = os.path.realpath(t)
        d = t + "/ugyelet"
        shutil.copytree(PROJEKT, d, ignore=shutil.ignore_patterns(".web", ".states", "*.db*", "kepek", "__pycache__"), symlinks=True)
        shutil.copytree(GY + "/06_PELDAK/probapad", t + "/probapad", ignore=shutil.ignore_patterns("__pycache__"))
        kv = os.environ | KORNY | {"PATH": os.path.dirname(PY) + ":" + os.environ["PATH"], "COLUMNS": "100", "REFLEX_SECRET_KEY": "0" * 64}
        subprocess.run([PY, "-m", "ugyelet.adat.minta"], cwd=d, env=kv, check=True, capture_output=True)
        kapu, s = szabad(), None
        if kiszolgalo:
            s = subprocess.Popen(
                [os.path.dirname(PY) + "/reflex", "run", "--env", "prod", "--backend-only", "--backend-host", "127.0.0.1", "--backend-port", str(kapu)],
                cwd=d,
                env=kv,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                start_new_session=True,
            )
            for _ in range(600):
                with contextlib.suppress(OSError), socket.create_connection(("127.0.0.1", kapu), 0.2):
                    break
                time.sleep(0.1)
        try:
            yield d, kv, kapu
        finally:
            if s:
                os.killpg(s.pid, signal.SIGTERM)
                s.wait()


def futasok(txt):
    return [(m.start(3), m.end(3), m[2], [s for s in m[3].split("\n") if s.startswith("$ ")]) for m in KERET.finditer(txt) if m[1] == "futas"]


def gepel(K):
    """A parancsok és a válaszaik, keretenként egy szöveg."""
    ki = []
    with projekt(any("localhost:8000" in s for k in K for s in k[3])) as (d, kv, kapu):
        for k in K:
            r = []
            for s in k[3]:
                p = subprocess.run(
                    ["bash", "-c", s[2:].replace("localhost:8000", f"127.0.0.1:{kapu}")], cwd=d, env=kv, capture_output=True, text=True, errors="replace", check=False, stdin=subprocess.DEVNULL
                )
                o = (p.stdout + p.stderr).replace(f"127.0.0.1:{kapu}", "localhost:8000").replace(d + "/", "").replace("\r", "").rstrip("\n")
                r += [s, *([o] if o else [])]
            ki.append("\n".join(r))
    return ki


def main():
    mit, L = sys.argv[1], sys.argv[2:]
    rossz = n = 0
    for f in sorted(glob.glob(GY + "/04_FORRAS/szoveg/*.md")):
        nev = os.path.basename(f)[:2]
        if L and nev not in L:
            continue
        with open(f, encoding="utf-8") as h:
            txt = h.read()
        cs = []

        def vet(a, b, hol, szoveg):
            nonlocal rossz
            if egyezik(szoveg, b):
                return
            rossz += 1
            if mit == "ell":
                print(f"== {nev}: {hol[:70]}\n--- könyv\n{szoveg}\n--- gép\n{b}\n")
            cs.append((a[0], a[1], b))

        for K in programok(txt):
            U = futtat(K)
            for i, k in enumerate(K):
                if "@" not in k[2]:
                    n += 1
                    vet(k, uj(k, i, U), k[3], txt[k[0] : k[1]])
        if K := futasok(txt):
            for k, b in zip(K, gepel(K), strict=True):
                n += 1
                vet(k, b, k[2], txt[k[0] : k[1]])
        if mit == "tolt" and cs:
            for x, y, b in sorted(cs, reverse=True):
                txt = txt[:x] + b + txt[y:]
            with open(f, "w", encoding="utf-8") as h:
                h.write(txt)
            print(nev, len(cs), "keret frissítve")
    print(n, "keret,", rossz, "eltérés")
    sys.exit(bool(rossz) and mit == "ell")


if __name__ == "__main__":
    main()
