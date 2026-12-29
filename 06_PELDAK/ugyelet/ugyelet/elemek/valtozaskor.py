"""Saját React-darab: eseményt küld, amikor egy érték megváltozik."""

# #resz valtozaskor
import reflex as rx


class Valtozaskor(rx.Fragment):
    """Nem rajzol semmit. Betöltéskor és `mire` minden változásakor elsüti az `on_valtozas` eseményt."""

    mire: rx.Var[int]
    on_valtozas: rx.EventHandler[rx.event.no_args_event_spec]

    def add_imports(self) -> dict[str, str]:
        return {"react": "useEffect"}

    def add_hooks(self) -> list[str | rx.Var]:
        esemeny = rx.Var.create(self.event_triggers["on_valtozas"])
        return [f"useEffect(() => {{ ({esemeny!s})(); }}, [{self.mire!s}]);"]


valtozaskor = Valtozaskor.create
# #vege
