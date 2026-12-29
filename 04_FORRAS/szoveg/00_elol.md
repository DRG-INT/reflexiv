#0|Hogyan olvasd ezt a könyvet|

Az orvos a térded alá koppint, és a lábad kilendül. Mire észreveszed, már vissza is esett. A jel nem járt az agyadban: fölfutott a gerincvelőig, ott egyetlen kapcsolással irányt váltott, és izomként ért vissza. Ezt az utat reflexívnek hívják, és öt állomása van: az érzékelő, a befutó ideg, a központ, a kifutó ideg és az izom.[@reflexiv]

A Reflex nevű keretrendszer ugyanezt az utat építi meg a weben. A látogató kattint, a böngésző jelet küld, a kiszolgálón lefut egy Python-függvény, a válasz visszamegy, és a képernyő megmozdul. Az egészet Pythonban írod, a gombot is, meg azt is, ami a gomb mögött van. JavaScript készül belőle, de nem neked kell megírnod.

Ez a könyv végigmegy az öt állomáson. Megmutatja, mi történik a kódoddal, mielőtt a böngészőbe ér, mi megy át a dróton egy kattintáskor, és mennyi időbe telik. Mert telik. A reflexívnek hossza van, és aki ezt elfelejti, az lassú programot ír egy gyors keretrendszerrel.

Két olvasóra gondoltam. Az egyik ismeri a Pythont, talán adatokkal dolgozik vagy kis programokat ír, és szeretne egy rendes webes felületet, JavaScript nélkül. A másik már próbálta a Reflexet, működött is, aztán valami megmagyarázhatatlanul viselkedett. Kell hozzá annyi, hogy írtál már osztályt és függvényt, és hallottál az `async` szóról. HTML-t, Reactot ismerni nem kell.

Nyolc részből áll. Az első a telepítéstől a dróton futó üzenetekig visz. A második a bőr: mi látszik és hogyan. A harmadik a gerincvelő, vagyis az állapot, a negyedik az idegpálya, vagyis az események. Az ötödik az adatbázisról és a fájlokról szól, a hatodik a védelemről. A hetedik élesbe viszi a programot. A nyolcadik a mérleg: mérések, történet, frissítés, és az, hogy mikor ne válaszd. A függelékben puskalap, beállítások, hibaüzenetek, szójegyzék, átállási tábla és feladatok vannak, megoldással.

Ha sietsz, olvasd el az első hét fejezetet, aztán a 18., a 20., a 25., a 28. és a 39. fejezetet. Ha már van futó programod, és furcsán viselkedik, kezdd az 5. és a 23. fejezettel. A 39. fejezetet senki se hagyja ki: arról szól, mit hívhat meg a programodból egy idegen.

## Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

**Biztos**, amit futtatás igazol, a forráskód mutat, vagy a hivatalos leírás kimond.

**Valószínű**, amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

**Nyitott**, amiről vita van, vagy amiről még nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak.

## A példák

A keretekben a kódot te írod, a `▸` jellel kezdődő színes sorokat a gép válaszolja. Egyetlen választ sem kézzel gépeltünk. Egy program fejezetenként újra lefuttatta az összes keretet a Reflex 0.12.1 kiadásán, Python 3.13 alatt, és a gép szavait írta a kód alá. Ahol a hosszú válasz közepe kimaradt, ott `⋮` áll. Ha egy válasz piros, az hiba, és szándékosan van ott.

Ha egy sor csak egy kifejezés, a keret kiírja az értékét. A Reflex változóinál és elemeinél azt a JavaScriptet mutatja, ami a böngészőbe kerül. Egy dolgot rövidít: az állapotok hosszú belső nevét, ezért áll ott `Szamlalo.darab` a teljes, háromszor ekkora név helyett. A teljes nevet a 4. fejezet mutatja meg.

Böngésző nélkül nincs kattintás, ezért a keretekben egy `Ful` nevű segéd kattint. Kevesebb, mint kétszáz sor, a könyv példamappájában van, és nem a Reflex része. Úgy viselkedik, mint egy böngészőfül: `ful(Szamlalo.novel)` elküldi az eseményt a Reflex valódi feldolgozójának, és kiírja, mi menne vissza a dróton. A 43. fejezetben próbát is írunk vele.

Egy fejezeten belül a keretek egymásra épülnek: amit az egyik bevezet, azt a következő használja. Az `import reflex as rx` sort mindenütt odaértjük. A saját neveket magyarul adtam, ékezet nélkül, így mindig látszik, mi a miénk és mi a Reflexé.

A nagyobb példák fájlokból valók, a fájl neve fölöttük áll. A legtöbb az Ügyelet nevű programhoz tartozik, amelyet a 7. fejezet mutat be. A teljes forrása a könyv példamappájában van.

## A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026 decembere. A böngésző LibreWolf volt. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.
