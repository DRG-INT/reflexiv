"""Hány kattintást bír egy folyamat? Nyers Socket.IO-ügyfelek, böngésző nélkül. terheles.py kapu fülek_száma másodperc"""

import asyncio
import json
import statistics
import subprocess
import sys
import time

import httpx2
import socketio

NEV = "reflex___state____state.reflex_szamlalo___reflex_szamlalo____szamlalo.novel"


async def ful(kapu: int, vege: list[float], idok: list[float], kapu_nyit: asyncio.Event, kesz: asyncio.Semaphore) -> None:
    cim = f"http://localhost:{kapu}"
    async with httpx2.AsyncClient(timeout=60) as h:
        r = await h.post(cim + "/_reflex/session", json={}, headers={"Origin": cim})
        suti = "; ".join(c.split(";")[0] for c in r.headers.get_list("set-cookie"))
    s = socketio.AsyncClient()
    jott = asyncio.Event()

    allas = 0  # a kiszolgáló számlálója: ha egy kattintás elveszne, itt kiderülne
    kattintva = 0

    async def valasz(adat: dict) -> None:
        nonlocal allas
        for k, v in adat.get("delta", {}).items():
            if "szamlalo" in k and v.get("darab_rx_state_"):
                allas = v["darab_rx_state_"]
                jott.set()

    s.on("event", valasz, namespace="/_event")
    await s.connect(cim, socketio_path="/_event", namespaces=["/_event"], headers={"Cookie": suti, "Origin": cim}, auth={"token": r.json()["client_token"]}, transports=["websocket"], wait_timeout=60)
    ut = {"pathname": "/", "query": {}, "asPath": "/"}

    async def kattint() -> float:
        nonlocal kattintva
        jott.clear()
        kattintva += 1
        t = time.perf_counter()
        await s.emit("event", {"name": NEV, "payload": {}, "router_data": ut}, namespace="/_event")
        await asyncio.wait_for(jott.wait(), 60)
        return 1000 * (time.perf_counter() - t)

    await kattint()
    kesz.release()
    await kapu_nyit.wait()
    while time.perf_counter() < vege[0]:
        idok.append(await kattint())
    await s.disconnect()
    if allas != kattintva:
        raise RuntimeError(f"{kattintva} kattintás, {allas} a számláló")


def rss(kapu: int) -> int:
    pidek = subprocess.run(["lsof", "-t", "-sTCP:LISTEN", f"-iTCP:{kapu}"], capture_output=True, text=True, check=False).stdout.split()
    return round(sum(map(int, subprocess.run(["ps", "-o", "rss=", "-p", ",".join(pidek)], capture_output=True, text=True, check=False).stdout.split())) / 1024)


async def fo(kapu: int, hany: int, mp: float) -> None:
    elotte = rss(kapu)
    vege, idok, nyit, kesz = [0.0], [], asyncio.Event(), asyncio.Semaphore(0)
    async with asyncio.TaskGroup() as g:
        for i in range(hany):
            g.create_task(ful(kapu, vege, idok, nyit, kesz))
            if i % 20 == 19:
                await asyncio.sleep(0.1)
        for _ in range(hany):
            await kesz.acquire()
        kozben = rss(kapu)
        vege[0] = time.perf_counter() + mp
        nyit.set()
    idok.sort()
    print(
        json.dumps(
            {
                "fulek": hany,
                "esemeny_mp": round(len(idok) / mp),
                "p50_ms": round(statistics.median(idok), 1),
                "p95_ms": round(idok[int(len(idok) * 0.95)], 1),
                "mb_ures": elotte,
                "mb_kapcsolva": kozben,
            }
        )
    )


if __name__ == "__main__":
    asyncio.run(fo(int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3])))
