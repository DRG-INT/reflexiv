"""A kiválasztott szabad licencű fotók letöltése és a képjegyzék adatainak kiírása."""

import io
import json
import os
import re
import subprocess
import time
import urllib.parse

from PIL import Image

ITT = os.path.dirname(os.path.abspath(__file__))
WEB = os.path.join(ITT, "../../05_KUTATAS/web/commons")
KI = os.path.join(ITT, "../../03_KEPEK_RENDEREK/fotok")
# név: (téma a jelöltek között, a fájlcím egy része)
VAL = {
    "terdreflex": ("terdreflex", "Knee-jerk. Wellcome L0014111"),
    "kalapacs": ("kalapacs", "Reflexhammer nach Trömner"),
    "axon": ("wikisquid", "Giant Axon of Squid"),
    "kapcsolotabla": ("telefonos", "Chesapeake and Potomac Telephone Company. View of row"),
    "cajal": ("cajal2", "a purkinje neuron from the human cerebellum"),
    "galvani": ("wikigalvani", "Galvani-frogs-legs-electricity"),
    "myographion": ("helmholtz", "Myographion2015"),
    "sherrington": ("sherrington", "Charles Scott Sherrington3"),
    "vezerlo": ("vezerlo", "épület15, 51.jpg"),
}


def letolt(u, ut, kesz):
    """Egy fájl letöltése; ha a szerver várakozást kér (Retry-After), kivárja."""
    for _ in range(5):
        r = subprocess.run(["curl", "-sL", "-D", ut + ".fej", "--max-time", "90", "-A", "research-client/1.0", u], capture_output=True, check=False).stdout
        with open(ut + ".fej", encoding="latin-1") as f:
            fej = f.read()
        os.remove(ut + ".fej")
        try:
            kesz(r)
            return True
        except (OSError, ValueError):
            m = re.findall(r"(?im)^retry-after:\s*(\d+)", fej)
            v = int(m[-1]) + 15 if m else 120
            print("várakozás", v, os.path.basename(ut), flush=True)
            time.sleep(v)
    print("HIÁNYZIK", ut, flush=True)
    return False


def melyik(d, tema, resz):
    return next(x for x in d[tema] if resz.lower() in x["cim"].lower())


def main():
    os.makedirs(KI, exist_ok=True)
    with open(f"{WEB}/jeloltek.json", encoding="utf-8") as f:
        d = json.load(f)
    J = {}
    for k, (tema, resz) in VAL.items():
        x = melyik(d, tema, resz)
        J[k] = {"cim": re.sub(r"\.\w+$", "", x["cim"][5:]), "szerzo": x["szerzo"], "lic": x["lic"], "lap": x["lap"], "leiras": x["leiras"]}
    with open(f"{KI}/fotok.json", "w", encoding="utf-8") as f:
        json.dump(J, f, ensure_ascii=False, indent=1)
    alap = "https://commons.wikimedia.org/wiki/Special:FilePath/"
    for k, (tema, resz) in VAL.items():
        x, ut = melyik(d, tema, resz), f"{KI}/{k}.jpg"
        if os.path.exists(ut):
            continue

        def jpg(r, ut=ut):
            im = Image.open(io.BytesIO(r)).convert("RGB")
            im.thumbnail((1800, 1800))
            im.save(ut, quality=88)

        print(k, letolt(alap + urllib.parse.quote(x["cim"][5:]) + ("?width=1920" if x["w"] > 2000 else ""), ut, jpg), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
