"""Az első előzék adata: a telepített Reflex-csomagok minden elemosztálya és a saját eseményei. elemek.py ki.csv"""

import csv
import importlib
import pkgutil
import sys
import warnings

from reflex.components.component import Component


def betolt() -> None:
    """Minden modul betöltése, hogy az osztályok létrejöjjenek; ami választható csomagot kér, kimarad."""
    for nev in sorted(m.name for m in pkgutil.iter_modules() if m.name.startswith("reflex")):
        csomag = importlib.import_module(nev)
        for m in pkgutil.walk_packages(getattr(csomag, "__path__", []), nev + "."):
            if any(q in m.name for q in ("testing", ".templates", "__main__")):
                continue
            try:
                importlib.import_module(m.name)
            except ImportError as e:
                print("kimarad:", m.name, e)


def osszes(oszt: type[Component]) -> set[type[Component]]:
    ki: set[type[Component]] = set()
    for gyerek in oszt.__subclasses__():
        ki |= {gyerek} | osszes(gyerek)
    return ki


def main(ut: str) -> None:
    warnings.simplefilter("ignore")
    betolt()
    alap = set(Component.get_event_triggers())
    sorok = sorted((k.__module__, k.__name__, " ".join(sorted(set(k.get_event_triggers()) - alap))) for k in osszes(Component))
    with open(ut, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, delimiter=";", lineterminator="\n")
        w.writerow(("modul", "elem", "saját események"))
        w.writerows(sorok)
    print(len(sorok), "elem,", sum(1 for q in sorok if q[2]), "saját eseménnyel; közös esemény:", len(alap))


if __name__ == "__main__":
    main(sys.argv[1])
