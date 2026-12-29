"""A böngészős mérések közös része: egy Marionette-kapcsolat a LibreWolfhoz. A böngészőt `librewolf --headless --marionette` indítja."""

import json
import socket
from typing import Any


class Bongeszo:
    def __init__(self, kapu: int = 2828) -> None:
        self.s = socket.create_connection(("127.0.0.1", kapu), 20)
        self.s.settimeout(120)
        self.n = 0
        self._be()
        self("WebDriver:NewSession", capabilities={"alwaysMatch": {}})
        self("WebDriver:SetTimeouts", script=110_000, pageLoad=60_000)
        ablakok = self("WebDriver:GetWindowHandles")
        for a in ablakok[1:]:  # egy lap maradjon: a háttérben lévő fül nem kapcsolódik
            self("WebDriver:SwitchToWindow", handle=a)
            self("WebDriver:CloseWindow")
        self("WebDriver:SwitchToWindow", handle=ablakok[0])

    def _be(self) -> Any:
        fej = b""
        while not fej.endswith(b":"):
            fej += self.s.recv(1)
        kell, adat = int(fej[:-1]), b""
        while len(adat) < kell:
            adat += self.s.recv(kell - len(adat))
        return json.loads(adat)

    def __call__(self, parancs: str, **adat: Any) -> Any:
        self.n += 1
        q = json.dumps([0, self.n, parancs, adat]).encode()
        self.s.sendall(str(len(q)).encode() + b":" + q)
        while (v := self._be())[1] != self.n:
            pass
        if v[2]:
            raise RuntimeError(v[2]["message"])
        return v[3]

    def nyisd(self, cim: str) -> None:
        self("WebDriver:Navigate", url=cim)

    def js(self, kod: str, *adat: Any) -> Any:
        return self("WebDriver:ExecuteScript", script=kod, args=list(adat))["value"]

    def varj(self, kod: str, *adat: Any) -> Any:
        """A `kesz(ertek)` hívásáig vár."""
        return self("WebDriver:ExecuteAsyncScript", script="const kesz=arguments[arguments.length-1];" + kod, args=list(adat))["value"]

    def __enter__(self) -> "Bongeszo":
        return self

    def __exit__(self, *_: object) -> None:
        self("WebDriver:DeleteSession")
