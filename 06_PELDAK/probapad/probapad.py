"""Próbapad: a Reflex eseményei böngésző nélkül.

    ful = Ful()                    egy böngészőfül, saját állapottal
    ful(Szamlalo.novel)            elküld egy eseményt, és kiírja, mi menne vissza a böngészőnek
    ful.latja(Szamlalo.darab)      a fülön most látható érték
    ful.bezar()                    a kapcsolat megszakad

Az esemény a keretrendszer valódi feldolgozóján megy át, ugyanazzal a zárral, kivonattal és láncolással,
mint élesben. Csak a hálózat és a böngésző hiányzik."""

import asyncio
import itertools
import json
import os
from collections.abc import Mapping
from typing import Any

os.environ.setdefault("REFLEX_SESSION_TOKEN_MODE", "off")  # nincs böngésző, tehát aláírt munkamenet sincs
os.environ.setdefault("REFLEX_TELEMETRY_ENABLED", "false")

import reflex as rx
from reflex.istate.manager.memory import StateManagerMemory
from reflex.istate.shared import UPDATE_OTHER_CLIENT_TASKS
from reflex.state import State, StateUpdate
from reflex.utils.token_manager import LocalTokenManager
from reflex_base.event import Event
from reflex_base.event.context import EventContext
from reflex_base.event.processor import BaseStateEventProcessor
from reflex_base.registry import RegistrationContext
from reflex_base.utils.format import json_dumps

VEG = "_rx_state_"  # ezt a véget teszi a Reflex minden kiküldött változó nevéhez


def rovid(allapot: str) -> str:
    """`reflex___state____state.app___app____szamlalo` → `Szamlalo`."""
    nev = allapot.rpartition(".")[2].rpartition("____")[2]
    return "".join(r.capitalize() for r in nev.split("_"))


class Halozat:
    """A névtér helyén áll: a közös állapot ezen át éri el a többi fület."""

    def __init__(self, k: "Kiszolgalo") -> None:
        self.k, self._token_manager = k, LocalTokenManager()

    async def emit_update(self, update: StateUpdate, token: str, **_: Any) -> None:
        await self.k._kivonat(token, update.delta)


class Kiszolgalo:
    """Egy folyamat: állapottár, eseménysor és a fülek, amelyeket kiszolgál."""

    def __init__(self) -> None:
        self.kor = asyncio.Runner()
        self.fulek: dict[str, Ful] = {}
        self.hibak: list[BaseException] = []
        self.kor.run(self._indul())

    async def _indul(self) -> None:
        self.pad = BaseStateEventProcessor(backend_exception_handler=self._hiba)
        self.tar = StateManagerMemory()
        gyoker = EventContext(token="", state_manager=self.tar, enqueue_impl=self.pad.enqueue_many, emit_delta_impl=self._kivonat, emit_event_impl=self._esemeny)
        self.pad._set_root_context(gyoker)
        await self.pad.start()

    def halozat(self) -> None:
        """Közös állapothoz alkalmazás is kell. Ha a program nem hozott, készül egy üres."""
        if (app := RegistrationContext.get()._app) is None:
            app = rx.App()
        if not isinstance(app._event_namespace, Halozat):
            app._event_namespace = Halozat(self)
            app._event_processor = self.pad
            app._state_manager = self.tar
        for ful in self.fulek.values():
            if ful.el:
                self.kor.run(app._event_namespace._token_manager.link_token_to_sid(ful.jel, "sid-" + ful.jel))

    def _hiba(self, hiba: Exception) -> None:
        self.hibak.append(hiba)

    async def _kivonat(self, jel: str, kivonat: Mapping[str, Mapping[str, Any]]) -> None:
        if ful := self.fulek.get(jel):
            ful._kapott(json.loads(json_dumps(kivonat)))

    async def _esemeny(self, jel: str, *esemenyek: Event) -> None:
        if ful := self.fulek.get(jel):
            ful._parancs(esemenyek)


_KOZOS: list[Kiszolgalo] = []


def kiszolgalo() -> Kiszolgalo:
    if not _KOZOS:
        _KOZOS.append(Kiszolgalo())
    return _KOZOS[0]


