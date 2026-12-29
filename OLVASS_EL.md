# Reflexív

Könyv a Reflexről, a Python-keretrendszerről, amelyben a böngésző is Python. Írta: Lizicska Péter Pál. Minősítés: doktrína.

## Mit nyiss meg?

| fájl | mire való |
| --- | --- |
| `00_KESZ_KONYV/Reflex_konyv.pdf` | olvasásra, borítóval és előzékekkel |
| `00_KESZ_KONYV/Reflex_konyv.html` | egyetlen fájl, hálózat nélkül is működik, telefonon is |
| `00_KESZ_KONYV/Reflex_konyv_nyomdai_belivek.pdf` | nyomdának, 3 mm kifutóval |
| `01_BORITO_ELOZEK/borito_puha.pdf`, `borito_kemenytablas.pdf` | borítóív, gerinccel |
| `01_BORITO_ELOZEK/elozek_elso.pdf`, `elozek_hatso.pdf` | előzékek |

A lap mérete 170 × 240 mm. A gerinc vastagsága 115 grammos papírral számolva készült; más papírnál a nyomda adatával újra kell számolni.

## Mappák

- `02_ILLUSZTRACIOK`: a könyv rajzai, SVG-ben.
- `03_KEPEK_RENDEREK`: fényképek a szerzőjükkel és a licencükkel (`fotok/fotok.json`), számítógépes jelenetek, képernyőképek.
- `04_FORRAS/szoveg`: a kézirat, fejezetenként egy fájl.
- `04_FORRAS/kod`: a tördelés, az ábrák, a borító és az ellenőrzés programjai.
- `05_KUTATAS/adat`: az ábrák adatai.
- `06_PELDAK`: a könyvben szereplő programok és a mérések.

## A példaprogramok

| mappa | mi ez |
| --- | --- |
| `06_PELDAK/ugyelet` | az Ügyelet, a könyv végigvitt projektje: hibabejelentő belépéssel, élő táblával, képekkel, próbákkal |
| `06_PELDAK/reakcio` | a 28. fejezet játéka: reakcióidő a kiszolgáló és a böngésző órájával |
| `06_PELDAK/probapad` | a keretekben szereplő `Ful`, vagyis böngésző nélküli kattintás |
| `06_PELDAK/hibak` | a C függelék hibaüzenetei, mindegyik szándékosan előidézve |
| `06_PELDAK/meres` | a 28., a 45. és a 47. fejezet mérései, nyers eredményekkel |

### Ügyelet

Python 3.11 vagy újabb kell hozzá.

```sh
cd 06_PELDAK/ugyelet
python3 -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt
reflex db migrate                    # a táblák
python -m ugyelet.adat.minta         # kitalált esetek, mindig ugyanazok
reflex run --backend-host 127.0.0.1
```

Az első indítás perceket vehet igénybe, és több mint száz megabájtot tölt le. A mintafelhasználók jelszava: `bodza-1968`. Az egyikük: `akos@ugyelet.example`. Éles gépre a mintaadat nem való; a beállítások mintája az `uzem` mappában van.

A próbák: `pip install pytest pytest-asyncio`, aztán `python -m pytest`.

### A könyv példáinak ellenőrzése

A kéziratban álló minden futtatható keret újra lefuttatható, és a válasz összevethető a nyomtatottal.

```sh
export REFLEX_PYTHON=/út/egy/.venv/bin/python     # benne az Ügyelet csomagjai és a próbák
python3 04_FORRAS/kod/reflexproba.py ell          # az összes fejezet
python3 04_FORRAS/kod/reflexproba.py ell 21 22    # csak kettő
```

### Mérés

A `06_PELDAK/meres` programjainak elején olvasható, mit várnak. A böngészős mérésekhez egy `--marionette` kapcsolóval indított Firefox vagy LibreWolf kell. A számok a géptől függnek, az arányok kevésbé.

## A könyv újraépítése

```sh
cd 04_FORRAS/kod
python3 -m venv .venv && .venv/bin/pip install -r requirements.txt
.venv/bin/python epit.py          # minden
.venv/bin/python epit.py gyors    # az ábrák újrarajzolása nélkül
.venv/bin/python lint_szoveg.py   # helyesírás, források, jelölés
.venv/bin/python lint_kesz.py     # a kész PDF és HTML
.venv/bin/ruff check . && .venv/bin/ruff format --check .
```

A programrészleteket az építés a `06_PELDAK` forrásfájljaiból emeli át, ezért a két mappa összetartozik. A borítóképeket a Blender számolja: `blender -b -P render3d.py -- boritokep hatkep cimkep kozelkep`.

## Licencek

A szöveg és a rajzok: © Lizicska Péter Pál, 2026. A programrészletek az MIT-licenc feltételeivel használhatók. A fényképek szerzője és licence az I függelékben áll. Betűk: Source Serif 4 és JuliaMono (átalakított metszetek, ezért más néven: Konyv Serif, Konyv Mono), valamint Recursive, SIL Open Font License; a licenc szövege a `04_FORRAS/betuk/eredeti` mappában van. A Reflex forrása: © 2023-tól Pynecone, Inc., Apache License 2.0. A `05_KUTATAS/adat` színfájljai a Radix Colors csomagból valók: © 2021–2022 Modulz, © 2022-től WorkOS, MIT-licenc.

A könyv független kiadvány, a Reflex fejlesztői nem adták ki és nem hagyták jóvá.
