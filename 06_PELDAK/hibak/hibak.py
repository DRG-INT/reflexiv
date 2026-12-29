"""A leggyakoribb hibaüzenetek, előidézve. Futtatás: python hibak.py"""

import sys
from collections.abc import Callable
from pathlib import Path

import reflex as rx

sys.path.insert(0, str(Path(__file__).parents[1] / "probapad"))
from probapad import Ful

ESETEK: dict[str, Callable[[], object]] = {}


def eset(cim: str):
    def be(f: Callable[[], object]) -> Callable[[], object]:
        ESETEK[cim] = f
        return f

    return be


class H(rx.State):
    van: bool = False
    db: int = 0
    nev: str = ""
    lista: list[str] = []
    puszta: list = []
    _titok: str = ""

    @rx.event
    def szamot(self, n: int):
        self.db = n

    @rx.event
    def semmit(self):
        self.nincs_ilyen = 1

    @rx.event(background=True)
    async def hatter(self):
        self.db = 5

    @rx.event
    def kivetel(self):
        self.db = 1 // 0

    @rx.event
    def tavoli(self):
        self.db = self.lista[3]


@eset("if egy változón")
def _():
    return "igen" if H.van else "nem"


@eset("and két változó között")
def _():
    return H.van and H.nev


@eset("for egy változón")
def _():
    return [rx.text(x) for x in H.lista]


@eset("len egy változón")
def _():
    return len(H.lista)


@eset("típus nélküli lista")
def _():
    return rx.foreach(H.puszta, lambda x: rx.text(x["cim"]))


@eset("számon szövegművelet")
def _():
    return H.db.upper()


@eset("nincs ilyen mező")
def _():
    return H.neve


@eset("tulajdonság típusa")
def _():
    return rx.button("x", loading="igen")


@eset("ismeretlen szín")
def _():
    return rx.button("x", color_scheme="piros")


@eset("ikon neve")
def _():
    return str(rx.icon("nincsilyen"))


@eset("esemény típusa")
def _():
    return rx.el.input(on_blur=H.szamot)


@eset("esemény sok paraméterrel")
def _():
    return rx.button("x", on_click=H.semmit(1))


@eset("esemény kevés paraméterrel")
def _():
    return rx.button("x", on_click=H.szamot)


@eset("sima függvény eseménynek")
def _():
    return rx.button("x", on_click=print("x"))


@eset("ismeretlen esemény")
def _():
    return rx.button("x", on_klikk=H.semmit)


@eset("háttérmező a felületen")
def _():
    return rx.text(H._titok)


@eset("osztályon írt mező")
def _():
    H.nev = "x"


@eset("gyerek lista")
def _():
    return rx.box({"a": 1})


@eset("match alapérték nélkül")
def _():
    return rx.match(H.db, (1, rx.text("egy")), (2, "kettő"))


@eset("számított változó típus nélkül")
def _():
    class Rossz(rx.State):
        @rx.var
        def x(self):
            return 1

    return Rossz


@eset("mixin névütközés")
def _():
    class A(rx.State, mixin=True):
        lap: int = 0

    class B(rx.State, mixin=True):
        lap: int = 1

    class C(A, B, rx.State):
        pass

    return C


@eset("címváltozó ütközik")
def _():
    class Q(rx.State):
        azon: str = ""

    app = rx.App()
    app.add_page(lambda: rx.text("x"), route="/q/[db]")
    app.add_page(lambda: rx.text("x"), route="/q/[nev]")
    return Q


@eset("két oldal egy címen")
def _():
    app = rx.App()
    app.add_page(lambda: rx.text("a"), route="/a")
    app.add_page(lambda: rx.text("b"), route="/a")


@eset("nem definiált mező")
def _():
    Ful()(H.semmit)


@eset("háttérkezelő zár nélkül")
def _():
    f = Ful()
    f(H.hatter)
    f.varj(0.1)


@eset("kivétel a kezelőben")
def _():
    Ful()(H.kivetel)


@eset("nem küldhető érték")
def _():
    class Kapcs(rx.State):
        k: object = None

        @rx.event
        def nyit(self):
            self.k = open(__file__)  # noqa: SIM115

    Ful()(Kapcs.nyit)


for cim, f in ESETEK.items():
    print(f"— {cim}")
    try:
        r = f()
    except Exception as h:
        sorok = str(h).strip().splitlines()
        print(f"  {type(h).__name__}: {sorok[0] if sorok else ''}")
    else:
        if r is not None:
            print("  (nincs hiba)", str(r)[:160])
