"""Kitalált lakók és bejelentések, mindig ugyanazok. python -m ugyelet.adat.minta"""

import asyncio
import random
from datetime import timedelta

from .emberek import zar
from .kapcsolat import Kapcsolat, motor
from .modellek import Alap, Bejegyzes, Ember, Eset, most

JELSZO = "bodza-1968"
EMBEREK = [("Szabó Réka", "reka", "vezeto"), ("Balla Ákos", "akos", "ugyeletes"), ("Nyári Emese", "emese", "ugyeletes"), ("Pintér Bence", "bence", "lako"), ("Fodor Janka", "janka", "lako")]
ESETEK = [
    ("Megállt a lift a harmadikon", "A lépcsőház", "Nyitott ajtóval áll, nem reagál a gombra.", True),
    ("Csöpög a nyomócső", "Pince", "A bejárattól balra, vödör van alatta.", True),
    ("Kiégett a lámpa", "B lépcsőház", "A második és a harmadik emelet között.", False),
    ("Nem záródik a kapu", "Udvar", "Szélben kinyílik, visszacsapódik.", False),
    ("Beázás a tetőtérben", "Padlás", "Az esővel jött, a kémény mellett.", True),
    ("Zörög a szellőző", "C lépcsőház", "Éjjel tízkor kezdi.", False),
    ("Eltűnt a tárolókulcs", "Porta", "A piros címkés.", False),
    ("Dugulás a mosókonyhában", "Pince", "Lassan megy le a víz.", False),
    ("Repedt járólap", "Udvar", "A bicikliállványnál, botlásveszély.", False),
    ("Nem melegszik a radiátor", "B lépcsőház", "Az első emeleten végig hideg.", True),
    ("Kaputelefon recseg", "A lépcsőház", "A 12-es csengőnél.", False),
    ("Letört az eresz", "Udvar", "A garázs felőli oldalon.", False),
]


async def feltolt() -> int:
    r = random.Random(1968)
    async with motor.begin() as m:
        await m.run_sync(Alap.metadata.drop_all)
        await m.run_sync(Alap.metadata.create_all)
    async with Kapcsolat() as k:
        emberek = [Ember(nev=n, email=f"{e}@ugyelet.example", jelszo=zar(JELSZO), szerep=s) for n, e, s in EMBEREK]
        k.add_all(emberek)
        await k.flush()
        for i in range(60):
            cim, hely, leiras, surgos = ESETEK[i % len(ESETEK)]
            kesz = i >= len(ESETEK) and r.random() < 0.8
            e = Eset(cim=cim, hely=hely, leiras=leiras, surgos=surgos, mikor=most() - timedelta(minutes=7 + i * i * 9), bejelento_id=r.choice(emberek[3:]).id)
            if kesz or r.random() < 0.3:
                e.felelos_id = r.choice(emberek[1:3]).id
                e.allapot = "kesz" if kesz else "folyamatban"
                e.lezarva = e.mikor + timedelta(hours=r.randint(1, 70)) if kesz else None
            k.add(e)
            await k.flush()
            if e.felelos_id:
                k.add(Bejegyzes(eset_id=e.id, ki=emberek[e.felelos_id - 1].nev, szoveg="Átvettem.", mikor=e.mikor + timedelta(minutes=4)))
        await k.commit()
    return 60


if __name__ == "__main__":
    print(asyncio.run(feltolt()), "eset")