class Ful:
    """Egy böngészőfül: saját azonosító, saját állapot, saját cím."""

    _szamlalo = itertools.count(1)

    def __init__(self, cim: str = "/", *, ut: str | None = None, nev: str = "", csendes: bool = False) -> None:
        self.k = kiszolgalo()
        self.jel = f"ful-{next(self._szamlalo)}"
        self.nev, self.csendes = nev, csendes
        self.cim, self.ut = cim, ut or cim.partition("?")[0]
        self.kepernyo: dict[str, dict[str, Any]] = {}
        self.kivonatok: list[dict[str, dict[str, Any]]] = []
        self.parancsok: list[Event] = []
        self.k.fulek[self.jel] = self
        self.el = True
        self._nema = False
        self._csendben(State.hydrate, State.set_is_hydrated(True))

    def _csendben(self, *mit: Any) -> None:
        self._nema = True
        self._fut(*mit)
        self._nema = False
        self.kivonatok.clear()

    # ---------- amit a kiszolgáló küld ----------
    def _ir(self, *mit: object) -> None:
        if not (self._nema or self.csendes):
            print(*([f"[{self.nev}]"] if self.nev else []), *mit)

    def _kapott(self, kivonat: dict[str, dict[str, Any]]) -> None:
        tiszta = {}
        for a, valtozok in kivonat.items():
            self.kepernyo.setdefault(a, {}).update(valtozok)
            sorrend = [*(_osztaly(a).vars if _osztaly(a) else ())]
            v = {n.removesuffix(VEG): x for n, x in valtozok.items() if not n.startswith(("rx_router", "is_hydrated"))}
            v = dict(sorted(v.items(), key=lambda q: sorrend.index(q[0]) if q[0] in sorrend else 999))
            if v:
                tiszta[rovid(a)] = v
        if tiszta:
            self.kivonatok.append(tiszta)
            self._ir("delta:", ", ".join(f"{a} {json.dumps(v, ensure_ascii=False)}" for a, v in sorted(tiszta.items())))

    def _parancs(self, esemenyek: tuple[Event, ...]) -> None:
        for e in esemenyek:
            self.parancsok.append(e)
            self._ir("böngészőnek:", e.name.rpartition(".")[2], json.dumps(json.loads(json_dumps(e.payload)), ensure_ascii=False))

    # ---------- amit a fül küld ----------
    def _fut(self, *mit: Any) -> list[Any]:
        return self.k.kor.run(self._kuld(*mit))

    async def _kuld(self, *mit: Any) -> list[Any]:
        ut = {"pathname": self.ut, "asPath": self.cim, "query": {}, "origin": "http://localhost:3000", "token": self.jel, "sid": "sid-" + self.jel, "headers": {}, "ip": "127.0.0.1"}
        ki = []
        for e in Event.from_event_type(list(mit), router_data=ut):
            jovo = await self.k.pad.enqueue(self.jel, e)
            if _hatter(e.name):  # a háttérmunkát a valódi böngésző sem várja meg
                await asyncio.sleep(0.01)
                continue
            try:
                ki.append(await jovo.wait_all() if hasattr(jovo, "wait_all") else await jovo)
            except Exception as h:
                ki.append(h)
        await asyncio.sleep(0)
        if UPDATE_OTHER_CLIENT_TASKS:  # a többi fül értesítése külön feladatban megy
            await asyncio.wait(set(UPDATE_OTHER_CLIENT_TASKS))
        return ki

    def __call__(self, *mit: Any) -> None:
        """Események sorban, ahogy a kattintások jönnek. A kivételt kiírja, mint a kiszolgáló naplója."""
        self.k.hibak.clear()
        if rx.SharedState.__subclasses__():
            self.k.halozat()
        self._fut(*mit)
        self._hibak()

    def _hibak(self) -> None:
        for h in self.k.hibak:
            self._ir(f"{type(h).__name__}: {str(h).splitlines()[0]}")
        self.k.hibak.clear()

    def bezar(self) -> None:
        self.el = False
        self.k.kor.run(rx.get_token_manager().disconnect_token(self.jel, "sid-" + self.jel))
        self.varj(0.05)

    def varj(self, mp: float) -> None:
        """Ennyi ideig hagyja dolgozni a háttérfeladatokat."""
        self.k.kor.run(asyncio.sleep(mp))
        self._hibak()

    def latja(self, valtozo: Any) -> Any:
        """A fülön most látható érték: amit az utolsó kivonat hozott."""
        a = valtozo._get_all_var_data()
        if a.state not in self.kepernyo:  # a fül megnyitása után született állapotosztály
            self._csendben(State.hydrate)
        return self.kepernyo[a.state][a.field_name + VEG]


def _hatter(nev: str) -> bool:
    osztaly, _, kezelo = nev.rpartition(".")
    try:
        return State.get_class_substate(osztaly).event_handlers[kezelo].is_background
    except (KeyError, ValueError):
        return False


def _osztaly(nev: str) -> Any:
    return RegistrationContext.get().base_states.get(nev)
