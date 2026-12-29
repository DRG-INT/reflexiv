"""Szabad licencű fotók keresése a Wikimedia Commonson; csak ellenőrizhető licencű képet jegyez fel."""

import json
import os
import re
import subprocess
import time
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/commons")
# w: egy angol szócikk képei, különben egy Commons-kategória fájljai
KERD = {
    "kalapacs": "Reflex hammers",
    "terdreflex": "Patellar reflex",
    "reflexek": "Reflexes",
    "reflexiv": "Reflex arc",
    "cajal": "Drawings by Santiago Ramón y Cajal",
    "cajal2": "Santiago Ramón y Cajal",
    "cajal3": "Histology drawings by Santiago Ramón y Cajal",
    "descartes": "L'homme (René Descartes)",
    "wikireflex": "w:Reflex arc",
    "wikireflex2": "w:Reflex",
    "wikicajal": "w:Santiago Ramón y Cajal",
    "sherrington": "Charles Scott Sherrington",
    "helmholtz": "Hermann von Helmholtz",
    "wikihelm": "w:Hermann von Helmholtz",
    "galvani": "De viribus electricitatis in motu musculari commentarius",
    "wikigalvani": "w:Luigi Galvani",
    "kronoszkop": "Chronoscopes",
    "kronoszkop2": "Hipp chronoscope",
    "wikidonders": "w:Mental chronometry",
    "kapcsolotabla": "Telephone switchboards",
    "telefonos": "Telephone operators",
    "diszpecser": "Emergency dispatch centers",
    "vezerlo": "Control rooms",
    "ganglion": "Neurons",
    "golgi": "Golgi stain",
    "wikineuron": "w:Neuron",
    "wikisquid": "w:Squid giant axon",
}
LIC = re.compile(r"^(cc0|cc by( |-)(sa )?|cc by-sa|cc-by|public domain|pd)", re.I)


def get(u):
    """Lekérés; ha a kiszolgáló várakozást kér, kivárja."""
    for n in range(7):
        r = subprocess.run(["curl", "-sL", "-i", "--max-time", "50", "-A", "research-client/1.0 (offline book, single thread)", u], capture_output=True, check=False).stdout.decode("utf-8", "replace")
        fej, _, test = r.partition("\r\n\r\n")
        try:
            d = json.loads(test)
            if "error" not in d:
                return d
        except json.JSONDecodeError:
            pass
        m = re.search(r"(?im)^retry-after:\s*(\d+)", fej)
        v = min(int(m[1]) + 5, 600) if m else 20 * (n + 1)
        print("  várakozás", v, fej.split("\r\n")[0], flush=True)
        time.sleep(v)
    return {}


def main():
    os.makedirs(KI, exist_ok=True)
    ut = os.path.join(KI, "jeloltek.json")
    ki = json.loads(Path(ut).read_text(encoding="utf-8")) if os.path.exists(ut) else {}
    for k, q in KERD.items():
        if ki.get(k):
            continue
        if q.startswith("w:"):
            alap = "https://en.wikipedia.org/w/api.php?action=query&format=json&generator=images&redirects=1&gimlimit=50&titles=" + urllib.parse.quote(q[2:])
        elif q.startswith("f:"):  # megnevezett fájlok
            alap = "https://commons.wikimedia.org/w/api.php?action=query&format=json&titles=" + urllib.parse.quote(q[2:])
        else:
            alap = "https://commons.wikimedia.org/w/api.php?action=query&format=json&generator=categorymembers&gcmtype=file&gcmlimit=100&gcmtitle=" + urllib.parse.quote("Category:" + q)
        u = alap + "&prop=imageinfo&iiprop=url|size|extmetadata|mime&iiurlwidth=330"
        L = []
        for p in sorted(get(u).get("query", {}).get("pages", {}).values(), key=lambda x: x.get("index", 99)):
            i = p.get("imageinfo", [None])[0]
            if not i:
                continue
            m = i.get("extmetadata", {})
            lic = m.get("LicenseShortName", {}).get("value", "")
            if not LIC.match(lic) or (i["width"] < 420 and not q.startswith("f:")) or i["mime"] not in ("image/jpeg", "image/png", "image/tiff"):
                continue

            def tiszta(s):
                return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", s)).strip()

            L.append(
                {
                    "cim": p["title"],
                    "w": i["width"],
                    "h": i["height"],
                    "lic": lic,
                    "szerzo": tiszta(m.get("Artist", {}).get("value", ""))[:120],
                    "lap": i["descriptionurl"],
                    "url": i["url"],
                    "kis": i["thumburl"],
                    "leiras": tiszta(m.get("ImageDescription", {}).get("value", ""))[:200],
                }
            )
        ki[k] = L
        Path(ut).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
        print(k, len(L), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
