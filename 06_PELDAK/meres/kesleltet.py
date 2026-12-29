"""Hosszú vezeték: TCP-közvetítő, amely minden adagot késleltet. kesleltet.py be ki ezredmp"""

import asyncio
import sys


async def cso(olvas: asyncio.StreamReader, ir: asyncio.StreamWriter, mp: float) -> None:
    """Ami t-kor beért, az t + mp-kor megy tovább; a sorrend marad."""
    kor = asyncio.get_running_loop()
    sor: asyncio.Queue[tuple[float, bytes]] = asyncio.Queue()

    async def tovabb() -> None:
        while True:
            mikor, adag = await sor.get()
            await asyncio.sleep(max(0, mikor - kor.time()))
            if not adag:
                ir.close()
                return
            ir.write(adag)
            await ir.drain()

    kuldo = asyncio.create_task(tovabb())
    try:
        while adag := await olvas.read(65536):
            sor.put_nowait((kor.time() + mp, adag))
    except ConnectionError:
        pass
    sor.put_nowait((kor.time() + mp, b""))
    try:
        await kuldo
    except ConnectionError:
        ir.close()


async def fo(be: int, ki: int, mp: float) -> None:
    async def kapcsolat(olvas: asyncio.StreamReader, ir: asyncio.StreamWriter) -> None:
        tolvas, tir = await asyncio.open_connection("127.0.0.1", ki)
        await asyncio.gather(cso(olvas, tir, mp), cso(tolvas, ir, mp))

    async with await asyncio.start_server(kapcsolat, "127.0.0.1", be) as s:
        await s.serve_forever()


if __name__ == "__main__":
    asyncio.run(fo(int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3]) / 1000))
