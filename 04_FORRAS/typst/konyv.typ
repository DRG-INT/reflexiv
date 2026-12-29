#import "/04_FORRAS/typst/sablon.typ": *
#show: konyv.with(cim: "Reflexív", szerzo: "Lizicska Péter Pál")
#csendes
#v(62mm)
#align(center, text(font: sans, size: 19pt, weight: 800)[Reflexív])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/kesz/cimkep.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt)[Lizicska Péter Pál]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7mm, text(top-edge: "cap-height", bottom-edge: "baseline", font: sans, size: 52pt, weight: 800)[Reflex#text(fill: piros)[ív]]))
#v(8mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 18pt, hyphenate: false, style: "italic")[Könyv a Reflexről, a Python-keretrendszerről, amelyben a böngésző is Python]))
#v(1fr)
#grid(columns: (auto, auto, auto), column-gutter: 9mm, ..((0, ideg, [biztos]), (1, borostyan, [valószínű]), (2, piros, [nyitott])).map(((i, c, s)) => box[#kor(i, c, d: 4.6mm) #h(1mm) #text(font: sans, size: 10.5pt, s)]))
#v(4mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) 50 fejezet #h(4mm) 234 számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*Reflexív* \ Könyv a Reflexről, a Python-keretrendszerről, amelyben a böngésző is Python

Írta: Lizicska Péter Pál

Első kiadás, 2026. december

A szöveg, a rajzok és a számítógépes jelenetek: © Lizicska Péter Pál, 2026

Független kiadvány. Nem a Reflex fejlesztőinek kiadványa, nem az ő megbízásukból készült, és nem ők hagyták jóvá. A terméknevek a jogosultjaik védjegyei lehetnek; a szöveg csak megnevezésre használja őket.

A könyvben álló programok az MIT-licenc feltételeivel szabadon felhasználhatók. Szavatosság nélkül, úgy, ahogy vannak. A keretekben álló válaszok valódiak, a Reflex 0.12.1 írta ki őket, Python 3.13 alatt. Az Ügyelet lakói, ügyeletesei és hibái kitaláltak.

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. Az ábrák adatainak forrása a képjegyzék végén áll.

A verziószámok, mérések és események 2026. decemberi állapotukban szerepelnek.

Betűtípus: Konyv Serif, a Source Serif 4 (Adobe) átnevezett metszete, Recursive Sans (Arrow Type), valamint Konyv Mono, a JuliaMono (cormullion) átnevezett metszete. Mind SIL Open Font License.

A borítón Trömner-féle reflexkalapács üt az R billentyűre, fölötte a reflexív, a belső címképen egyetlen idegsejt. Számítógépes jelenetek. A Reflex forrása: © 2023-tól Pynecone, Inc., Apache License 2.0.]
#pagebreak()

#csendes
#metadata("Tartalom")<fejcim>
#v(12mm)
#text(font: sans, size: 25pt, weight: 800)[Tartalom]
#v(6mm)
#[#set par(first-line-indent: 0mm, justify: false)
#let s(l, a, b) = block(spacing: 2.28mm, grid(columns: (9mm, 1fr, 10mm), text(font: mono, size: 9pt, weight: 700, fill: piros, a), link(label(l), b), align(right, text(font: mono, size: 9pt, context counter(page).at(label(l)).first()))))
#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: ideg)[#link(label(l))[#a: #b]])
#s("elo-0", [], [Hogyan olvasd ezt a könyvet])
#s("elo-1", [], [A könyv szabályai])
#r("resz-1", [Első rész], [Az inger])
#s("fej-1", [1], [Mi a Reflex?])
#s("fej-2", [2], [Telepítés])
#s("fej-3", [3], [Az első kattintás])
#s("fej-4", [4], [Mi készült belőle?])
#s("fej-5", [5], [Két idő])
#s("fej-6", [6], [A dróton])
#s("fej-7", [7], [Az Ügyelet])
#r("resz-2", [Második rész], [A bőr])
#s("fej-8", [8], [Elemek])
#s("fej-9", [9], [Elrendezés])
#s("fej-10", [10], [Stílus])
#s("fej-11", [11], [Téma és sötét mód])
#s("fej-12", [12], [Ha és egyébként])
#s("fej-13", [13], [Listák])
#s("fej-14", [14], [Kis és nagy képernyő])
#s("fej-15", [15], [Beviteli mezők])
#s("fej-16", [16], [Saját React-darab])
#s("fej-17", [17], [Saját elemek])
#r("resz-3", [Harmadik rész], [A gerincvelő])
#s("fej-18", [18], [Állapot])
#s("fej-19", [19], [Műveletek változókkal])
#s("fej-20", [20], [Számított változók])
#s("fej-21", [21], [Ami a kiszolgálón marad])
#s("fej-22", [22], [Több osztály, egy fa])
#s("fej-23", [23], [Mi számít változásnak?])
#s("fej-24", [24], [Elem saját állapottal])
#r("resz-4", [Negyedik rész], [Az idegpálya])
#s("fej-25", [25], [Eseménykezelők])
#s("fej-26", [26], [Egy kattintás, több lépés])
#s("fej-27", [27], [Háttérmunka])
#s("fej-28", [28], [Helyi reflex])
#s("fej-29", [29], [Fékek])
#s("fej-30", [30], [Oldalak és címek])
#s("fej-31", [31], [Közös állapot])
#s("fej-32", [32], [Hibák])
#r("resz-5", [Ötödik rész], [Az emlékezet])
#s("fej-33", [33], [Adatbázis])
#s("fej-34", [34], [Lekérdezések])
#s("fej-35", [35], [A séma változik])
#s("fej-36", [36], [A böngésző fiókjai])
#s("fej-37", [37], [Fájlok föl és le])
#s("fej-38", [38], [API a gépeknek])
#r("resz-6", [Hatodik rész], [A védekező reflex])
#s("fej-39", [39], [Mit hívhat meg a böngésző?])
#s("fej-40", [40], [Belépés])
#s("fej-41", [41], [Munkamenet és titkos kulcs])
#s("fej-42", [42], [Hat biztonsági közlemény])
#r("resz-7", [Hetedik rész], [A mozgás])
#s("fej-43", [43], [Próbák])
#s("fej-44", [44], [Élesítés])
#s("fej-45", [45], [Több folyamat])
#s("fej-46", [46], [Naplózás és mérés])
#r("resz-8", [Nyolcadik rész], [A mérleg])
#s("fej-47", [47], [Mérések])
#s("fej-48", [48], [Honnan jött?])
#s("fej-49", [49], [Frissítés])
#s("fej-50", [50], [Mikor ne válaszd?])
#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: ideg)[Függelék])
#s("fug-A", [A], [Puskalap])
#s("fug-B", [B], [Beállítások])
#s("fug-C", [C], [Hibaüzenetek])
#s("fug-D", [D], [Szójegyzék])
#s("fug-E", [E], [Átállás])
#s("fug-F", [F], [Feladatok])
#s("fug-G", [G], [Tételek jegyzéke])
#s("fug-H", [H], [Források])
#s("fug-I", [I], [Képjegyzék])
#s("fug-J", [J], [Név- és tárgymutató])
]
#nagycim([Hogyan olvasd ezt a könyvet], none, ide: "elo-0")
Az orvos a térded alá koppint, és a lábad kilendül. Mire észreveszed, már vissza is esett. A jel nem járt az agyadban: fölfutott a gerincvelőig, ott egyetlen kapcsolással irányt váltott, és izomként ért vissza. Ezt az utat reflexívnek hívják, és öt állomása van: az érzékelő, a befutó ideg, a központ, a kifutó ideg és az izom.~#hiv(5)

A Reflex nevű keretrendszer ugyanezt az utat építi meg a weben. A látogató kattint, a böngésző jelet küld, a kiszolgálón lefut egy Python-függvény, a válasz visszamegy, és a képernyő megmozdul. Az egészet Pythonban írod, a gombot is, meg azt is, ami a gomb mögött van. JavaScript készül belőle, de nem neked kell megírnod.

Ez a könyv végigmegy az öt állomáson. Megmutatja, mi történik a kódoddal, mielőtt a böngészőbe ér, mi megy át a dróton egy kattintáskor, és mennyi időbe telik. Mert telik. A reflexívnek hossza van, és aki ezt elfelejti, az lassú programot ír egy gyors keretrendszerrel.

Két olvasóra gondoltam. Az egyik ismeri a Pythont, talán adatokkal dolgozik vagy kis programokat ír, és szeretne egy rendes webes felületet, JavaScript nélkül. A másik már próbálta a Reflexet, működött is, aztán valami megmagyarázhatatlanul viselkedett. Kell hozzá annyi, hogy írtál már osztályt és függvényt, és hallottál az #kod("async") szóról. HTML-t, Reactot ismerni nem kell.

Nyolc részből áll. Az első a telepítéstől a dróton futó üzenetekig visz. A második a bőr: mi látszik és hogyan. A harmadik a gerincvelő, vagyis az állapot, a negyedik az idegpálya, vagyis az események. Az ötödik az adatbázisról és a fájlokról szól, a hatodik a védelemről. A hetedik élesbe viszi a programot. A nyolcadik a mérleg: mérések, történet, frissítés, és az, hogy mikor ne válaszd. A függelékben puskalap, beállítások, hibaüzenetek, szójegyzék, átállási tábla és feladatok vannak, megoldással.

Ha sietsz, olvasd el az első hét fejezetet, aztán a 18., a 20., a 25., a 28. és a 39. fejezetet. Ha már van futó programod, és furcsán viselkedik, kezdd az 5. és a 23. fejezettel. A 39. fejezetet senki se hagyja ki: arról szól, mit hívhat meg a programodból egy idegen.

== Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

#strong[Biztos], amit futtatás igazol, a forráskód mutat, vagy a hivatalos leírás kimond.

#strong[Valószínű], amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

#strong[Nyitott], amiről vita van, vagy amiről még nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak.

== A példák

A keretekben a kódot te írod, a #kod("▸") jellel kezdődő színes sorokat a gép válaszolja. Egyetlen választ sem kézzel gépeltünk. Egy program fejezetenként újra lefuttatta az összes keretet a Reflex 0.12.1 kiadásán, Python 3.13 alatt, és a gép szavait írta a kód alá. Ahol a hosszú válasz közepe kimaradt, ott #kod("⋮") áll. Ha egy válasz piros, az hiba, és szándékosan van ott.

Ha egy sor csak egy kifejezés, a keret kiírja az értékét. A Reflex változóinál és elemeinél azt a JavaScriptet mutatja, ami a böngészőbe kerül. Egy dolgot rövidít: az állapotok hosszú belső nevét, ezért áll ott #kod("Szamlalo.", "darab") a teljes, háromszor ekkora név helyett. A teljes nevet a 4. fejezet mutatja meg.

Böngésző nélkül nincs kattintás, ezért a keretekben egy #kod("Ful") nevű segéd kattint. Kevesebb, mint kétszáz sor, a könyv példamappájában van, és nem a Reflex része. Úgy viselkedik, mint egy böngészőfül: #kod("ful(Szamlalo.", "novel)") elküldi az eseményt a Reflex valódi feldolgozójának, és kiírja, mi menne vissza a dróton. A 43. fejezetben próbát is írunk vele.

Egy fejezeten belül a keretek egymásra épülnek: amit az egyik bevezet, azt a következő használja. Az #kod("import reflex as rx") sort mindenütt odaértjük. A saját neveket magyarul adtam, ékezet nélkül, így mindig látszik, mi a miénk és mi a Reflexé.

A nagyobb példák fájlokból valók, a fájl neve fölöttük áll. A legtöbb az Ügyelet nevű programhoz tartozik, amelyet a 7. fejezet mutat be. A teljes forrása a könyv példamappájában van.

== A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026 decembere. A böngésző LibreWolf volt. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.

#nagycim([A könyv szabályai], none, ide: "elo-1")
A címoldalon ez áll: #emph[minősítés: doktrína]. A szó itt a legegyszerűbb értelmében szerepel. Doktrína az a tanítás, amely kimondja, mire támaszkodik, tételekre bontja, amit állít, és megmondja, mikor kell feladni egy tételt. Titkosságot nem jelent, és azt sem, hogy a keretrendszer készítői jóváhagyták. Kilenc szabály köti a szöveget, és ugyanez a kilenc ajánlható annak, aki Reflexszel dolgozik.

#strong[1\. szabály. Tudd, mikor fut a kódod.] Az oldalt leíró függvény egyszer fut le, fordításkor. Az eseménykezelő minden kattintásnál. Ami a kettőt összekeveri, az vagy el sem indul, vagy mindig ugyanazt mutatja.

#strong[2\. szabály. Minden kattintásnak útja van.] Oda-vissza a hálózaton. Ami ezt nem bírja ki, az maradjon a böngészőben.

#strong[3\. szabály. Csak azt küldd, ami változott.] A Reflex a megváltozott változót egészben küldi. Egy tízezer soros lista egy változó.

#strong[4\. szabály. Ami látszik, az nem titok.] Aláhúzás nélküli változó a böngészőbe megy, akkor is, ha egyik oldal sem mutatja.

#strong[5\. szabály. Az eseményt bárki elsütheti.] Nem csak a gombod. Minden kezelő maga ellenőrizze, ki kéri és mit.

#strong[6\. szabály. A zár idejére semmi lassút.] Amíg egy esemény fut, a lap többi eseménye vár rá. A hosszú munka menjen háttérbe.

#strong[7\. szabály. A közös állapot legyen kicsi.] Annyi legyen benne, hogy valami megváltozott. A többit mindenki kérje le magának.

#strong[8\. szabály. A kiadásszám biztonsági adat.] Írd föl, melyiket futtatod, és nézd meg havonta, mit javítottak azóta.

#strong[9\. szabály. Írd le, mitől változna meg a döntésed.] A Reflex még nem érte el az 1.0-⁠t. Aki leírta, miért választotta, az tudja, mikor kell újra megnézni.

#place.flush()
#pagebreak(weak: true)
#resz([Első rész], [Az inger], 1, ideg, ((1, [Mi a Reflex?]), (2, [Telepítés]), (3, [Az első kattintás]), (4, [Mi készült belőle?]), (5, [Két idő]), (6, [A dróton]), (7, [Az Ügyelet]),))

#fejezet(1, "Mi a Reflex?", [Python kívül, JavaScript belül, és közöttük egy drót.], c: ideg)
Vegyünk egy gombot, amely számol. A weben ehhez hagyományosan két program kell. Az egyik a böngészőben fut, JavaScriptben, és figyeli a kattintást. A másik a kiszolgálón, mondjuk Pythonban, és őrzi a számot. A kettő között meg kell állapodni: milyen címen, milyen formában beszélgetnek. Ez a megállapodás a munka unalmas fele.

A Reflexben egyetlen programot írsz.

#kodlap([Egy teljes, működő alkalmazás.], [A #kod("Szamlalo") a kiszolgálón él, a #kod("lap") a böngészőben látszik.], "", false, ((0, (("k", "class "), ("t", "Szamlalo"), ("", "(rx.State):"), )), (4, (("", "    darab: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "novel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".darab += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "lap"), ("", "():"), )), (4, (("k", "    return "), ("", "rx.vstack("), )), (8, (("", "        rx.heading(Szamlalo.darab),"), )), (8, (("", "        rx.button("), ("s", "\"Még egyet\""), ("", ", on_click=Szamlalo.novel),"), )), (4, (("", "    )"), )), (0, ()), (0, ()), (0, (("", "app = rx.App()"), )), (0, (("", "app.add_page(lap, route="), ("s", "\"/\""), ("", ")"), )),), repl: true)

Nincs benne HTML, nincs JavaScript, nincs webcím, amelyre adatot kellene küldeni. A #kod("Szamlalo") osztály az állapot: egy szám és egy függvény, amely növeli. A #kod("lap") leírja, mi látszik. A gomb és a függvény között ennyi a kapcsolat: #kod("on_", "click=", "Szamlalo.", "novel").

== Mi történik valójában?

A két program nem tűnt el, csak nem te írod mind a kettőt. A Reflex a #kod("lap") függvényből JavaScriptet készít, egy React nevű könyvtárra építve, és ezt kapja meg a böngésző.~#hiv(43) A #kod("Szamlalo") osztály Pythonban marad, a kiszolgálón. A kettő között egy nyitva tartott vonal van, a WebSocket.~#hiv(41)

#kep("/02_ILLUSZTRACIOK/reflexiv.svg", 126.0mm, "1.1", [A reflexív öt állomása és ugyanez a Reflexben. A kattintás eseményként fut be, a módosult érték különbözetként fut vissza.])

Kattintáskor a böngésző nem számol semmit. Elküldi, hogy melyik függvényt kéri. A kiszolgáló megkeresi, melyik látogatóé az állapot, lefuttatja rajta a függvényt, és csak azt küldi vissza, ami megváltozott.

#kodlap([A #kod("Ful") egy böngészőfület játszik el.], [A választ, a deltát, a kiszolgáló küldi.], "", false, ((0, (("", "ful = Ful()"), )), (0, (("", "ful(Szamlalo.novel)"), )), (0, (("", "ful(Szamlalo.novel)"), )), (0, (("v", "▸ delta: Szamlalo {\"darab\": 1}"), )), (0, (("v", "▸ delta: Szamlalo {\"darab\": 2}"), )), (0, ()), (0, (("", "masik = Ful()"), )), (0, (("", "masik(Szamlalo.novel)"), )), (0, (("v", "▸ delta: Szamlalo {\"darab\": 1}"), )),), repl: true)

A második fül egyről indul. Minden fülnek saját állapota van, és erről a Reflex gondoskodik, neked nem kell azonosítókkal bajlódnod.

#kepalvo("/03_KEPEK_RENDEREK/fotok/terdreflex.jpg", 68.9mm, "1.2", [A térdreflex kiváltása W. R. Gowers angol idegorvos rajzán. Így csinálták, ha a szokásos módon nem jelentkezett. A beteg nem tehet róla, hogy a lába kilendül.])

== Mire való?

#tabla([Négy Python-keret ugyanarra a feladatra], ([név], [hogyan gondolkodik], [mikor jó],), (([Streamlit], [minden kattintásnál újrafuttatja az egész programot], [gyors elemzés, bemutató],), ([Dash], [bemenetből kimenet: függvények, amelyek elemeket frissítenek], [grafikonos műszerfal],), ([NiceGUI], [a kiszolgálón élő elemek, amelyeket közvetlenül módosítasz], [belső eszköz, eszközvezérlés],), ([Reflex], [állapotosztály és belőle számolt felület], [teljes alkalmazás sok oldallal, belépéssel],),), (19.98, 59.79, 46.25,), egyben: true)

A 47. fejezet meg is méri őket ugyanazon a feladaton. A Reflex a négy közül a legnagyobb darab: fordít, csomagol, Node nélkül is JavaScript-csomagokat telepít. Cserébe a kész oldal valódi React-alkalmazás, és a látogatónak a négy közül ebből kell a legkevesebbet letöltenie.

Van, amire nem való. Játékhoz, rajzprogramhoz, offline működéshez a kattintás útja túl hosszú. Tartalmi oldalhoz, ahol nincs mit kattintani, fölösleges a nyitott vonal. Az 50. fejezet erről szól.

== Honnan indult?

2022 végén jelent meg Pynecone néven, fél évvel később kapta a mostani nevét.~#hiv(22, 25) A könyv írásakor a 0.12-⁠es kiadásnál tart, vagyis még nem ígér változatlanságot. Ezt komolyan kell venni: a 0.9 és a 0.12 között, nyolc hónap alatt, több tucat dolog változott, amitől egy meglévő program eltörhet. A 49. fejezet ezen vezet végig.

#place.flush()
#biz((("1.1", [A Reflex a felületet leíró Python-függvényekből React-kódot készít, az eseménykezelőket Pythonban, a kiszolgálón futtatja.]), ("1.2", [Minden böngészőfülnek saját állapota van.]), ("1.3", [A kiszolgáló a megváltozott változókat küldi vissza.]),), (("1.4", [Belső eszközökhöz, műszerfalakhoz, közepes méretű alkalmazásokhoz jó választás, ha a csapat Pythonban gondolkodik.]),), (("1.5", [Mikor jön ki az 1.0, és mennyire marad majd változatlan?]),))

#place.flush()
#fejezet(2, "Telepítés", [Egy csomag, egy mappa, és egy kis türelem az első indításnál.], c: ideg)
A Reflex közönséges Python-csomag. Python 3.11 vagy újabb kell hozzá.~#hiv(29) A leírás az #kod("uv") nevű csomagkezelőt ajánlja, de a megszokott #kod("pip") is jó.~#hiv(26)

#kodlap([Új projekt az #kod("uv") programmal.], [Az utolsó sor elindítja a fejlesztői kiszolgálót.], "", true, ((0, (("k", "$ "), ("", "uv init szamlalo && cd szamlalo"), )), (0, (("k", "$ "), ("", "uv add reflex"), )), (0, (("k", "$ "), ("", "uv run reflex init --template blank"), )), (0, (("k", "$ "), ("", "uv run reflex run"), )),))

#kodlap([Ugyanez #kod("pip")-pel, virtuális környezetben.], none, "", true, ((0, (("k", "$ "), ("", "python3 -m venv .venv"), )), (0, (("k", "$ "), ("", ". .venv/bin/activate"), )), (0, (("k", "$ "), ("", "pip install reflex"), )), (0, (("k", "$ "), ("", "reflex init --template blank"), )), (0, (("k", "$ "), ("", "reflex run"), )),))

Ezután a #kod("http://", "localhost:", "3000") címen ott az alkalmazás. A #kod("reflex run") figyeli a fájlokat: mentesz, és a böngésző magától frissül.

== Mit tölt le?

Node.js-t nem kell telepítened. A Reflexnek kell egy JavaScript-futtató, ezért letölti a sajátját, a Bun nevűt, egy közös mappába, aztán azzal szedi össze a React-csomagokat. Mindez az első indításkor történik.

#tabla([Az első fordítás ára, egy üres sablonnal], ([mi], [mennyi],), (([#kod("reflex init"), először], [44 másodperc],), ([#kod("reflex compile"), először], [60 másodperc],), ([#kod("reflex compile"), másodszor], [fél másodperc],), ([a #kod(".web") mappa a letöltött csomagokkal], [161 MB],), ([a kész, tömörített oldal, amit a látogató letölt], [350 KB],),), (90.62, 35.38,), egyben: true)

A 161 megabájt a fejlesztői gépen marad. A látogatóhoz ennek töredéke jut el. A #kod(".web") mappát bármikor kitörölheted, a következő indítás újra elkészíti.

== Mi jött létre?

#kodlap([Egy friss projekt, a fontosabb fájlokkal.], none, "", false, ((0, (("", "szamlalo/"), )), (0, (("", "├── assets/              képek, stíluslapok, változatlanul kikerülnek"), )), (0, (("", "├── szamlalo/"), )), (0, (("", "│   └── szamlalo.py      itt van az `app`"), )), (0, (("", "├── rxconfig.py          beállítások"), )), (0, (("", "├── requirements.txt"), )), (0, (("", "└── .web/                a fordító kimenete, ne szerkeszd"), )),))

Három név legyen azonos: a mappa, benne a csomag, abban a fő fájl. A Reflex innen tudja, hol az #kod("app"). Ha át akarod nevezni, arra külön parancs van: #kod("reflex rename uj_", "nev").

#kodlap([Az Ügyelet beállításai.], [Ami nincs itt, annak az alapértéke él.], "ugyelet/rxconfig.py", false, ((0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("", "config = rx.Config("), )), (4, (("", "    app_name="), ("s", "\"ugyelet\""), ("", ","), )), (4, (("", "    db_url="), ("s", "\"sqlite:///ugyelet.db\""), ("", ","), )), (4, (("", "    async_db_url="), ("s", "\"sqlite+aiosqlite:///ugyelet.db\""), ("", ","), )), (4, (("", "    state_explicit_event_handlers="), ("n", "True"), ("", ","), )), (4, (("", "    telemetry_enabled="), ("n", "False"), ("", ","), )), (4, (("", "    show_built_with_reflex="), ("n", "False"), ("", ","), )), (4, (("", "    plugins=["), )), (8, (("", "        rx."), ("", ""), ("", "plugins."), ("", ""), ("", "RadixThemesPlugin("), ("", ""), ("", "theme=rx."), ("", ""), ("", "theme("), ("", ""), ("", "accent_color="), ("s", "\"iris\""), ("", ", gray_color="), ("s", "\"sand\""), ("", ", radius="), ("s", "\"medium\""), ("", ")),"), )), (8, (("", "        rx.plugins.SitemapPlugin(),"), )), (4, (("", "    ],"), )), (0, (("", ")"), )),), repl: true)

Minden beállítást megadhatsz környezeti változóban is, #kod("REFLEX_") előtaggal és nagybetűvel: a #kod("db_url") így #kod("REFLEX_DB_URL"). A környezet erősebb a fájlnál. Ez jól jön élesben, mert a titkok nem kerülnek a tárba. A függelék B része felsorolja a fontosabbakat.

#doboz([Amit a sablon másképp csinál], [Az #kod("init") parancs a sablonnal együtt egy #kod("AGENTS.md") nevű fájlt és társait is a projektbe írja. Ezek kódoló segédprogramoknak szóló utasítások. Az alkalmazás működéséhez nem kellenek, nyugodtan olvasd el és töröld, ha nem használsz ilyet.])

== Három indítási mód

#tabla([Ugyanaz a parancs, három környezet], ([parancs], [mire jó],), (([#kod("reflex run")], [fejlesztés: azonnal frissül, részletes hibák, két kapu (3000 és 8000)],), ([#kod("reflex run --", "env preview")], [mint a fejlesztői, de kész csomagot szolgál ki],), ([#kod("reflex run --", "env prod --", "single-", "port")], [éles: tömörített csomag, egyetlen kapu],),), (49.68, 76.32,), egyben: true)

A fejlesztői mód két programot futtat: a 3000-⁠es kapun a felület kiszolgálóját, a 8000-⁠esen a Python-oldalt. Élesben egy is elég. A #kod("--", "backend-", "host 127.", "0.", "0.", "1") kapcsolót érdemes megszokni: alapból a Python-oldal minden hálózati csatolón figyel, tehát a kávézó többi vendége is eléri.

== A név csapdája

A #kod("pynecone") csomag még mindig ott van a tárban. Régi cikkek azt telepítik, és az utolsó kiadása 2023 júniusi.~#hiv(23) Ha egy leírásban #kod("import pynecone as pc") áll, csukd be: azóta szinte minden megváltozott.

#place.flush()
#biz((("2.1", [Python 3.11 kell hozzá, Node.js nem.]), ("2.2", [Az első indítás perceket vesz igénybe és több mint száz megabájtot tölt le.]), ("2.3", [Alapbeállítással a kiszolgáló minden hálózati csatolón figyel.]),), (("2.4", [Lassú hálózaton az első fordítás elhasalhat időtúllépéssel, másodszorra sikerül.]),), (("2.5", [Kell-⁠e a #kod(".web") mappát a folyamatos ellenőrzés gyorsítótárába tenni?]),))

#place.flush()
#fejezet(3, "Az első kattintás", [Egy számláló, amely mindent megmutat, ami később kell.], c: ideg)
Az első fejezetben láttad a számlálót egészben. Most szedjük szét, és tegyünk hozzá annyit, hogy hasonlítson valamire.

== Az állapot

#kodlap([Az állapot osztály.], [Ami #kod("rx.State")-ből származik, annak a mezőit a böngésző is látja.], "", false, ((0, (("k", "class "), ("t", "Szamlalo"), ("", "(rx.State):"), )), (4, (("", "    darab: "), ("t", "int "), ("", "= "), ("n", "0"), )), (4, (("", "    lepes: "), ("t", "int "), ("", "= "), ("n", "1"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "novel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".darab += "), ("t", "self"), ("", ".lepes"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "allit"), ("", "("), ("t", "self"), ("", ", mennyi: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".lepes = "), ("t", "int"), ("", "(mennyi)"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "nullaz"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".reset()"), )),), repl: true)

A mezőknek típusuk és alapértékük van. A típus nem dísz: ebből tudja a Reflex, milyen műveleteket enged meg rajtuk a felületen. A metódusok az eseménykezelők. Közönséges Python: hívhatsz bennük bármit, olvashatsz fájlt, kérdezhetsz adatbázist.

Példányt sose hozol létre. A #kod("Szamlalo()") hívás hiba, mert az állapot egy látogatóhoz tartozik, és ő még nincs itt, amikor a programot írod.

#kodlap([Az állapotot a keretrendszer példányosítja, nem te.], none, "", false, ((0, (("", "Szamlalo()"), )), (0, (("e", "▸ ReflexRuntimeError: State classes should not be instantiated directly in a Reflex app. See https://reflex.dev/docs/state/ for further information."), )),), repl: true)

== A felület

#kodlap([Az oldal függvény, amely elemekből álló fát ad vissza.], none, "", false, ((0, (("k", "def "), ("f", "lap"), ("", "() -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.center("), )), (8, (("", "        rx.vstack("), )), (12, (("", "            rx.heading("), ("s", "\"Számláló\""), ("", "),"), )), (12, (("", "            rx.text(Szamlalo.darab, size="), ("s", "\"9\""), ("", "),"), )), (12, (("", "            rx.hstack("), )), (16, (("", "                rx.button("), ("s", "\"Még\""), ("", ", on_click=Szamlalo.novel),"), )), (16, (("", "                rx.button("), ("s", "\"Elölről\""), ("", ", on_click=Szamlalo.nullaz, variant="), ("s", "\"soft\""), ("", "),"), )), (12, (("", "            ),"), )), (12, (("", "            rx.select(["), ("s", "\"1\""), ("", ", "), ("s", "\"5\""), ("", ", "), ("s", "\"10\""), ("", "], default_value="), ("s", "\"1\""), ("", ", on_change=Szamlalo.allit),"), )), (8, (("", "        ),"), )), (8, (("", "        height="), ("s", "\"100vh\""), ("", ","), )), (4, (("", "    )"), )),), repl: true)

Az elemek egymásba ágyazódnak, mint a dobozok. A #kod("vstack") egymás alá, a #kod("hstack") egymás mellé tesz. A névvel adott paraméterek tulajdonságok vagy stílusok, az #kod("on_") kezdetűek eseményre várnak.

Figyeld meg az #kod("on_", "change=", "Szamlalo.", "allit") sort. A függvényt nem hívjuk meg, csak odaadjuk, zárójel nélkül. A választó majd átadja neki, amit a látogató kiválasztott. Az érték mindig szöveg, ezért kell az #kod("int").

#kepalvo("/03_KEPEK_RENDEREK/fotok/kalapacs.jpg", 78.0mm, "3.1", [Trömner-féle reflexkalapács. Az orvos egy pontos koppintással megkérdezi, ép-⁠e az út a térdtől a gerincvelőig és vissza. A számláló gombja nekünk ugyanerre való.])

== Összerakás

#kodlap([Az alkalmazás: egy vagy több oldal, címmel.], none, "", false, ((0, (("", "app = rx.App()"), )), (0, (("", "app.add_page(lap, route="), ("s", "\"/\""), ("", ", title="), ("s", "\"Számláló\""), ("", ")"), )),), repl: true)

A #kod("reflex run") elindítja. Mielőtt azonban a böngészőben kattintanál, kattintsunk itt, a papíron.

#kodlap([Négy kattintás.], [A második esemény a lépést állítja át, a harmadik már ötösével számol.], "", false, ((0, (("", "ful = Ful()"), )), (0, (("", "ful(Szamlalo.novel)"), )), (0, (("", "ful(Szamlalo.allit("), ("s", "\"5\""), ("", "))"), )), (0, (("", "ful(Szamlalo.novel)"), )), (0, (("", "ful(Szamlalo.nullaz)"), )), (0, (("v", "▸ delta: Szamlalo {\"darab\": 1}"), )), (0, (("v", "▸ delta: Szamlalo {\"lepes\": 5}"), )), (0, (("v", "▸ delta: Szamlalo {\"darab\": 6}"), )), (0, (("v", "▸ delta: Szamlalo {\"darab\": 0, \"lepes\": 1}"), )),), repl: true)

Minden sorban csak az van, ami változott. Amikor a lépés lett öt, a #kod("darab") nem ment újra át. A #kod("reset") az összes mezőt visszaállította, ezért ott kettő ment.

== Amikor rosszul írod

#kodlap([A választó mindig számot küld szövegként.], [Egy idegen nem feltétlenül.], "", false, ((0, (("", "ful(Szamlalo.allit("), ("s", "\"sok\""), ("", "))"), )), (0, (("e", "▸ ValueError: invalid literal for int() with base 10: 'sok'"), )),), repl: true)

A kivételt a kiszolgáló naplózza, a látogató egy rövid, semmitmondó üzenetet kap, és az állapota ott marad, ahol volt. Ez így jó. A 32. fejezet megmutatja, hogyan legyen az az üzenet magyarul, a 39. pedig azt, miért kell az ilyen bemenetre számítani.

#lepesek([Próbáld ki magad], ([Írd be a fenti kódot a projekted fő fájljába, és indítsd el.], [Nyisd meg az oldalt két külön fülön, és kattints felváltva. A két szám független.], [Töltsd újra az egyiket. A szám megmarad, mert az állapot a kiszolgálón él, nem a lapon.], [Mentsd el a fájlt egy apró változtatással, és nézd, hogy a lap magától frissül.],), tol: 1)

#place.flush()
#biz((("3.1", [Az állapot osztály, a mezői típussal és alapértékkel állnak, a metódusai eseménykezelők.]), ("3.2", [A választó és a beviteli mező szöveget küld.]), ("3.3", [Az oldal újratöltése nem törli az állapotot.]),), (("3.4", [A felületet érdemes kis függvényekre bontani, már az elején.]),), (("3.5", [Meddig marad meg egy elhagyott fül állapota a kiszolgálón? A tárolótól függ, lásd a 45. fejezetet.]),))

#place.flush()
#fejezet(4, "Mi készült belőle?", [A #kod(".web") mappa a fordító műhelye. Érdemes egyszer bemenni.], c: ideg)
A Reflex nem értelmezi a felületet futás közben, hanem lefordítja. A #kod("reflex run") első dolga, hogy meghívja az összes oldalfüggvényt, és a kapott fából JavaScriptet ír a #kod(".web") mappába.~#hiv(10) Nézzük meg, mit.

#kodlap([Egy elem szövegként: ez a JavaScript kerül a fájlba.], none, "", false, ((0, (("", "rx.text("), ("s", "\"Szia!\""), ("", ", color="), ("s", "\"red\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesText,{as:\"p\",css:({ [\"color\"] : \"red\" })},\"Szia!\")"), )),), repl: true)

A #kod("jsx") hívás első tagja a React-komponens, a második a tulajdonságai, a többi a gyereke. A #kod("Radix", "Themes", "Text") onnan jön, hogy a Reflex beépített elemei egy Radix nevű készletre épülnek.~#hiv(24) A #kod("color") nem volt ismert tulajdonság, ezért stílus lett belőle, a #kod("css") alatt.

#kodlap([Állapottal együtt: a #kod("Szamlalo.", "darab") helyén a JavaScriptben is hivatkozás áll, nem érték.], none, "", false, ((0, (("k", "class "), ("t", "Szamlalo"), ("", "(rx.State):"), )), (4, (("", "    darab: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "novel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".darab += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "rx.heading(Szamlalo.darab)"), )), (0, (("v", "▸ jsx(RadixThemesHeading,{},Szamlalo.darab)"), )), (0, ()), (0, (("", "rx.button("), ("s", "\"Még\""), ("", ", on_click=Szamlalo.novel)"), )), (0, (("v", "▸ jsx(RadixThemesButton,{onClick:((_e) => (addEvents([(ReflexEvent(\"Szamlalo.novel\", ({  }), ({  })))], [_e], ({  }))))},\"Még\")"), )),), repl: true)

A gombból ez lett: ha kattintanak, tedd a sorba a #kod("novel") nevű eseményt. A függvény teste sehol sincs. A böngésző nem kapja meg, nem is látja, csak a nevét ismeri.

== A teljes név

A könyv a kereteiben rövidíti az állapotok nevét. Itt az egyetlen hely, ahol nem.

#kodlap([A változó neve a JavaScriptben: a szülő állapot, a modul, az osztály és a mező, összefűzve.], none, "", false, ((0, (("t", "print"), ("", "("), ("t", "str"), ("", "(Szamlalo.darab))"), )), (0, (("v", "▸ reflex___state____state__bolt___bolt____szamlalo.darab_rx_state_"), )),), repl: true)

Három aláhúzás áll a modulnév pontja helyén, négy a modul és az osztály között, kettő a szülő és a gyerek állapot között. A végén az #kod("_rx_state_") jelzi, hogy ez állapotból való mező. Azért ilyen hosszú, hogy két modul azonos nevű osztálya ne keveredjen össze. Ha a böngésző fejlesztői eszközében ilyet látsz, így olvasd: alulról fölfelé, a mező felől.

== Mi hol van?

#tabla([A #kod(".web") mappa fontosabb fájljai], ([hol], [mi],), (([#kod(".web/", "app/", "routes/")], [oldalanként egy fájl],), ([#kod(".web/", "utils/", "context.", "jsx")], [az állapotok kezdőértéke és a sémájuk lenyomata],), ([#kod(".web/", "utils/", "state.", "js")], [a böngészőoldali fél: kapcsolat, sor, deltaösszefésülés],), ([#kod(".web/env.json")], [hova kapcsolódjon a böngésző],), ([#kod(".web/", "build/", "client/")], [az éles csomag, ezt kapja a látogató],),), (45.58, 80.42,), egyben: true)

A #kod("context.jsx") azért fontos, mert benne van minden állapot minden látható mezőjének kezdőértéke, akkor is, ha egyik oldal sem mutatja. Aki megnyitja a lapodat, elolvashatja.

Az #kod("env.json") egy meglepetést rejt. A kiszolgáló címe és kapuja fordításkor sül bele.

#kodlap([Az éles csomaghoz készült #kod("env.json") eleje.], [Ha másik kapun indítod, újra kell fordítani.], "", false, ((0, (("", "{"), )), (2, (("k", "  \"PING\""), ("", ": "), ("s", "\"http://localhost:8411/ping\""), ("", ","), )), (2, (("k", "  \"EVENT\""), ("", ": "), ("s", "\"ws://localhost:8411/_event\""), ("", ","), )), (2, (("k", "  \"UPLOAD\""), ("", ": "), ("s", "\"http://localhost:8411/_upload\""), ("", ","), )), (2, (("k", "  \"TRANSPORT\""), ("", ": "), ("s", "\"websocket\""), )), (0, (("", "}"), )),))

A #kod("localhost") helyére a böngésző azt a nevet teszi, amelyen az oldalt megnyitották, a kaput viszont megtartja. Ha az oldal #kod("https"), a kaput is elhagyja, mert feltételezi, hogy a 443-⁠as mögött egy közvetítő szétosztja a forgalmat. Aki 3000-⁠es kapun fordít, és 8080-⁠ason szolgál ki, annak a lapja megjelenik, de egyetlen gomb se működik rajta. Ez az éles indulás leggyakoribb hibája, a 44. fejezet visszatér rá.

#kep("/02_ILLUSZTRACIOK/muhely.svg", 126.0mm, "4.1", [A fordítás útja: a Python-függvény egyszer lefut, fa lesz belőle, a fából JavaScript, abból tömörített csomag. Az állapotosztály a másik ágon marad.])

== Mikor fordul újra?

Fejlesztés közben minden mentéskor. A Reflex csak a megváltozott oldalak fájlját írja újra, a többit a Vite nevű csomagoló intézi a böngészőben.~#hiv(44) Egy húszlapos programnál ez a másodperc töredéke. Az éles csomag a #kod("reflex run --", "env prod") vagy a #kod("reflex export") parancsnál készül el, és addig változatlan marad, amíg újra nem futtatod.

#doboz([Ne nyúlj bele], [A #kod(".web") tartalmát a következő fordítás fölülírja. Ha valamit csak JavaScriptben tudsz megoldani, arra két hely van: az #kod("assets") mappa kész fájloknak, és a saját React-darab, amelyről a 16. fejezet szól.])

#place.flush()
#biz((("4.1", [Az oldalfüggvényekből JavaScript készül, az eseménykezelők törzse a kiszolgálón marad.]), ("4.2", [A látható mezők kezdőértéke a letöltött csomagban van.]), ("4.3", [A kiszolgáló címe és kapuja fordításkor kerül a csomagba.]),), (("4.4", [A keletkezett kód olvasása ritkán kell, de hibakereséskor sokat segít.]),), (("4.5", [Meddig marad a belső név ilyen formájú? Semmi sem ígéri, ezért ne építs rá.]),))

#place.flush()
#fejezet(5, "Két idő", [Az oldalad függvénye egyszer fut le. A látogatód akkor még meg sem született.], c: ideg)
A Reflex kezdőinek egy hiba szinte biztosan jut. Írnak egy #kod("if") sort a felületbe, és vagy hibaüzenetet kapnak, vagy, ami rosszabb, semmit. Az oka mindig ugyanaz: két különböző időben fut a kódjuk, és nem tudják, éppen melyikben vannak.

#strong[Fordítási idő.] Elindítod a programot. A Reflex meghívja az oldalfüggvényeket, egyszer, és JavaScriptet készít belőlük. Látogató nincs. Állapot sincs, csak a terve.

#strong[Futási idő.] Megnyitják az oldalt, kattintanak. Az eseménykezelők futnak, és valódi értékekkel dolgoznak.

#kodlap([A #kod("print") az oldalfüggvényben egyszer szól, fordításkor.], [A kezelőben minden kattintásnál.], "", false, ((0, (("k", "class "), ("t", "Lampa"), ("", "(rx.State):"), )), (4, (("", "    eg: "), ("t", "bool "), ("", "= "), ("n", "False"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "kapcsol"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".eg = "), ("k", "not "), ("t", "self"), ("", ".eg"), )), (8, (("t", "        print"), ("", "("), ("s", "\"kattintás, most:\""), ("", ", "), ("t", "self"), ("", ".eg)"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "lap"), ("", "():"), )), (4, (("t", "    print"), ("", "("), ("s", "\"fordítás, a változó:\""), ("", ", "), ("t", "type"), ("", "(Lampa.eg)."), ("l", "__name__"), ("", ")"), )), (4, (("k", "    return "), ("", "rx.button("), ("s", "\"Kapcsoló\""), ("", ", on_click=Lampa.kapcsol)"), )), (0, ()), (0, ()), (0, (("", "gomb = lap()"), )), (0, (("v", "▸ fordítás, a változó: BooleanCastedVar"), )), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Lampa.kapcsol)"), )), (0, (("", "ful(Lampa.kapcsol)"), )), (0, (("v", "▸ kattintás, most: True"), )), (0, (("v", "▸ delta: Lampa {\"eg\": true}"), )), (0, (("v", "▸ kattintás, most: False"), )), (0, (("v", "▸ delta: Lampa {\"eg\": false}"), )),), repl: true)

A kezelőben a #kod("self.eg") igaz vagy hamis. Az oldalfüggvényben a #kod("Lampa.eg") egyik sem, hanem egy #emph[változó]: ígéret arra, hogy majd a böngészőben lesz ott valami. Az első önmagában érték, a második egy darab leendő JavaScript.

== Amit nem lehet

#kodlap([Az #kod("if") fordításkor dőlne el, amikor még nincs mit eldönteni.], [A Reflex megállít, és megmondja, mi kell helyette.], "", false, ((0, (("s", "\"ég\" "), ("k", "if "), ("", "Lampa.eg "), ("k", "else "), ("s", "\"nem ég\""), )), (0, (("e", "▸ VarTypeError: Cannot convert Var 'Lampa.eg' to bool for use with `if`, `and`, `or`, and `not`. Instead use `rx.cond` and bitwise operators `&` (and), `|` (or), `~` (invert)."), )),), repl: true)

#kodlap([Ugyanez a baj a #kod("not"), az #kod("and") és az #kod("or") szóval, a hosszal és a ciklussal.], none, "", false, ((0, (("k", "class "), ("t", "Bevasarlas"), ("", "(rx.State):"), )), (4, (("", "    lista: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = ["), ("s", "\"tej\""), ("", ", "), ("s", "\"kenyér\""), ("", "]"), )), (0, ()), (0, ()), (0, (("k", "not "), ("", "Lampa.eg"), )), (0, (("e", "▸ VarTypeError: Cannot convert Var 'Lampa.eg' to bool for use with `if`, `and`, `or`, and `not`. Instead use `rx.cond` and bitwise operators `&` (and), `|` (or), `~` (invert)."), )), (0, ()), (0, (("t", "len"), ("", "(Bevasarlas.lista)"), )), (0, (("e", "▸ TypeError: object of type 'ArrayCastedVar' has no len()"), )), (0, ()), (0, (("", "[rx.text(x) "), ("k", "for "), ("", "x "), ("k", "in "), ("", "Bevasarlas.lista]"), )), (0, (("e", "▸ VarTypeError: Cannot iterate over Var 'Bevasarlas.lista'. Instead use `rx.foreach`."), )), (0, ()), (0, (("s", "\"tej\" "), ("k", "in "), ("", "Bevasarlas.lista"), )), (0, (("e", "▸ VarTypeError: 'in' operator not supported for Var types, use Var.contains() instead."), )),), repl: true)

Mindegyik hibának van párja, amely működik, mert nem most dönt, hanem leírja a döntést.

#tabla([Python-szokás és ami helyette kell], ([ehelyett], [ezt],), (([#kod("a if felt else b")], [#kod("rx.", "cond(felt, a, b)")],), ([#kod("not x"), #kod("x and y"), #kod("x or y")], [#kod("~x"), #kod("x & y"), #kod("x | y")],), ([#kod("len(lista)")], [#kod("lista.", "length()")],), ([#kod("for x in lista")], [#kod("rx.", "foreach(lista, fuggveny)")],), ([#kod("x in lista")], [#kod("lista.", "contains(x)")],), ([#kod("match ertek:")], [#kod("rx.", "match(ertek, …)")],),), (57.54, 68.46,), egyben: true)

#kodlap([A jó alakokból JavaScript lesz, amely a böngészőben dönt.], none, "", false, ((0, (("", "rx.cond(Lampa.eg, "), ("s", "\"ég\""), ("", ", "), ("s", "\"nem ég\""), ("", ")"), )), (0, (("v", "▸ (Lampa.eg ? \"ég\" : \"nem ég\")"), )), (0, ()), (0, (("", "~Lampa.eg"), )), (0, (("v", "▸ !(Lampa.eg)"), )), (0, ()), (0, (("", "Bevasarlas.lista.length()"), )), (0, (("v", "▸ Bevasarlas.lista.length"), )), (0, ()), (0, (("", "Bevasarlas.lista.contains("), ("s", "\"tej\""), ("", ")"), )), (0, (("v", "▸ Bevasarlas.lista.includes(\"tej\")"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/ketido.svg", 126.0mm, "5.1", [Balra a fordítás, jobbra a futás. A vonalon csak leírás megy át: ami balra érték volt, az a JavaScriptben állandó lett.])

== Amit lehet, de nem azt jelenti

A veszélyesebb hibák nem szólnak. A fordításkor kiszámolt érték ugyanis bekerül az oldalba, és ott marad.

#kodlap([Pontos idő helyett az utolsó fordítás ideje.], [Nincs hibaüzenet.], "", false, ((0, (("k", "import "), ("", "datetime"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "fejlec"), ("", "():"), )), (4, (("k", "    return "), ("", "rx.text("), ("s", "\"Ma van: \""), ("", ", "), ("t", "str"), ("", "(datetime.date("), ("n", "2026"), ("", ", "), ("n", "12"), ("", ", "), ("n", "29"), ("", ")))"), )), (0, ()), (0, ()), (0, (("", "fejlec()"), )), (0, (("v", "▸ jsx(RadixThemesText,{as:\"p\"},\"Ma van: \",\"2026-12-29\")"), )),), repl: true)

Ha a dátum helyén #kod("date.today()") áll, a program az indítás napját mutatja hetekig. Ugyanez a baj a véletlenszámmal, a fájlból olvasott listával, az adatbázis tartalmával. Mindegyiket egyszer olvassa be, és mindenkinek ugyanazt adja.

Néha pont ez kell. Egy menü vagy egy sosem változó táblázat fordításkor is készülhet, Python-ciklussal, és semmibe sem kerül.

#kodlap([Python-lista, Python-ciklus: fordításkor kibomlik, három külön elem lesz belőle.], none, "", false, ((0, (("", "rx.hstack(*[rx.badge(n) "), ("k", "for "), ("", "n "), ("k", "in "), ("", "("), ("s", "\"tyúk\""), ("", ", "), ("s", "\"kacsa\""), ("", ", "), ("s", "\"liba\""), ("", ")])"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"row\","), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesBadge,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "\"tyúk\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesBadge,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "\"kacsa\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesBadge,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "\"liba\"))"), )),), repl: true)

A kérdés tehát mindig ez: #emph[mikor derül ki az érték?] Ha már most tudod, maradj Pythonnál. Ha csak a látogatónál, változó kell és Reflex-művelet.

#tevhit(1, [„A Reflexben a felületet is Pythonban írom, tehát minden Python-utasítás működik benne.”], [A felületet Pythonnal #emph[írod le]. Ami az állapottól függ, azt a Reflex saját szavaival kell mondani, mert abból JavaScript lesz.])

#place.flush()
#biz((("5.1", [Az oldalfüggvény fordításkor fut, egyszer.]), ("5.2", [Az eseménykezelő futáskor, minden eseménynél.]), ("5.3", [Az állapot változóján nem működik az #kod("if"), a #kod("not"), a #kod("len"), az #kod("in") és a #kod("for"), a Reflex ezekre hibát ad.]),), (("5.4", [A legtöbb kezdő hiba ebből a két időből ered.]),), (("5.5", [Lesz-⁠e egyszer a Pythonban olyan mód, amely az #kod("if") szót is lefordíthatóvá teszi?]),))

#place.flush()
#fejezet(6, "A dróton", [Egy kattintás kétszáz bájt oda, száz vissza.], c: ideg)
A böngésző és a kiszolgáló között a Reflexben nem kérések és válaszok járnak, hanem egyetlen nyitott vonalon üzenetek. Aki egyszer megnézte őket, annak a keretrendszer fele megvilágosodik. Az alábbi üzenetek egy futó számláló és egy nyers ügyfélprogram beszélgetéséből valók.

== A bemutatkozás

A böngésző először megkapja az oldalt, közönséges HTML-ként, aztán a JavaScriptet. A szöveg már ekkor látszik, a kezdőértékekkel. Gombnyomásra még nem felel.

Ezután a program munkamenetet kér.

#kodlap([Válasz a #kod("/_", "reflex/", "session") címről.], [Hét nap a másodpercekben 604 800. A titok nem itt van, hanem a sütiben.], "", false, ((0, (("", "{"), )), (2, (("k", "  \"token_type\""), ("", ": "), ("s", "\"cookie\""), ("", ","), )), (2, (("k", "  \"expires_in\""), ("", ": "), ("n", "604800"), ("", ","), )), (2, (("k", "  \"refresh_in\""), ("", ": "), ("n", "302400.0"), ("", ","), )), (2, (("k", "  \"client_token\""), ("", ": "), ("s", "\"8a120f4a835e…6ae0da64f5c4…\""), )), (0, (("", "}"), )),))

A #kod("client_token") a fül azonosítója. Ez alapján találja meg a kiszolgáló, melyik állapot tartozik hozzá. A mellé küldött süti azt igazolja, hogy ez a böngésző jogosult erre az azonosítóra. A kettő együtt kell: aki csak az egyiket ismeri, az nem jut be más lapjára. A 41. fejezet szedi szét.

Ezután megnyílik a vonal a #kod("/_event") címen, és a böngésző elküldi az első eseményt: #emph[betöltöttem]. A kiszolgáló válaszul elküldi, amit a fül állapotából a lapnak tudnia kell.

== Egy kattintás

#kodlap([Oda: melyik esemény, milyen adattal, melyik oldalról.], none, "", false, ((0, (("", "{"), )), (2, (("k", "  \"name\""), ("", ": "), ("s", "\"reflex___state____state.szamlalo___szamlalo____szamlalo.novel\""), ("", ","), )), (2, (("k", "  \"payload\""), ("", ": {},"), )), (2, (("k", "  \"router_data\""), ("", ": {"), ("k", "\"pathname\""), ("", ": "), ("s", "\"/\""), ("", ", "), ("k", "\"query\""), ("", ": {}, "), ("k", "\"asPath\""), ("", ": "), ("s", "\"/\""), ("", "}"), )), (0, (("", "}"), )),))

#kodlap([Vissza: a delta.], [Állapotonként csak a megváltozott mezők.], "", false, ((0, (("", "{"), )), (2, (("k", "  \"delta\""), ("", ": {"), )), (4, (("k", "    \"reflex___state____state.szamlalo___szamlalo____szamlalo\""), ("", ": {"), )), (6, (("k", "      \"darab_rx_state_\""), ("", ": "), ("n", "1"), )), (4, (("", "    }"), )), (2, (("", "  }"), )), (0, (("", "}"), )),))

Ennyi az egész. Nem HTML jön vissza, hanem adat. A böngésző beírja a maga példányába, a React pedig kiszámolja, a képernyő mely részén kell átírni valamit.

#kep("/02_ILLUSZTRACIOK/drot.svg", 126.0mm, "6.1", [Egy lap élete a dróton: HTML, munkamenet, vonal, betöltés, aztán kattintásonként egy esemény és egy delta.])

#kep("/03_KEPEK_RENDEREK/fotok/axon.jpg", 85.3mm, "6.2", [A tintahal óriás idegrostja egy tálkában. Olyan vastag, hogy mérőszálat lehet belevezetni, ezért a huszadik század kutatói ezen mérték ki, hogyan halad a jel egy élő dróton.])

== Sorban, egyenként

A kiszolgáló egy fül eseményeit egymás után dolgozza föl. Amíg az első fut, a második vár. Ez jó hír: a kezelőid nem futnak bele egymásba, nem kell zárakkal bajlódnod. A rossz fele, hogy egy háromperces kezelő három percre megállítja az egész fület.

#kodlap([Három gyors kattintás: a #kod("lassu") alatt érkező események kivárják a sorukat.], none, "", false, ((0, (("k", "import "), ("", "asyncio"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Sor"), ("", "(rx.State):"), )), (4, (("", "    naplo: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = []"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "lassu"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("k", "        await "), ("", "asyncio.sleep("), ("n", "0.1"), ("", ")"), )), (8, (("t", "        self"), ("", ".naplo.append("), ("s", "\"lassú\""), ("", ")"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "gyors"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".naplo.append("), ("s", "\"gyors\""), ("", ")"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Sor.lassu, Sor.gyors, Sor.gyors)"), )), (0, (("v", "▸ delta: Sor {\"naplo\": [\"lassú\"]}"), )), (0, (("v", "▸ delta: Sor {\"naplo\": [\"lassú\", \"gyors\"]}"), )), (0, (("v", "▸ delta: Sor {\"naplo\": [\"lassú\", \"gyors\", \"gyors\"]}"), )),), repl: true)

A 26. fejezet megmutatja, hogyan szólhat közben egy hosszú kezelő, a 27. pedig azt, hogyan engedje el a zárat.

== A láthatatlan fül

A könyv mérései közben kiderült valami, amiről a leírás hallgat. A böngésző háttérben nyitott füle betöltődött, de nem kapcsolódott. A magyarázat a #kod("state.js") fájlban van: a program csak akkor nyit vonalat, ha a lap látható. Aki tíz fület nyit meg egyszerre, az nem tíz kapcsolatot jelent, csak azt az egyet, amelyet néz. A többi akkor kapcsolódik, amikor rákattint.

Ez takarékos, de számolj vele. Ha egy háttérfeladatot az oldal betöltése indít, a háttérben nyitott fülön nem indul el.

== Ha megszakad

Az alagútban elveszett kapcsolatot a böngésző magától újraépíti, és ugyanazzal az azonosítóval jelentkezik be. A kiszolgáló állapota közben megmaradt, a lap onnan folytatja. Kivéve, ha a kiszolgálót közben újraindították, és az állapotot csak a memóriájában tartotta. Alapbeállításban lemezre is ír, ezért egy fejlesztői újraindítás nem viszi el.~#hiv(26)

#doboz([Nézd meg te is], [Nyisd meg a böngésző fejlesztői eszközét, azon belül a Hálózat lapot, és szűrj a WS szóra. Az #kod("_event") sorra kattintva az Üzenetek alatt ott fut minden, amit ebben a fejezetben láttál.])

#place.flush()
#biz((("6.1", [Egy kattintás egy üzenet oda és legalább egy vissza.]), ("6.2", [A vissza irányban csak a megváltozott mezők mennek, HTML soha.]), ("6.3", [Egy fül eseményeit a kiszolgáló sorban dolgozza föl.]), ("6.4", [A nem látható fül nem nyit kapcsolatot.]),), (("6.5", [A néhány száz bájtos forgalom a legtöbb programnál elhanyagolható a képek mellett.]),), (("6.6", [Jobb volna-⁠e nagy listáknál csak a változott elemet küldeni? A 23. fejezet megméri, mibe kerül.]),))

#place.flush()
#fejezet(7, "Az Ügyelet", [Egy ház, öt ember, hatvan bejelentés. Ezen a programon tanulunk.], c: ideg)
A számláló jó arra, hogy lásd a szerkezetet, de nem fáj benne semmi. Ezért a könyv végigvisz egy nagyobb programon is. A neve Ügyelet, és egy társasház hibabejelentője.

A lakó fölnyitja a lapot, és beírja, hogy megállt a lift. Az ügyeletes a táblán látja, megnyomja az #emph[Átveszem] gombot, és ettől a pillanattól mindenki másnál is az ő neve áll a sor végén. Újratöltés nélkül.

#kep("/03_KEPEK_RENDEREK/fotok/kapcsolotabla.jpg", 126mm, "7.1", [Kézi telefonközpont kezelőkkel. Aki bekapcsolta a zsinórt, az vitte a hívást, és a többiek látták, hogy a vonal foglalt. Az Ügyelet táblája ugyanezt tudja.], vag: 81.0mm)

Azért éppen ez a feladat, mert minden kérdés előjön benne. Ki nézheti, ki módosíthatja? Mi történik, ha ketten egyszerre nyúlnak ugyanazért? Mit kezdünk egy feltöltött fájllal, amely nem kép? Hogyan készül egy hosszú kimutatás úgy, hogy közben a lap él?

== A felépítés

#kodlap([A könyvtárszerkezet.], [Három réteg: adat, állapot, lap.], "", false, ((0, (("", "ugyelet/"), )), (0, (("", "├── rxconfig.py"), )), (0, (("", "├── ugyelet/"), )), (0, (("", "│   ├── ugyelet.py          az `app`: oldalak, hibakezelő"), )), (0, (("", "│   ├── felulet.py          végpontok gépeknek"), )), (0, (("", "│   ├── adat/               adatbázis, jelszó, képek; Reflex nélkül"), )), (0, (("", "│   ├── allapot/            állapotosztályok és események"), )), (0, (("", "│   ├── lapok/              oldalanként egy fájl"), )), (0, (("", "│   └── elemek/             fejléc, jelvény, saját React-darab"), )), (0, (("", "├── alembic/                a séma változásai"), )), (0, (("", "├── proba/                  próbák"), )), (0, (("", "└── uzem/                   nginx, systemd, környezet"), )),))

#kep("/02_ILLUSZTRACIOK/retegek.svg", 126.0mm, "7.2", [A három réteg. A lap az állapotot ismeri, az állapot az adatréteget. Visszafelé senki nem nyúl.])

A lényeg a nyilak iránya. Az #kod("adat") mappa fájljaiban egyetlen #kod("import reflex") sincs a kapcsolat beállításán kívül. Sima függvények, amelyek adatot kérnek és adnak. Ezeket böngésző, sőt Reflex nélkül is ki lehet próbálni. Az #kod("allapot") rövid: ellenőrzi, ki kér és mit, aztán hívja az adatréteget. A #kod("lapok") mappában nincs döntés, csak kép.

Ez nem szabály, a Reflex mindent megenged egyetlen fájlban is. Kétszáz sorig az a jobb. Az Ügyelet kilencszáz körül van.

#kodlap([Az #kod("app") összeállítása.], [Öt oldal, és egy hibakezelő, amelyről a 32. fejezet szól.], "ugyelet/ugyelet/ugyelet.py", false, ((0, (("", "app = rx.App("), )), (4, (("", "    backend_exception_handler=hibara,"), )), (4, (("", "    api_transformer=nyilvanos,"), )), (4, (("", "    html_lang="), ("s", "\"hu\""), ("", ","), )), (0, (("", ")"), )), (0, (("", "app.add_page(tabla, route="), ("s", "\"/\""), ("", ", title="), ("s", "\"Ügyelet\""), ("", ", description="), ("s", "\"Hibák és teendők a házban.\""), ("", ", on_load=Belepes.megnez)"), )), (0, (("", "app.add_page(bejelentes, route="), ("s", "\"/bejelentes\""), ("", ", title="), ("s", "\"Bejelentés | Ügyelet\""), ("", ", on_load=Belepes.megnez)"), )), (0, (("", "app.add_page(eset, route="), ("s", "\"/eset/[szam]\""), ("", ", title="), ("s", "\"Eset | Ügyelet\""), ("", ", on_load=[Belepes.megnez, EsetLap.betolt])"), )), (0, (("", "app.add_page(szamok, route="), ("s", "\"/szamok\""), ("", ", title="), ("s", "\"Számok | Ügyelet\""), ("", ", on_load=[Belepes.megnez, Szamok.betolt])"), )), (0, (("", "app.add_page(belepes, route="), ("s", "\"/belepes\""), ("", ", title="), ("s", "\"Belépés | Ügyelet\""), ("", ")"), )),), repl: true)

== Az adatok

#kep("/02_ILLUSZTRACIOK/tablak.svg", 126.0mm, "7.3", [A négy fő tábla. Egy esetnek lehet bejelentője, felelőse és sok bejegyzése, egy embernek több belépőjegye.])

A mintaadat kitalált, és mindig ugyanaz, ezért a könyv számai nálad is kijönnek.

#kodlap([Feltöltés, aztán egy kérdés a program gépi végpontjának.], [A 38. fejezet írja meg.], "", true, ((0, (("k", "$ python -m ugyelet.adat.minta"), )), (0, (("", "60 eset"), )), (0, (("k", "$ curl -s localhost:8000/helyzet"), )), (0, (("", "{\"nyitott\":28,\"varo_surgos\":6}"), )),))

== Az öt lap

#kep("/03_KEPEK_RENDEREK/kesz/ugyelet_tabla.jpg", 112mm, "7.4", [Az Ügyelet kezdőlapja a böngészőben, belépett ügyeletessel. Alul az olvasható, hányan nézik most a táblát.])

#tabla([Melyik lapon mit tanulunk?], ([lap], [ami érdekes rajta], [fejezet],), (([a tábla], [élő frissítés, keresés, lapozás], [12, 13, 29, 31],), ([új bejelentés], [űrlap, ellenőrzés, fénykép], [15, 37],), ([egy eset], [cím a paraméterben, bejegyzések], [30, 34],), ([számok], [grafikon, háttérben készülő táblázat], [27],), ([belépés], [jelszó, belépőjegy, szerepek], [36, 40],),), (30.46, 63.42, 32.13,), egyben: true)

#lepesek([Indítsd el], ([Másold ki a könyv #kod("06_PELDAK") mappájából az #kod("ugyelet") és a #kod("probapad") mappát egymás mellé.], [Telepítsd: #kod("pip install -", "r requirements.", "txt").], [Készítsd el a táblákat, és töltsd föl adattal: #kod("reflex db migrate"), aztán #kod("python -", "m ugyelet.", "adat.", "minta").], [Indítsd: #kod("reflex run"), és nyisd meg a #kod("http://", "localhost:", "3000") címet.], [Lépj be az #kod("akos@ugyelet.", "example") címmel, a jelszó #kod("bodza-1968"). Egy másik böngészőben legyél #kod("emese@ugyelet.", "example"), és figyeld, mi történik nála, amikor Ákos átvesz egy esetet.],), tol: 1)

#place.flush()
#biz((("7.1", [Az Ügyelet adatrétege nem hivatkozik a Reflexre, csak a kapcsolat címét kéri tőle.]), ("7.2", [A program próbákkal és böngészőben is ki van próbálva.]),), (("7.3", [Ez a hármas tagolás a legtöbb Reflex-programnak jót tesz, ha túlnő egy fájlon.]),), (("7.4", [Kell-⁠e a lap és az állapot közé még egy réteg? Ekkora programnál nincs rá ok.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Második rész], [A bőr], 2, piros, ((8, [Elemek]), (9, [Elrendezés]), (10, [Stílus]), (11, [Téma és sötét mód]), (12, [Ha és egyébként]), (13, [Listák]), (14, [Kis és nagy képernyő]), (15, [Beviteli mezők]), (16, [Saját React-darab]), (17, [Saját elemek]),))

#fejezet(8, "Elemek", [Minden, amit a képernyőn látsz, egy függvényhívás eredménye.], c: piros)
A felület fából áll. A fa minden csomópontja egy elem, a Reflex szavával komponens. Az elemet függvény készíti: a helyben álló paraméterei a gyerekei, a névvel adottak a tulajdonságai.

#kodlap([Gyerekek elöl, tulajdonságok hátul.], [A gyerek lehet szöveg, szám, másik elem vagy állapotváltozó.], "", false, ((0, (("", "rx.box("), )), (4, (("", "    rx.heading("), ("s", "\"Lift\""), ("", ", size="), ("s", "\"4\""), ("", "),"), )), (4, (("s", "    \"Megállt a harmadikon.\""), ("", ","), )), (4, (("t", "    id"), ("", "="), ("s", "\"eset\""), ("", ","), )), (0, (("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesBox,"), ("v", ""), ("v", "{id:\"eset\","), ("v", ""), ("v", "ref:ref_eset},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesHeading,"), ("v", ""), ("v", "{size:\"4\"},"), ("v", ""), ("v", "\"Lift\"),"), ("v", ""), ("v", "\"Megállt a harmadikon."), ("v", ""), ("v", "\")"), )),), repl: true)

A sorrend kötött: a Python nem enged névtelen paramétert a névvel adott után. Aki HTML-ből jön, annak ez fordítva van, mint megszokta, de egy nap alatt átáll a szem.

== Két készlet

A Reflex elemei két nagy csoportba tartoznak.

#strong[A kész elemek] (#kod("rx.button"), #kod("rx.card"), #kod("rx.table")) a Radix Themes készletből jönnek.~#hiv(24) Szépek, sötét módjuk is van, billentyűzettel kezelhetők, és közös a színük meg a lekerekítésük.

#strong[A nyers elemek] (#kod("rx.el.button"), #kod("rx.el.div")) pontosan a HTML-címkék. Semmilyen stílusuk nincs.

#kodlap([Ugyanaz a gomb a két készletből.], [Az első Radix-komponens, a második puszta címke.], "", false, ((0, (("", "rx.button("), ("s", "\"Átveszem\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesButton,{},\"Átveszem\")"), )), (0, ()), (0, (("", "rx.el.button("), ("s", "\"Átveszem\""), ("", ")"), )), (0, (("v", "▸ jsx(\"button\",{},\"Átveszem\")"), )),), repl: true)

#tabla([Melyiket mikor?], ([helyzet], [készlet],), (([belső eszköz, gyorsan kell], [kész elemek],), ([megvan a dizájn, pontosan ezt kérik], [nyers elemek és saját stílus],), ([címke, amely a kész készletben nincs (#kod("main"), #kod("label"))], [nyers elem a kész közé keverve],),), (74.46, 51.54,), egyben: true)

A kettő gond nélkül keverhető. Az Ügyelet gombjai készek, de a lap törzse #kod("rx.el.main"), az űrlap felirata pedig #kod("rx.el.label"), mert a felolvasóprogramnak ez a két címke jelentést hordoz.

== Tulajdonság vagy stílus?

A kész elemeknek vannak saját tulajdonságaik: #kod("size"), #kod("variant"), #kod("color_scheme"). Amit az elem nem ismer, az stílus lesz.

#kodlap([A #kod("variant") a gomb tulajdonsága, a #kod("margin_top") nem.], [Az utóbbi a #kod("css") alá kerül.], "", false, ((0, (("", "rx.button("), ("s", "\"Kész\""), ("", ", variant="), ("s", "\"soft\""), ("", ", margin_top="), ("s", "\"1em\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesButton,{css:({ [\"marginTop\"] : \"1em\" }),variant:\"soft\"},\"Kész\")"), )),), repl: true)

Ez kényelmes, és van egy ára. Az elírt tulajdonságból is stílus lesz, hibaüzenet nélkül. Ha egy beállítás „nem csinál semmit”, először a nevét nézd meg.

#kodlap([Elírás:], [#kod("varient"). A gomb megjelenik, csak nem úgy, ahogy szeretted volna.], "", false, ((0, (("", "rx.button("), ("s", "\"Kész\""), ("", ", varient="), ("s", "\"soft\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesButton,{css:({ [\"varient\"] : \"soft\" })},\"Kész\")"), )),), repl: true)

A rossz #emph[értékre] viszont szól, mert azt ismeri.

#kodlap([A megengedett értékeket a hibaüzenet fölsorolja.], none, "", false, ((0, (("", "rx.button("), ("s", "\"Kész\""), ("", ", variant="), ("s", "\"puha\""), ("", ")"), )), (0, (("e", "▸ TypeError: Invalid var passed for prop Button.variant, expected type typing.Literal['classic', 'solid', 'soft', 'surface', 'outline', 'ghost'], got value 'puha' of type <class 'str'>."), )),), repl: true)

== Ikonok, képek, hivatkozások

#kodlap([Az ikon neve a Lucide készletből való.], [A kép az #kod("assets") mappából jön, elöl perjellel.], "", false, ((0, (("", "rx.icon("), ("s", "\"bell\""), ("", ", size="), ("n", "18"), ("", ")"), )), (0, (("v", "▸ jsx(LucideBell,{size:18},)"), )), (0, ()), (0, (("", "rx.image(src="), ("s", "\"/haz.jpg\""), ("", ", alt="), ("s", "\"A ház az utca felől\""), ("", ", width="), ("s", "\"320px\""), ("", ")"), )), (0, (("v", "▸ jsx(\"img\",{alt:\"A ház az utca felől\",css:({ [\"width\"] : \"320px\" }),src:\"/haz.jpg\"},)"), )), (0, ()), (0, (("", "rx.link("), ("s", "\"Bejelentés\""), ("", ", href="), ("s", "\"/bejelentes\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesLink,{asChild:true,css:({ [\"&:hover\"] : ({ [\"color\"] : \"var(--accent-8)\" }) })},jsx(ReactRouterLink,{to:\"/bejelentes\"},\"Bejelentés\"))"), )),), repl: true)

Az #kod("alt") szöveget sose hagyd el. Akinek a képernyőt felolvassák, annak ez a kép. A díszítő képhez üres szöveg jár: #kod("alt=\"\"").

A belső hivatkozás nem tölti újra az oldalt, csak kicseréli a tartalmát. Az #kod("is_", "external=", "True") új lapon nyit, ezt külső címeknél használd.

== Hogyan találd meg, ami kell?

A Reflexben több mint kétszáz elem van. Nem kell fejben tartani. A leírás #emph[Library] fejezete csoportonként mutatja őket, élő példával.~#hiv(26) A Python is segít: a #kod("help(rx.", "button.", "create)") kiírja a tulajdonságokat, a típusellenőrző pedig gépelés közben szól.

#kep("/02_ILLUSZTRACIOK/fa.svg", 126.0mm, "8.1", [Az Ügyelet kezdőlapjának fája, egyszerűsítve. Balra a kód behúzása, jobbra ugyanaz a képernyőn.])

#place.flush()
#biz((("8.1", [A gyerekek névtelen, a tulajdonságok névvel adott paraméterek.]), ("8.2", [Amit az elem nem ismer, abból stílus lesz, figyelmeztetés nélkül.]), ("8.3", [A rossz értékre hibát ad.]),), (("8.4", [A kész elemekkel hamarabb jutsz használható felülethez, a nyersekkel pontosabbhoz.]),), (("8.5", [Szóljon-⁠e a Reflex az ismeretlen tulajdonságnévre? Ma nem teszi.]),))

#place.flush()
#fejezet(9, "Elrendezés", [Négy doboz elég: egymás alá, egymás mellé, rácsba, középre.], c: piros)
A webes elrendezés sokáig fájdalmas volt. Ma a böngésző két beépített rendszert ismer, a rugalmas dobozt és a rácsot, és a Reflex mindkettőhöz ad kényelmes nevet.~#hiv(9)

#tabla([Az elrendezés elemei], ([elem], [mit csinál],), (([#kod("rx.vstack")], [egymás alá, balra igazítva],), ([#kod("rx.hstack")], [egymás mellé],), ([#kod("rx.flex")], [a kettő közös őse, minden beállítással],), ([#kod("rx.grid")], [oszlopok és sorok],), ([#kod("rx.center")], [a közepére tesz],), ([#kod("rx.spacer")], [kitölti a maradék helyet],), ([#kod("rx.container")], [a lap közepén tartott, korlátozott szélesség],), ([#kod("rx.box")], [semmi, csak egy doboz],),), (35.51, 90.49,), egyben: true)

#kep("/02_ILLUSZTRACIOK/dobozok.svg", 126.0mm, "9.1", [Ugyanaz a négy elem négy elrendezésben. A szaggatott vonal a köz, amelyet a #kod("spacing") állít.])

#kodlap([A #kod("vstack") is #kod("Flex"): az iránya oszlop, a köze hármas.], none, "", false, ((0, (("", "rx.vstack("), ("s", "\"egy\""), ("", ", "), ("s", "\"kettő\""), ("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"column\","), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "\"egy\","), ("v", ""), ("v", "\"kettő\")"), )), (0, ()), (0, (("", "rx.flex("), ("s", "\"egy\""), ("", ", "), ("s", "\"kettő\""), ("", ", direction="), ("s", "\"column\""), ("", ", spacing="), ("s", "\"3\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesFlex,{direction:\"column\",gap:\"3\"},\"egy\",\"kettő\")"), )),), repl: true)

== A köz csapdája

A Radix a közöket nem képpontban adja, hanem fokozatokban, egytől kilencig. A #kod("spacing=\"4\"") tizenhat képpont. Ez jó dolog, mert az egész felület közös ritmust kap. De a fokozat csak azoknál a tulajdonságoknál érvényes, amelyeket az elem ismer.

#kodlap([Három próbálkozás.], [Az első jó. A második és a harmadik hibás stílust ír, és senki sem szól.], "", false, ((0, (("", "rx.flex("), ("s", "\"a\""), ("", ", "), ("s", "\"b\""), ("", ", spacing="), ("s", "\"4\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesFlex,{gap:\"4\"},\"a\",\"b\")"), )), (0, ()), (0, (("", "rx.flex("), ("s", "\"a\""), ("", ", "), ("s", "\"b\""), ("", ", gap="), ("s", "\"4\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesFlex,{css:({ [\"gap\"] : \"4\" })},\"a\",\"b\")"), )), (0, ()), (0, (("", "rx.heading("), ("s", "\"Esetek\""), ("", ", mb="), ("s", "\"4\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesHeading,{css:({ [\"mb\"] : \"4\" })},\"Esetek\")"), )),), repl: true)

A #kod("gap=\"4\"") a CSS-be kerül, ahol a négyesnek nincs mértékegysége, tehát érvénytelen, és a böngésző eldobja. Az #kod("mb") a Radix saját leírásában a lenti margó neve, a Reflex viszont nem ismeri föl, így egy nem létező CSS-tulajdonság lesz belőle. Az Ügyelet első változatában mind a kettő benne volt, és a térközök egyszerűen hiányoztak.

A megoldás: a fokozat CSS-változóként is elérhető.

#kodlap([A #kod("var(--", "space-", "4)") ugyanaz a tizenhat képpont, csak érvényes formában.], none, "", false, ((0, (("", "rx.heading("), ("s", "\"Esetek\""), ("", ", margin_bottom="), ("s", "\"var(--space-4)\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesHeading,{css:({ [\"marginBottom\"] : \"var(--space-4)\" })},\"Esetek\")"), )),), repl: true)

#tabla([Melyik közhöz mi kell?], ([hol], [így írd],), (([elemek között, #kod("flex"), #kod("vstack"), #kod("hstack"), #kod("grid")], [#kod("spacing=\"4\"")],), ([külső margó], [#kod("margin_", "bottom=\"var(--", "space-", "4)\"") vagy #kod("\"1em\"")],), ([belső köz], [#kod("padding=\"var(--", "space-", "4)\"") vagy #kod("\"1em\"")],), ([külön vízszintes és függőleges], [#kod("padding_x"), #kod("padding_y")],),), (61.40, 64.60,), egyben: true)

== Ha nem fér ki

A sor elemei alapból egy sorban maradnak, és ha kell, összenyomódnak. A telefonon ez olvashatatlan. A #kod("wrap=\"wrap\"") megengedi a törést.

#kodlap([Az Ügyelet szűrősora: a kereső a maradék helyet tölti ki, de tizenkét betűnél keskenyebb nem lesz.], none, "", false, ((0, (("", "rx.flex("), )), (4, (("", "    rx.text("), ("s", "\"gombok\""), ("", "),"), )), (4, (("", "    rx.input(placeholder="), ("s", "\"Keresés\""), ("", ", flex="), ("s", "\"1\""), ("", ", min_width="), ("s", "\"12em\""), ("", "),"), )), (4, (("", "    spacing="), ("s", "\"3\""), ("", ","), )), (4, (("", "    wrap="), ("s", "\"wrap\""), ("", ","), )), (0, (("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{gap:\"3\","), ("v", ""), ("v", "wrap:\"wrap\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"gombok\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesTextField."), ("v", ""), ("v", "Root,"), ("v", ""), ("v", "{css:("), ("v", ""), ("v", "{ [\"flex\"] : \"1\", [\"minWidth\"] : \"12em\" }),"), ("v", ""), ("v", "placeholder:\"Keresés\"},"), ("v", ""), ("v", "))"), )),), repl: true)

A #kod("flex=\"1\"") azt mondja: nyúlj ki. A #kod("min_width") azt: ennél keskenyebb ne légy. A kettőből és a törésből összeáll egy sor, amely széles képernyőn egymás mellett, keskenyen egymás alatt mutatja a két részt, és egyetlen képernyőméretet sem kellett hozzá leírni.

== A lap kerete

#kodlap([A #kod("container") középen tart, és nem engedi túl szélesre.], [Négy mérete van.], "", false, ((0, (("", "rx.container(rx.heading("), ("s", "\"Ügyelet\""), ("", "), size="), ("s", "\"3\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesContainer,{css:({ [\"padding\"] : \"16px\" }),size:\"3\"},jsx(RadixThemesHeading,{},\"Ügyelet\"))"), )),), repl: true)

Hosszú szövegnél ez nem ízlés dolga. A szem hatvan-nyolcvan betűnél hosszabb sorból nehezen talál vissza a következő elejére. Táblázatnál jöhet a négyes, űrlapnál a kettes.

#place.flush()
#biz((("9.1", [A #kod("spacing") fokozatot vár, a #kod("gap"), a #kod("margin") és a #kod("padding") CSS-értéket.]), ("9.2", [A Radix rövid margónevei (#kod("mb"), #kod("mt")) a Reflexben hatástalanok, hibaüzenet nélkül.]),), (("9.3", [A legtöbb felülethez elég a #kod("flex"), a #kod("grid") és a #kod("container").]),), (("9.4", [Mikor kerülnek be a rövid nevek a Reflexbe is?]),))

#place.flush()
#fejezet(10, "Stílus", [Kilenc hely, ahol szín lehet egy gombból. Elég három.], c: piros)
A stílus Pythonban írt CSS. A tulajdonságok neve ugyanaz, csak kötőjel helyett aláhúzás áll benne.

#kodlap([Névvel adott paraméterként, az elemen.], none, "", false, ((0, (("", "rx.text("), ("s", "\"Sürgős\""), ("", ", color="), ("s", "\"#a01d3a\""), ("", ", font_weight="), ("s", "\"700\""), ("", ", letter_spacing="), ("s", "\"0.02em\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesText,{as:\"p\",css:({ [\"color\"] : \"#a01d3a\", [\"fontWeight\"] : \"700\", [\"letterSpacing\"] : \"0.02em\" })},\"Sürgős\")"), )),), repl: true)

#kodlap([Szótárban, ha többször kell.], [A #kod("style") listát is elfogad, és a későbbi erősebb.], "", false, ((0, (("", "CIMKE = {"), ("s", "\"border_radius\""), ("", ": "), ("s", "\"999px\""), ("", ", "), ("s", "\"padding\""), ("", ": "), ("s", "\"0.1em 0.7em\""), ("", "}"), )), (0, ()), (0, (("", "rx.text("), ("s", "\"új\""), ("", ", style=[CIMKE, {"), ("s", "\"background\""), ("", ": "), ("s", "\"#f4d9df\""), ("", "}])"), )), (0, (("v", "▸ jsx(RadixThemesText,{as:\"p\",css:({ [\"borderRadius\"] : \"999px\", [\"padding\"] : \"0.1em 0.7em\", [\"background\"] : \"#f4d9df\" })},\"új\")"), )),), repl: true)

Az aláhúzással #emph[kezdődő] név állapotot jelent: mi legyen, ha fölé viszik az egeret, ha rajta a fókusz, ha le van tiltva.

#kodlap([A #kod("_hover") és társai a CSS álosztályaiból készülnek.], none, "", false, ((0, (("", "rx.link("), ("s", "\"Bejelentés\""), ("", ", href="), ("s", "\"/\""), ("", ", _hover={"), ("s", "\"text_decoration\""), ("", ": "), ("s", "\"underline\""), ("", "}, _focus_visible={"), ("s", "\"outline\""), ("", ": "), ("s", "\"2px solid\""), ("", "})"), )), (0, (("v", "▸ jsx(RadixThemesLink,{asChild:true,css:({ [\"&:hover\"] : ({ [\"textDecoration\"] : \"underline\" }), [\"&:focus-visible\"] : ({ [\"outline\"] : \"2px solid\" }) })},jsx(ReactRouterLink,{to:\"/\"},\"Bejelentés\"))"), )),), repl: true)

A szín függhet az állapottól is, itt azonban ne feledd az 5. fejezetet: Python-#kod("if") helyett #kod("rx.cond").

#kodlap([A háttér a böngészőben dől el, minden változásnál.], none, "", false, ((0, (("k", "class "), ("t", "Eset"), ("", "(rx.State):"), )), (4, (("", "    surgos: "), ("t", "bool "), ("", "= "), ("n", "True"), )), (0, ()), (0, ()), (0, (("", "rx.box(background=rx.cond(Eset.surgos, "), ("s", "\"var(--red-3)\""), ("", ", "), ("s", "\"transparent\""), ("", "))"), )), (0, (("v", "▸ jsx(RadixThemesBox,{css:({ [\"background\"] : (Eset.surgos ? \"var(--red-3)\" : \"transparent\") })},)"), )),), repl: true)

== Egyszer, mindenhova

Ha minden gomb legyen kicsit kerekebb, azt nem gombonként írod le. Az #kod("rx.App") elfogad egy stílusszótárt. A kulcs lehet elem vagy CSS-szelektor.

#kodlap([Az elemhez kötött stílus minden példányára érvényes, de az elemen megadott erősebb nála.], none, "", false, ((0, (("", "STILUS = {"), )), (4, (("s", "    \"font_family\""), ("", ": "), ("s", "\"Inter, sans-serif\""), ("", ","), )), (4, (("", "    rx.button: {"), ("s", "\"border_radius\""), ("", ": "), ("s", "\"10px\""), ("", "},"), )), (4, (("s", "    \"::selection\""), ("", ": {"), ("s", "\"background\""), ("", ": "), ("s", "\"var(--accent-5)\""), ("", "},"), )), (0, (("", "}"), )), (0, ()), (0, (("", "app = rx.App(style=STILUS, stylesheets=["), ("s", "\"/sajat.css\""), ("", "])"), )),), repl: true)

A #kod("stylesheets") CSS-fájlokat tölt be: perjellel az #kod("assets") mappából, teljes címmel bárhonnan. A külső betűkészletet is így kötheted be. De gondold meg: minden külső cím egy idegen kiszolgáló, amely megtudja, ki látogatott hozzád. A saját #kod("assets") mappából kiszolgált betű gyorsabb is, és nem mesél.

== Színek névvel

A Radix több mint húsz színt ad, mindegyiket tizenkét fokozatban. Az egyes a leghalványabb háttér, a kilences a tiszta szín, a tizenegyes és tizenkettes szövegnek való.~#hiv(24)

#kodlap([Az #kod("rx.color") a fokozat nevéből CSS-változót készít.], [Sötét módban magától a sötét párja lesz.], "", false, ((0, (("", "rx.box("), ("s", "\"!\""), ("", ", background=rx.color("), ("s", "\"ruby\""), ("", ", "), ("n", "3"), ("", "), color=rx.color("), ("s", "\"ruby\""), ("", ", "), ("n", "11"), ("", "))"), )), (0, (("v", "▸ jsx(RadixThemesBox,{css:({ [\"background\"] : \"var(--ruby-3)\", [\"color\"] : \"var(--ruby-11)\" })},\"!\")"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/szinek.svg", 126.0mm, "10.1", [Egy színskála tizenkét foka, és mire való. Az egyestől a kettesig háttér, háromtól ötig elemek, hattól nyolcig keret, a kilences a tiszta szín, a végén a szöveg.])

A beégetett #kod("#a01d3a") sötét módban is ugyanaz marad, a változó nem. Aki színnévvel dolgozik, annak a sötét mód ingyen van.

== Tailwind

Sokan a Tailwind rövid osztályneveivel írnak stílust. A Reflexben ehhez egy bővítmény kell a beállítások közé.

#kodlap([Az #kod("rxconfig.py") egy sora.], none, "", false, ((0, (("", "plugins=[rx.plugins.TailwindV4Plugin()]"), )),), repl: true)

#kodlap([Ezután a #kod("class_name") szövegében ugyanaz áll, mint bármelyik Tailwindes oldalon.], none, "", false, ((0, (("", "rx.el.div("), ("s", "\"Kész\""), ("", ", class_name="), ("s", "\"rounded-full bg-green-100 px-3 py-1 text-sm\""), ("", ")"), )), (0, (("v", "▸ jsx(\"div\",{className:\"rounded-full bg-green-100 px-3 py-1 text-sm\"},\"Kész\")"), )),), repl: true)

A Tailwind a forrásban #emph[leírt] osztályneveket gyűjti össze. Amit futás közben fűzöl össze, azt nem találja. A #kod("\"bg-\" + szin + \"-", "100\"") ezért nem működik, a két teljes név közül választó #kod("rx.cond") igen.

#doboz([Válassz egyet], [A három módszer keveredhet, de egy projektben egy legyen a szokás. Az Ügyelet kész elemeket és színfokozatokat használ, saját CSS-fájlja nincs. Egy pontos dizájntervhez a nyers elemek és a Tailwind illenek jobban.])

#place.flush()
#biz((("10.1", [A stílus névvel adott paraméter, szótár, alkalmazásszintű szótár vagy CSS-fájl lehet.]), ("10.2", [Az elemen megadott erősebb a közösnél.]), ("10.3", [Az #kod("rx.color") a sötét módot is követi.]),), (("10.4", [Színfokozatokkal egységesebb a felület, mint egyedi színkódokkal.]),), (("10.5", [Tailwind vagy szótár? A csapat szokása dönt, nem a Reflex.]),))

#place.flush()
#fejezet(11, "Téma és sötét mód", [Egy sor a beállításokban, és minden gomb egyszerre vált színt.], c: piros)
A kész elemek egy közös témából veszik a színüket. A témát a Radix bővítménynél adod meg, és onnantól nem kell az elemeknél ismételni.

#kodlap([Az Ügyelet témája az #kod("rxconfig.py") fájlban.], [A téma régi helye, az #kod("rx.", "App(theme=…)"), elavult.], "", false, ((0, (("", "rx.plugins.RadixThemesPlugin("), )), (4, (("", "    theme=rx.theme("), )), (8, (("", "        accent_color="), ("s", "\"iris\""), ("", ","), )), (8, (("", "        gray_color="), ("s", "\"sand\""), ("", ","), )), (8, (("", "        radius="), ("s", "\"medium\""), ("", ","), )), (4, (("", "    )"), )), (0, (("", ")"), )),), repl: true)

#tabla([A téma kapcsolói], ([név], [értékei], [hatása],), (([#kod("accent_color")], [#kod("iris"), #kod("ruby"), #kod("grass") és még huszonhárom], [gombok, hivatkozások, fókusz],), ([#kod("gray_color")], [#kod("gray"), #kod("sand"), #kod("slate")…], [háttér, keret, halvány szöveg],), ([#kod("radius")], [#kod("none"), #kod("small"), #kod("medium"), #kod("large"), #kod("full")], [lekerekítés],), ([#kod("scaling")], [#kod("90%") és #kod("110%") között], [minden méret egyszerre],), ([#kod("appearance")], [#kod("light"), #kod("dark"), #kod("inherit")], [rögzített mód],),), (25.14, 54.35, 46.51,), egyben: true)

Egyetlen elem is eltérhet a témától, a #kod("color_scheme") tulajdonsággal. A lezárás gombja az Ügyeletben zöld, az összes többi lila.

== Világos és sötét

A mód alapbeállítása #kod("system"): amit a látogató a gépén választott. Ezt érdemes meghagyni. Aki kapcsolót is adna, annak egy sor elég.

#kodlap([Kész kapcsoló: a nap és a hold ikonja magától vált.], none, "", false, ((0, (("", "rx.color_mode.button(size="), ("s", "\"2\""), ("", ", variant="), ("s", "\"ghost\""), ("", ", aria_label="), ("s", "\"Világos vagy sötét\""), ("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesIconButton,"), ("v", ""), ("v", "{\"aria-label\":\"Világos vagy sötét\","), ("v", ""), ("v", "css:("), ("v", ""), ("v", "{ [\"background\"] : \"transparent\", [\"color\"] : \"inherit\", [\"zIndex\"] : \"20\", [\"&:hover\"] : ("), ("v", ""), ("v", "{ [\"cursor\"] : \"pointer\" }) }),"), ("v", ""), ("v", "onClick:("), ("v", ""), ("v", "(_e) => ("), ("v", ""), ("v", "toggleColorMode(_e))),"), ("v", ""), ("v", "size:\"2\","), ("v", ""), ("v", "variant:\"ghost\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "resolvedColorMode?."), ("v", ""), ("v", "valueOf?."), ("v", ""), ("v", "("), ("v", ""), ("v", ") === \"light\"?."), ("v", ""), ("v", "valueOf?."), ("v", ""), ("v", "("), ("v", ""), ("v", "))?("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "LucideSun,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "))):("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "LucideMoon,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "))))))"), )),), repl: true)

A választás a böngészőben marad, a kiszolgáló nem tud róla. Ezért gyors is: a kattintás nem utazik sehova.

Mit tegyél, ha sötétben más kell?

#kodlap([Az #kod("rx.", "color_", "mode_", "cond") a két ág közül a módnak megfelelőt mutatja, szintén a böngészőben.], none, "", false, ((0, (("", "rx.color_mode_cond(light="), ("s", "\"nappal\""), ("", ", dark="), ("s", "\"éjszaka\""), ("", ")"), )), (0, (("v", "▸ ((resolvedColorMode?.valueOf?.() === \"light\"?.valueOf?.()) ? \"nappal\" : \"éjszaka\")"), )), (0, ()), (0, (("", "rx.image(src=rx.color_mode_cond("), ("s", "\"/logo.svg\""), ("", ", "), ("s", "\"/logo_vilagos.svg\""), ("", "), alt="), ("s", "\"Ügyelet\""), ("", ")"), )), (0, (("v", "▸ jsx(\"img\",{alt:\"Ügyelet\",src:((resolvedColorMode?.valueOf?.() === \"light\"?.valueOf?.()) ? \"/logo.svg\" : \"/logo_vilagos.svg\")},)"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/teglak.svg", 126.0mm, "11.1", [Ugyanaz a lap a két módban. A kód azonos, a színek neve is; csak a változók mögötti érték más.])

== Amit a szem elront

Három hiba szinte minden első sötét módban ott van.

#strong[A tiszta fekete.] Fehér szöveg fekete háttéren vibrál. A Radix sötétje ezért nem fekete, hanem nagyon sötét szürke.

#strong[Az elfelejtett kép.] Fehér hátterű ábra, amely sötétben zseblámpaként világít. Adj neki keretet és világos alapot, vagy két változatot.

#strong[A halvány szürke.] Ami világosban még olvasható, sötétben eltűnik. A szabvány legalább 4,5 az 1-⁠hez kontrasztot kér a szövegnek.~#hiv(45) A tizenegyes és tizenkettes fokozat ezt mindkét módban tudja, a kilences nem.

== A szín nem elég

Az Ügyelet három állapotát három szín jelzi: új, folyamatban, kész. A férfiak nagyjából nyolc százaléka viszont nehezen különbözteti meg a pirosat a zöldtől.~#hiv(13) Ezért minden jelvényen ott a szó is.

#kodlap([A jelvény: színe van és felirata.], [Az ismeretlen állapot szürke, és a nevét mutatja.], "ugyelet/ugyelet/elemek/jelek.py", false, ((0, (("", "FELIRAT: "), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "tuple"), ("", "["), ("t", "str"), ("", ", Any]] = {"), ("s", "\"uj\""), ("", ": ("), ("s", "\"Új\""), ("", ", "), ("s", "\"ruby\""), ("", "), "), ("s", "\"folyamatban\""), ("", ": ("), ("s", "\"Folyamatban\""), ("", ", "), ("s", "\"amber\""), ("", "), "), ("s", "\"kesz\""), ("", ": ("), ("s", "\"Kész\""), ("", ", "), ("s", "\"grass\""), ("", ")}"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "jelveny"), ("", "(allapot: "), ("t", "str "), ("", "| rx.Var["), ("t", "str"), ("", "]) -> rx.Component:"), )), (4, (("c", "    \"\"\"A három állapot három színe. A felirat is ott van, a szín csak segít.\"\"\""), )), (4, (("k", "    return "), ("", "rx.match("), )), (8, (("", "        allapot,"), )), (8, (("", "        *[(k, rx.badge(felirat, color_scheme=szin, variant="), ("s", "\"soft\""), ("", ")) "), ("k", "for "), ("", "k, (felirat, szin) "), ("k", "in "), ("", "FELIRAT.items()],"), )), (8, (("", "        rx.badge(allapot, color_scheme="), ("s", "\"gray\""), ("", "),"), )), (4, (("", "    )"), )),), repl: true)

A szín így csak gyorsít. Aki látja, ránézésre szűr, aki nem, az olvas. Ugyanez igaz nyomtatásban és gyenge kijelzőn is.

#place.flush()
#biz((("11.1", [A témát a #kod("Radix", "Themes", "Plugin") kapja, az #kod("rx.", "App(theme=…)") a 0.9 óta elavult.]), ("11.2", [A mód alapból a rendszert követi, és a választás a böngészőben marad.]),), (("11.3", [A kék és lila hangsúlyszín a legtöbb szemnek jól elválik a hibát jelző pirostól.]),), (("11.4", [Mennyit számít a sötét mód a szem fáradásában? A kutatások nem egyeznek.]),))

#place.flush()
#fejezet(12, "Ha és egyébként", [Két szó, #kod("cond") és #kod("match"). Mindkettő a böngészőben dönt.], c: piros)
Az 5. fejezet megmutatta, miért nem működik a felületen a Python #kod("if") szava. Itt az, ami helyette van.

== Kettőből egy

#kodlap([Az #kod("rx.cond") három tagja: feltétel, ha igaz, ha hamis.], [A harmadik elhagyható.], "", false, ((0, (("k", "class "), ("t", "Belepes"), ("", "(rx.State):"), )), (4, (("", "    nev: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (4, (("", "    szerep: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (0, ()), (0, (("", "rx.cond(Belepes.nev, rx.text("), ("s", "\"Szia, \""), ("", ", Belepes.nev), rx.link("), ("s", "\"Belépés\""), ("", ", href="), ("s", "\"/belepes\""), ("", "))"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "("), ("v", ""), ("v", "isTrue("), ("v", ""), ("v", "Belepes."), ("v", ""), ("v", "nev)?("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"Szia, \","), ("v", ""), ("v", "Belepes."), ("v", ""), ("v", "nev))):("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesLink,"), ("v", ""), ("v", "{asChild:true,"), ("v", ""), ("v", "css:("), ("v", ""), ("v", "{ [\"&:hover\"] : ("), ("v", ""), ("v", "{ [\"color\"] : \"var("), ("v", ""), ("v", "--accent-8)\" }) })},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "ReactRouterLink,"), ("v", ""), ("v", "{to:\"/belepes\"},"), ("v", ""), ("v", "\"Belépés\"))))))"), )),), repl: true)

A JavaScript kérdőjeles kifejezése lett belőle. A feltétel lehet logikai érték, de lehet szöveg vagy szám is. Itt a Reflex a Python szokását követi: az üres szöveg, a nulla és az üres lista hamis.

#kodlap([Két számnál, listánál is ott a Python-féle igazság.], [A JavaScriptben az üres lista igaz volna.], "", false, ((0, (("k", "class "), ("t", "Doboz"), ("", "(rx.State):"), )), (4, (("", "    db: "), ("t", "int "), ("", "= "), ("n", "0"), )), (4, (("", "    lista: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = []"), )), (0, ()), (0, ()), (0, (("", "rx.cond(Doboz.lista, "), ("s", "\"van\""), ("", ", "), ("s", "\"nincs\""), ("", ")"), )), (0, (("v", "▸ (isTrue(Doboz.lista) ? \"van\" : \"nincs\")"), )),), repl: true)

Összehasonlítani a szokásos jelekkel lehet. Több feltételhez az #kod("&"), a #kod("|") és a #kod("~") kell, és a két oldalt tedd zárójelbe.

#kodlap([Zárójel nélkül az #kod("&") előbb kötne, mint a #kod("!="), és egészen mást kérdeznél.], none, "", false, ((0, (("", "(Belepes.szerep != "), ("s", "\"\""), ("", ") & (Belepes.szerep != "), ("s", "\"lako\""), ("", ")"), )), (0, (("v", "▸ pyAnd(!((Belepes.szerep?.valueOf?.() === \"\"?.valueOf?.())), () => (!((Belepes.szerep?.valueOf?.() === \"lako\"?.valueOf?.()))))"), )),), repl: true)

A zárójel hiánya a Pythonban sem hiba, csak más jelentés. Itt szerencsére hangosan.

#kodlap([Zárójel nélkül láncolt összehasonlítás lesz belőle, amelyhez a Pythonnak #kod("bool") kellene.], none, "", false, ((0, (("", "Belepes.szerep != "), ("s", "\"\" "), ("", "& Belepes.szerep != "), ("s", "\"lako\""), )), (0, (("e", "▸ VarTypeError: Cannot convert Var '!((Belepes.szerep?.valueOf?.() === pyAnd(\"\", () => (Belepes.szerep))?.valueOf?.()))' to bool for use with `if`, `and`, `or`, and `not`. Instead use `rx.cond` and bitwise operators `&` (and), `|` (or), `~` (invert)."), )),), repl: true)

== Mindkét ág készen van

Az #kod("rx.cond") nem kapcsolja ki a nem látszó ágat. Mindkettő lefordul, mindkettő ott van a letöltött JavaScriptben, csak az egyik jelenik meg.

#doboz([Az elrejtés nem védelem], [Ha egy gombot csak az ügyeletes lát, a lakó a letöltött programban attól még megtalálja, és a mögötte lévő eseményt el is sütheti. Az #kod("rx.cond") udvariasság. A jogosultságot az eseménykezelő dönti el, lásd a 39. fejezetet.])

== Többől egy

#kodlap([Az #kod("rx.match") párokat vár, és a végén egy alapértéket.], [Az első egyező nyer.], "", false, ((0, (("k", "class "), ("t", "Eset"), ("", "(rx.State):"), )), (4, (("", "    allapot: "), ("t", "str "), ("", "= "), ("s", "\"uj\""), )), (0, ()), (0, ()), (0, (("", "rx.match("), )), (4, (("", "    Eset.allapot,"), )), (4, (("", "    ("), ("s", "\"uj\""), ("", ", "), ("s", "\"Új\""), ("", "),"), )), (4, (("", "    ("), ("s", "\"folyamatban\""), ("", ", "), ("s", "\"Dolgozunk rajta\""), ("", "),"), )), (4, (("", "    ("), ("s", "\"kesz\""), ("", ", "), ("s", "\"Kész\""), ("", "),"), )), (4, (("s", "    \"ismeretlen\""), ("", ","), )), (0, (("", ")"), )), (0, (("v", "▸ (() => { switch (JSON.stringify(Eset.allapot)) {case JSON.stringify(\"uj\"):  return (\"Új\");  break;case JSON.stringify(\"folyamatban\"):  return (\"Dolgozunk rajta\");  break;case JSON.stringify(\"kesz\"):  return (\"Kész\");  break;default:  return (\"ismeretlen\");  break;};})()"), )),), repl: true)

Egy párba több minta is kerülhet, az utolsó tag az eredmény: #kod("(\"uj\", \"folyamatban\", \"nyitott\")"). A minta mindig érték, a Python #kod("match") szerkezeteit, a típusokat és kibontásokat nem ismeri.

Az alapértéket ne hagyd el akkor sem, ha szerinted minden esetet felsoroltál. Holnap jön egy negyedik állapot, és a képernyőn üres hely lesz ott, ahol egy szó kellett volna. Az Ügyelet jelvénye ezért az ismeretlen állapotot szürkén, a nevével mutatja.

#kep("/02_ILLUSZTRACIOK/elagazas.svg", 126.0mm, "12.1", [Balra a #kod("cond"), jobbra a #kod("match"). Mindkettő kész ágak közül mutat egyet, és az összes ág a látogatónál van.])

== Bekezdésnyi feltétel

Ha egy oldal két teljesen más képet mutat, írj két függvényt, és az #kod("rx.cond") csak válasszon köztük.

#kodlap([Így olvasható marad.], [A két ág külön függvény, a döntés egy sor.], "", false, ((0, (("k", "def "), ("f", "vendegnek"), ("", "():"), )), (4, (("k", "    return "), ("", "rx.text("), ("s", "\"Nézelődhetsz, és bejelenthetsz.\""), ("", ")"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "ugyeletesnek"), ("", "():"), )), (4, (("k", "    return "), ("", "rx.text("), ("s", "\"Vár rád néhány eset.\""), ("", ")"), )), (0, ()), (0, ()), (0, (("", "rx.cond(Belepes.szerep == "), ("s", "\"ugyeletes\""), ("", ", ugyeletesnek(), vendegnek())"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "Belepes."), ("v", ""), ("v", "szerep?."), ("v", ""), ("v", "valueOf?."), ("v", ""), ("v", "("), ("v", ""), ("v", ") === \"ugyeletes\"?."), ("v", ""), ("v", "valueOf?."), ("v", ""), ("v", "("), ("v", ""), ("v", "))?("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"Vár rád néhány eset."), ("v", ""), ("v", "\"))):("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"Nézelődhetsz, és bejelenthetsz."), ("v", ""), ("v", "\")))))"), )),), repl: true)

Itt a két függvényt #emph[meghívjuk], fordításkor, mindkettőt. Ez rendben van: elemeket adnak vissza, nem döntenek.

#place.flush()
#biz((("12.1", [A #kod("cond") és a #kod("match") a böngészőben dönt, és minden ágat elküld.]), ("12.2", [Az üres szöveg, a nulla és az üres lista hamis, mint a Pythonban.]), ("12.3", [A logikai jelek #kod("&"), #kod("|"), #kod("~"), zárójellel.]),), (("12.4", [Háromnál több ágnál a #kod("match") olvashatóbb.]),), (("12.5", [Érdemes-⁠e a ritkán látott, nagy ágakat külön oldalra tenni a letöltés mérete miatt?]),))

#place.flush()
#fejezet(13, "Listák", [Egy sor leírása, és a böngésző annyiszor ismétli, ahányszor kell.], c: piros)
Fordításkor nem tudni, hány eset lesz a táblán. Ezért nem ciklust írunk, hanem #emph[egy sort], és megmondjuk, melyik listához tartozik.

#kodlap([Az #kod("rx.foreach") első tagja a lista, a második egy függvény, amely egy elemből egy sort készít.], none, "", false, ((0, (("k", "class "), ("t", "Tabla"), ("", "(rx.State):"), )), (4, (("", "    esetek: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = ["), ("s", "\"lift\""), ("", ", "), ("s", "\"nyomócső\""), ("", ", "), ("s", "\"lámpa\""), ("", "]"), )), (0, ()), (0, ()), (0, (("", "rx.foreach(Tabla.esetek, "), ("k", "lambda "), ("", "e: rx.text(e))"), )), (0, (("v", "▸ Array.prototype.map.call(Tabla.esetek ?? [],((e,index)=>(jsx(RadixThemesText,{as:\"p\",key:index},e))))"), )),), repl: true)

A függvény egyszer fut, fordításkor. Az #kod("e") nem egy eset, hanem annak a helye: változó, amelyre az 5. fejezet minden szabálya érvényes. Az #kod("rx.foreach") a változóból JavaScript-ciklust ír, és a böngésző hajtja végre.

== Szerkezet a sorokban

Egy sor ritkán egyetlen szó. A legtisztább, ha adatosztályt írsz, és a mezőire ponttal hivatkozol.

#kodlap([Az adatosztály mezőit a változón keresztül is eléred.], [A Reflex a típusból tudja, mi van benne.], "", false, ((0, (("k", "from "), ("", "dataclasses "), ("k", "import "), ("", "dataclass"), )), (0, ()), (0, ()), (0, (("a", "@dataclass"), )), (0, (("k", "class "), ("t", "Sor"), ("", ":"), )), (4, (("t", "    id"), ("", ": "), ("t", "int"), )), (4, (("", "    cim: "), ("t", "str"), )), (4, (("", "    surgos: "), ("t", "bool "), ("", "= "), ("n", "False"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Esetek"), ("", "(rx.State):"), )), (4, (("", "    sorok: "), ("t", "list"), ("", "[Sor] = [Sor("), ("n", "1"), ("", ", "), ("s", "\"Megállt a lift\""), ("", ", "), ("n", "True"), ("", "), Sor("), ("n", "2"), ("", ", "), ("s", "\"Kiégett a lámpa\""), ("", ")]"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "sor"), ("", "(s: Sor) -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.hstack("), )), (8, (("", "        rx.link(s.cim, href="), ("s", "f\"/eset/{"), ("", "s.id"), ("s", "}\""), ("", "),"), )), (8, (("", "        rx.cond(s.surgos, rx.badge("), ("s", "\"sürgős\""), ("", ", color_scheme="), ("s", "\"red\""), ("", ")),"), )), (4, (("", "    )"), )), (0, ()), (0, ()), (0, (("", "sor(Esetek.sorok["), ("n", "0"), ("", "])"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"row\","), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesLink,"), ("v", ""), ("v", "{asChild:true,"), ("v", ""), ("v", "css:("), ("v", ""), ("v", "{ [\"&:hover\"] : ("), ("v", ""), ("v", "{ [\"color\"] : \"var("), ("v", ""), ("v", "--accent-8)\" }) })},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "ReactRouterLink,"), ("v", ""), ("v", "{to:("), ("v", ""), ("v", "\"/eset/\"+Esetek."), ("v", ""), ("v", "sorok?."), ("v", ""), ("v", "at?."), ("v", ""), ("v", "("), ("v", ""), ("v", "0)?."), ("v", ""), ("v", "[\"id\"])},"), ("v", ""), ("v", "Esetek."), ("v", ""), ("v", "sorok?."), ("v", ""), ("v", "at?."), ("v", ""), ("v", "("), ("v", ""), ("v", "0)?."), ("v", ""), ("v", "[\"cim\"])),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "("), ("v", ""), ("v", "Esetek."), ("v", ""), ("v", "sorok?."), ("v", ""), ("v", "at?."), ("v", ""), ("v", "("), ("v", ""), ("v", "0)?."), ("v", ""), ("v", "[\"surgos\"]?("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesBadge,"), ("v", ""), ("v", "{color:\"red\"},"), ("v", ""), ("v", "\"sürgős\"))):("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", ")))))"), )),), repl: true)

Az #kod("f\"/", "eset/{s.", "id}\"") külön szót érdemel. Pythonban ez kész szöveg volna, itt viszont a Reflex észreveszi benne a változót, és JavaScript-összefűzést ír belőle. Ez az egyik kevés hely, ahol a Python szokásos alakja magától működik.

A szótár is jó elemnek, #kod("s[\"cim\"]") alakban. Csak a típust add meg pontosan: a #kod("list[dict[str, str]]") elég neki, a puszta #kod("list") nem.

#kodlap([Típus nélküli lista: a Reflex nem tudja, mi van benne, ezért megáll.], none, "", false, ((0, (("k", "class "), ("t", "Rossz"), ("", "(rx.State):"), )), (4, (("", "    sorok: "), ("t", "list "), ("", "= []"), )), (0, ()), (0, ()), (0, (("", "rx.foreach(Rossz.sorok, "), ("k", "lambda "), ("", "s: rx.text(s["), ("s", "\"cim\""), ("", "]))"), )), (0, (("e", "▸ UntypedVarError: Cannot foreach on untyped var 'Rossz.sorok' of type '<class 'list'>'. You can call the var's .to(desired_type) method to convert it to the desired type. See https://reflex.dev/docs/library/dynamic-rendering/foreach/"), )),), repl: true)

== Sorszám és szűrés

A függvény második paramétere a sorszám, nullától. Szűrni, rendezni viszont ne itt akarj: arra a számított változó való a 20. fejezetből, vagy maga az adatbázis.

#kodlap([A sorszám is változó, lehet vele számolni.], none, "", false, ((0, (("", "rx.foreach(Tabla.esetek, "), ("k", "lambda "), ("", "e, i: rx.text(i + "), ("n", "1"), ("", ", "), ("s", "\". \""), ("", ", e))"), )), (0, (("v", "▸ Array.prototype.map.call(Tabla.esetek ?? [],((e,i)=>(jsx(RadixThemesText,{as:\"p\",key:i},(i + 1),\". \",e))))"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/foreach.svg", 126.0mm, "13.1", [A lista a kiszolgálón, egy darab leírás a csomagban, és a böngésző, amely a kettőből sorokat készít.])

== A kulcs

Amikor a lista változik, a React összeveti a régi és az új sorokat, hogy ne kelljen mindent újrarajzolni. Ehhez tudnia kell, melyik sor melyik. Alapból a sorszám a kulcs. Ez addig jó, amíg a sorok nem cserélnek helyet.

Ha egy sornak saját élete van, mert beviteli mező van benne, vagy kinyitható, adj neki állandó kulcsot.

#kodlap([A #kod("key") az eset száma.], [Ha a sor följebb kerül, a benne lévő félig írt szöveg vele megy.], "", false, ((0, (("", "rx.foreach(Esetek.sorok, "), ("k", "lambda "), ("", "s: rx.input(placeholder=s.cim, key=s.id))"), )), (0, (("v", "▸ Array."), ("v", ""), ("v", "prototype."), ("v", ""), ("v", "map."), ("v", ""), ("v", "call("), ("v", ""), ("v", "Esetek."), ("v", ""), ("v", "sorok ?? [],"), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "s,"), ("v", ""), ("v", "index)=>("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesTextField."), ("v", ""), ("v", "Root,"), ("v", ""), ("v", "{key:s?."), ("v", ""), ("v", "[\"id\"],"), ("v", ""), ("v", "placeholder:s?."), ("v", ""), ("v", "[\"cim\"]},"), ("v", ""), ("v", "))))"), )),), repl: true)

Kulcs nélkül egy törölt első sor után a második sor mezője az első helyére ugrik, a félig írt szöveggel együtt, és rossz esethez tartozik. Ilyen hibát nehéz észrevenni, mert csak akkor jön elő, ha valaki éppen gépel.~#hiv(30)

== Az Ügyelet táblája

#kodlap([Egy sor leírása.], [A gomb csak annak látszik, akinek szerepe van, és csak új esetnél.], "ugyelet/ugyelet/lapok/tabla.py", false, ((0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("k", "from "), ("", "..adat.esetek "), ("k", "import "), ("", "Sor"), )), (0, (("k", "from "), ("", "..allapot.belepes "), ("k", "import "), ("", "Belepes"), )), (0, (("k", "from "), ("", "..allapot.hirdeto "), ("k", "import "), ("", "Hirdeto"), )), (0, (("k", "from "), ("", "..allapot.tabla "), ("k", "import "), ("", "Tabla"), )), (0, (("k", "from "), ("", "..elemek.jelek "), ("k", "import "), ("", "jelveny, mikor, ures"), )), (0, (("k", "from "), ("", "..elemek.keret "), ("k", "import "), ("", "keret"), )), (0, (("k", "from "), ("", "..elemek.valtozaskor "), ("k", "import "), ("", "valtozaskor"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "sor"), ("", "(s: Sor) -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.table.row("), )), (8, (("", "        rx.table.row_header_cell("), )), (12, (("", "            rx.link(s.cim, href="), ("s", "f\"/eset/{"), ("", "s.id"), ("s", "}\""), ("", "),"), )), (12, (("", "            rx.cond(s.surgos, rx.badge("), ("s", "\"sürgős\""), ("", ", color_scheme="), ("s", "\"red\""), ("", ", margin_left="), ("s", "\"var(--space-2)\""), ("", ")),"), )), (8, (("", "        ),"), )), (8, (("", "        rx.table.cell(s.hely),"), )), (8, (("", "        rx.table.cell(jelveny(s.allapot)),"), )), (8, (("", "        rx.table.cell(mikor(s.mikor)),"), )), (8, (("", "        rx.table.cell("), )), (12, (("", "            rx.cond("), )), (16, (("", "                (s.allapot == "), ("s", "\"uj\""), ("", ") & (Belepes.szerep != "), ("s", "\"\""), ("", ") & (Belepes.szerep != "), ("s", "\"lako\""), ("", "),"), )), (16, (("", "                rx.button("), ("s", "\"Átveszem\""), ("", ", size="), ("s", "\"1\""), ("", ", on_click=Tabla.atvesz(s.id)),"), )), (16, (("", "                rx.text(s.felelos, size="), ("s", "\"2\""), ("", "),"), )), (12, (("", "            )"), )), (8, (("", "        ),"), )), (8, (("", "        align="), ("s", "\"center\""), ("", ","), )), (4, (("", "    )"), )),), repl: true)

Az utolsó cellában a #kod("Tabla.", "atvesz(s.", "id)") nem hívás, hanem egy félig kitöltött esemény: #emph[ha majd megnyomják, ezzel a számmal]. A böngészőben minden sorban a saját száma áll a helyén.

#place.flush()
#biz((("13.1", [Az #kod("rx.foreach") függvénye fordításkor egyszer fut, az eleme változó.]), ("13.2", [A listának pontos típus kell.]), ("13.3", [A #kod("key") tartja össze a sort és a benne lévő félkész bevitelt.]),), (("13.4", [Néhány száz sor fölött jobb lapozni, mint mindent kirajzolni.]),), (("13.5", [Mikor érdemes a böngészőbe tenni a szűrést, ha az egész lista úgyis ott van?]),))

#place.flush()
#fejezet(14, "Kis és nagy képernyő", [Egy lista, öt érték: telefontól a falra szerelt kijelzőig.], c: piros)
A látogatók nagyobb része telefonról jön, a fejlesztő meg egy széles kijelző előtt ül. Ebből születnek azok a lapok, amelyeken oldalra kell görgetni egy gombig.

== Magától is menjen

Mielőtt képernyőméretekkel bajlódnál, nézd meg, mennyi jön ingyen. Az Ügyelet szűrősora a 9. fejezetben egyetlen méretet sem említett, mégis jól törik. Három szokás a legtöbbet elintézi:

A szélesség legyen #emph[legfeljebb], ne pontosan: #kod("max_", "width=\"40em\"") és #kod("width=\"100%\"").

A sorok törhessenek: #kod("wrap=\"wrap\"").

A rács maga döntse el, hány oszlop fér ki.

#kodlap([Annyi oszlop, ahány legalább tizenhat betű széles befér.], [Képernyőméret nincs benne.], "", false, ((0, (("", "rx.grid("), ("s", "\"a\""), ("", ", "), ("s", "\"b\""), ("", ", "), ("s", "\"c\""), ("", ", grid_template_columns="), ("s", "\"repeat(auto-fit, minmax(16em, 1fr))\""), ("", ", spacing="), ("s", "\"4\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesGrid,{css:({ [\"gridTemplateColumns\"] : \"repeat(auto-fit, minmax(16em, 1fr))\" }),gap:\"4\"},\"a\",\"b\",\"c\")"), )),), repl: true)

== Ha mégis dönteni kell

Bármelyik stílus helyére listát is írhatsz. Az első érték a legkisebb képernyőé, a többi egyre szélesebbeké.

#kodlap([Telefonon teljes szélesség, közepes képernyőn a fele, nagyon szélesen a harmada.], none, "", false, ((0, (("", "rx.box("), ("s", "\"tartalom\""), ("", ", width=["), ("s", "\"100%\""), ("", ", "), ("s", "\"100%\""), ("", ", "), ("s", "\"50%\""), ("", ", "), ("s", "\"50%\""), ("", ", "), ("s", "\"33%\""), ("", "])"), )), (0, (("v", "▸ jsx(RadixThemesBox,{css:({ [\"@media screen and (min-width: 0)\"] : ({ [\"width\"] : \"100%\" }), [\"@media screen and (min-width: 30em)\"] : ({ [\"width\"] : \"100%\" }), [\"@media screen and (min-width: 48em)\"] : ({ [\"width\"] : \"50%\" }), [\"@media screen and (min-width: 62em)\"] : ({ [\"width\"] : \"50%\" }), [\"@media screen and (min-width: 80em)\"] : ({ [\"width\"] : \"33%\" }) })},\"tartalom\")"), )),), repl: true)

#tabla([A lista öt helye], ([sorszám], [ettől a szélességtől], [jellemzően],), (([első], [0], [telefon],), ([második], [30em (480 képpont)], [nagy telefon],), ([harmadik], [48em (768 képpont)], [táblagép],), ([negyedik], [62em (992 képpont)], [hordozható gép],), ([ötödik], [80em (1280 képpont)], [asztali kijelző],),), (27.96, 54.08, 43.96,), egyben: true)

Rövidebb lista is jó: ami utána jönne, az az utolsó értéket tartja. Nevekkel is megadhatod, ha csak egy-két ponton vált. A nevek sorban: #kod("initial"), #kod("xs"), #kod("sm"), #kod("md"), #kod("lg").

#kodlap([Ugyanaz nevekkel.], [Ami nincs benne, az az előzőt örökli.], "", false, ((0, (("", "rx.box("), ("s", "\"tartalom\""), ("", ", width=rx.breakpoints(initial="), ("s", "\"100%\""), ("", ", md="), ("s", "\"50%\""), ("", "))"), )), (0, (("v", "▸ jsx(RadixThemesBox,{css:({ [\"@media screen and (min-width: 0px)\"] : ({ [\"width\"] : \"100%\" }), [\"@media screen and (min-width: 62em)\"] : ({ [\"width\"] : \"50%\" }) })},\"tartalom\")"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/toresek.svg", 126.0mm, "14.1", [Egy lap öt szélességen. A szaggatott vonalak a töréspontok; a két doboz a harmadiktól kerül egymás mellé.])

== Elrejteni vagy átrendezni?

Vannak kész elemek, amelyek csak bizonyos képernyőn látszanak: #kod("rx.", "mobile_", "only"), #kod("rx.", "tablet_", "only"), #kod("rx.", "desktop_", "only"). Csábító velük két külön lapot írni. Ne tedd, vagy csak apróságra. A rejtett elem is ott van a letöltött lapban, dupla munka karbantartani, és a két változat óhatatlanul eltér egymástól.

Jobb kérdés: #emph[mi a fontos itt, ha csak egy dolog fér ki?] A táblánál az, hogy mi történt és mit kell tennem. A „mikor” meg a „hol” másodlagos.

#kodlap([Az oszlop telefonon eltűnik, a cella tartalma az eset lapján úgyis ott van.], none, "", false, ((0, (("", "rx.table.cell("), ("s", "\"Pince\""), ("", ", display=["), ("s", "\"none\""), ("", ", "), ("s", "\"none\""), ("", ", "), ("s", "\"table-cell\""), ("", "])"), )), (0, (("v", "▸ jsx(RadixThemesTable.Cell,{css:({ [\"@media screen and (min-width: 0)\"] : ({ [\"display\"] : \"none\" }), [\"@media screen and (min-width: 30em)\"] : ({ [\"display\"] : \"none\" }), [\"@media screen and (min-width: 48em)\"] : ({ [\"display\"] : \"table-cell\" }) })},\"Pince\")"), )),), repl: true)

== Ujjal, nem egérrel

Telefonon nincs mutató. Ami csak akkor látszik, ha fölé viszik az egeret, az ott soha. Az ujj nagyobb, mint a nyíl hegye: a szabvány legkisebb ajánlott gombmérete 24 képpont, a kényelmes inkább 44.~#hiv(45) A Radix egyes méretű gombja pont 24 képpont magas, tehát épp a határon van. Telefonra szánt lapon a kettes legyen a legkisebb.

#doboz([Próbáld ki igaziból], [A böngésző szűkített ablaka nem telefon. Nyisd meg a lapot a saját telefonodon: a fejlesztői gép és a telefon legyen azonos hálózaton, indíts #kod("--", "backend-", "host 0.", "0.", "0.", "0") kapcsolóval, és írd be a géped címét. Utána állítsd vissza.])

#place.flush()
#biz((("14.1", [A stíluslista öt töréspontot ismer, 0, 30, 48, 62 és 80 em szélességnél.]), ("14.2", [A rejtett elem is letöltődik.]),), (("14.3", [A törés és a rács gyakran fölöslegessé teszi a töréspontokat.]),), (("14.4", [Mennyire érdemes a falra szerelt, nagyon nagy kijelzőre külön tervezni?]),))

#place.flush()
#fejezet(15, "Beviteli mezők", [Ki tudja előbb, mi van a mezőben: a látogató vagy a kiszolgáló?], c: piros)
Egy beviteli mezőt kétféleképpen köthetsz az állapothoz. A különbség apróságnak látszik, és a legtöbb „akadozik a gépelés” panasz innen jön.

== Hagyd békén, aztán kérdezd meg

A legegyszerűbb űrlap nem figyeli a gépelést. A mezőnek neve van, és a küldéskor egyben jön minden.

#kodlap([A kezelő szótárt kap, a mezők nevével.], [A #kod("TypedDict") megmondja, mi legyen benne.], "", false, ((0, (("k", "from "), ("", "typing "), ("k", "import "), ("", "TypedDict"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Lap"), ("", "(TypedDict):"), )), (4, (("", "    cim: "), ("t", "str"), )), (4, (("", "    hely: "), ("t", "str"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Bejelentes"), ("", "(rx.State):"), )), (4, (("", "    kesz: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "elkuld"), ("", "("), ("t", "self"), ("", ", lap: Lap):"), )), (8, (("t", "        self"), ("", ".kesz = "), ("s", "f\"{"), ("", "lap["), ("s", "'cim'"), ("", "]"), ("s", "} ({"), ("", "lap["), ("s", "'hely'"), ("", "]"), ("s", "})\""), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "urlap"), ("", "():"), )), (4, (("k", "    return "), ("", "rx.form("), )), (8, (("", "        rx.input(name="), ("s", "\"cim\""), ("", ", required="), ("n", "True"), ("", "),"), )), (8, (("", "        rx.select(["), ("s", "\"Pince\""), ("", ", "), ("s", "\"Udvar\""), ("", "], name="), ("s", "\"hely\""), ("", ", default_value="), ("s", "\"Pince\""), ("", "),"), )), (8, (("", "        rx.button("), ("s", "\"Elküldöm\""), ("", ", "), ("t", "type"), ("", "="), ("s", "\"submit\""), ("", "),"), )), (8, (("", "        on_submit=Bejelentes.elkuld,"), )), (4, (("", "    )"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Bejelentes.elkuld({"), ("s", "\"cim\""), ("", ": "), ("s", "\"Csöpög\""), ("", ", "), ("s", "\"hely\""), ("", ": "), ("s", "\"Pince\""), ("", "}))"), )), (0, (("v", "▸ delta: Bejelentes {\"kesz\": \"Csöpög (Pince)\"}"), )),), repl: true)

A #kod("TypedDict") többet tud, mint dokumentálni. A Reflex fordításkor összeveti az űrlap mezőivel, és ha elírtad valamelyik nevet, nem engedi elindulni.

#kodlap([A mező neve #kod("cím"), az osztályé #kod("cim").], [A hiba nem a látogatónál derül ki.], "", false, ((0, (("", "rx.form(rx.input(name="), ("s", "\"cím\""), ("", "), rx.input(name="), ("s", "\"hely\""), ("", "), on_submit=Bejelentes.elkuld)"), )), (0, (("e", "▸ EventHandlerValueError: Form field mismatch for on_submit handler `Bejelentes.elkuld`."), )), (0, (("v", "▸"), )), (0, (("v", "▸ The handler expects form data matching `Lap` with required fields:"), )), (0, (("v", "▸   - \"cim\""), )), (0, (("v", "▸   - \"hely\""), )), (0, (("v", "▸"), )), (0, (("v", "▸ Fields missing from the form:"), )), (0, (("v", "▸   - \"cim\""), )), (0, (("v", "▸"), )), (0, (("v", "▸ Matching fields present in the form:"), )), (0, (("v", "▸   - \"hely\""), )), (0, (("v", "▸"), )), (0, (("v", "▸ Hint: Add controls with matching static `name` values, or make the TypedDict fields optional."), )),), repl: true)

Ez a legjobb választás szinte minden űrlaphoz. A gépelés közben semmi sem utazik a hálózaton.

== Amikor minden betű számít

A keresőmező más. Ott gépelés közben kell az eredmény. Ehhez a mező értékét az állapothoz kötöd, oda-vissza.

#kodlap([A #kod("value") mutatja, az #kod("on_change") írja.], [A Reflex ilyenkor magától késleltető mezőt tesz a helyére.], "", false, ((0, (("k", "class "), ("t", "Kereso"), ("", "(rx.State):"), )), (4, (("", "    mit: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ir"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".mit = mit"), )), (0, ()), (0, ()), (0, (("", "rx.input(value=Kereso.mit, on_change=Kereso.ir)"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "DebounceInput,"), ("v", ""), ("v", "{debounceTimeout:300,"), ("v", ""), ("v", "element:RadixThemesTextField."), ("v", ""), ("v", "Root,"), ("v", ""), ("v", "onChange:("), ("v", ""), ("v", "(_e) => ("), ("v", ""), ("v", "addEvents("), ("v", ""), ("v", "[("), ("v", ""), ("v", "ReflexEvent("), ("v", ""), ("v", "\"Kereso."), ("v", ""), ("v", "ir\", ("), ("v", ""), ("v", "{ [\"mit\"] : _e?."), ("v", ""), ("v", "[\"target\"]?."), ("v", ""), ("v", "[\"value\"] }), ("), ("v", ""), ("v", "{  })))], [_e], ("), ("v", ""), ("v", "{  })))),"), ("v", ""), ("v", "value:("), ("v", ""), ("v", "isNotNullOrUndefined("), ("v", ""), ("v", "Kereso."), ("v", ""), ("v", "mit) ? Kereso."), ("v", ""), ("v", "mit : \"\")},"), ("v", ""), ("v", ")"), )),), repl: true)

Nézd meg, mi lett belőle: #kod("DebounceInput"). A gépelt betű azonnal megjelenik, de a kiszolgálóhoz csak akkor megy el, ha háromszáz ezredmásodpercig nem nyúlsz a billentyűkhöz. Enélkül minden betű oda-vissza utazna, és lassú hálózaton a visszaérkező régi érték letörölné, amit közben írtál.

#kep("/02_ILLUSZTRACIOK/mezo.svg", 126.0mm, "15.1", [Fent a szabad mező: küldéskor megy minden, egyszer. Lent a kötött mező: a betűk helyben jelennek meg, a kiszolgáló csak a szünetekben kap hírt.])

A várakozás hosszát a #kod("debounce_", "timeout") állítja. Az Ügyelet keresője így néz ki.

#kodlap([A szűrő és a kereső.], [A szegmenses gomb azonnal küld, a mező szünetben.], "ugyelet/ugyelet/lapok/tabla.py", false, ((0, (("k", "def "), ("f", "szuro"), ("", "() -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.flex("), )), (8, (("", "        rx.segmented_control.root("), )), (12, (("", "            rx.segmented_control.item("), ("s", "\"Nyitott\""), ("", ", value="), ("s", "\"nyitott\""), ("", "),"), )), (12, (("", "            rx.segmented_control.item("), ("s", "\"Új\""), ("", ", value="), ("s", "\"uj\""), ("", "),"), )), (12, (("", "            rx.segmented_control.item("), ("s", "\"Kész\""), ("", ", value="), ("s", "\"kesz\""), ("", "),"), )), (12, (("", "            rx.segmented_control.item("), ("s", "\"Mind\""), ("", ", value="), ("s", "\"mind\""), ("", "),"), )), (12, (("", "            value=Tabla.szuro,"), )), (12, (("", "            on_change=Tabla.szur,"), )), (8, (("", "        ),"), )), (8, (("", "        rx.input("), )), (12, (("", "            rx.input.slot(rx.icon("), ("s", "\"search\""), ("", ", size="), ("n", "16"), ("", ")),"), )), (12, (("", "            placeholder="), ("s", "\"Keresés címben, helyben\""), ("", ","), )), (12, (("", "            value=Tabla.keres,"), )), (12, (("", "            on_change=Tabla.keress,"), )), (12, (("", "            debounce_timeout="), ("n", "300"), ("", ","), )), (12, (("t", "            type"), ("", "="), ("s", "\"search\""), ("", ","), )), (12, (("", "            aria_label="), ("s", "\"Keresés\""), ("", ","), )), (12, (("", "            flex="), ("s", "\"1\""), ("", ","), )), (12, (("", "            min_width="), ("s", "\"12em\""), ("", ","), )), (8, (("", "        ),"), )), (8, (("", "        spacing="), ("s", "\"3\""), ("", ","), )), (8, (("", "        wrap="), ("s", "\"wrap\""), ("", ","), )), (8, (("", "        margin_bottom="), ("s", "\"var(--space-4)\""), ("", ","), )), (4, (("", "    )"), )),), repl: true)

#doboz([Egy hiba, amely csak újratöltéskor látszik], [Az Ügyelet keresője először csak #kod("on_change") eseményt kapott, #kod("value") nélkül. Működött. De az állapot a kiszolgálón túléli az újratöltést, a mező tartalma nem. Az újratöltött lapon üres volt a kereső, a tábla mégis szűrt maradt. A #kod("value") ezt is megoldja: a mező azt mutatja, ami az állapotban van.])

== Az ellenőrzés két helye

A böngésző is tud ellenőrizni: #kod("required"), #kod("max_length"), #kod("type=\"email\""). Gyors és barátságos, de csak segítség. Aki megkerüli a lapot, azt nem állítja meg. Ugyanazt a kiszolgálón újra meg kell nézni.

#kodlap([A bejelentés fogadása.], [A hibák szótárba kerülnek, mezőnként, és az űrlap a mező alá írja őket.], "ugyelet/ugyelet/allapot/bejelentes.py", false, ((0, (("k", "import "), ("", "asyncio"), )), (0, (("k", "from "), ("", "typing "), ("k", "import "), ("", "NotRequired, TypedDict"), )), (0, ()), (0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("k", "from "), ("", "..adat "), ("k", "import "), ("", "esetek, kepek"), )), (0, (("k", "from "), ("", ".belepes "), ("k", "import "), ("", "Belepes"), )), (0, (("k", "from "), ("", ".hirdeto "), ("k", "import "), ("", "Hirdeto"), )), (0, ()), (0, (("", "HELYEK = ["), ("s", "\"A lépcsőház\""), ("", ", "), ("s", "\"B lépcsőház\""), ("", ", "), ("s", "\"C lépcsőház\""), ("", ", "), ("s", "\"Pince\""), ("", ", "), ("s", "\"Padlás\""), ("", ", "), ("s", "\"Udvar\""), ("", ", "), ("s", "\"Porta\""), ("", "]"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Lap"), ("", "(TypedDict):"), )), (4, (("", "    cim: "), ("t", "str"), )), (4, (("", "    hely: "), ("t", "str"), )), (4, (("", "    leiras: "), ("t", "str"), )), (4, (("", "    surgos: NotRequired["), ("t", "bool"), ("", "]"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Bejelentes"), ("", "(rx.State):"), )), (4, (("", "    hibak: rx.Field["), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "]] = rx.field(default_factory="), ("t", "dict"), ("", ")"), )), (4, (("", "    kep: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "elkuld"), ("", "("), ("t", "self"), ("", ", lap: Lap):"), )), (8, (("", "        cim, leiras = lap["), ("s", "\"cim\""), ("", "].strip(), lap["), ("s", "\"leiras\""), ("", "].strip()"), )), (8, (("t", "        self"), ("", ".hibak = {}"), )), (8, (("k", "        if not "), ("n", "3 "), ("", "<= "), ("t", "len"), ("", "(cim) <= "), ("n", "120"), ("", ":"), )), (12, (("t", "            self"), ("", ".hibak["), ("s", "\"cim\""), ("", "] = "), ("s", "\"3 és 120 betű között legyen.\""), )), (8, (("k", "        if "), ("", "lap["), ("s", "\"hely\""), ("", "] "), ("k", "not in "), ("", "HELYEK:"), )), (12, (("t", "            self"), ("", ".hibak["), ("s", "\"hely\""), ("", "] = "), ("s", "\"Válassz a listából.\""), )), (8, (("k", "        if "), ("t", "len"), ("", "(leiras) > "), ("n", "2000"), ("", ":"), )), (12, (("t", "            self"), ("", ".hibak["), ("s", "\"leiras\""), ("", "] = "), ("s", "\"Legfeljebb 2000 betű.\""), )), (8, (("k", "        if "), ("t", "self"), ("", ".hibak:"), )), (12, (("k", "            return "), ("n", "None"), )), (8, (("", "        belepes = "), ("k", "await "), ("t", "self"), ("", ".get_state(Belepes)"), )), (8, (("", "        ember = "), ("k", "await "), ("", "belepes._ki()"), )), (8, (("", "        szam = "), ("k", "await "), ("", "esetek.uj(cim, lap["), ("s", "\"hely\""), ("", "], leiras, surgos="), ("t", "bool"), ("", "(lap.get("), ("s", "\"surgos\""), ("", ")), kep="), ("t", "self"), ("", ".kep, bejelento=ember.id "), ("k", "if "), ("", "ember "), ("k", "else "), ("n", "None"), ("", ")"), )), (8, (("t", "        self"), ("", ".kep = "), ("s", "\"\""), )), (8, (("", "        ("), ("k", "await "), ("t", "self"), ("", ".get_state(Hirdeto)).szol()"), )), (8, (("k", "        return "), ("", "rx.redirect("), ("s", "f\"/eset/{"), ("", "szam"), ("s", "}\""), ("", ")"), )),), repl: true)

Az űrlap oldalán egy kis függvény teszi egymás alá a feliratot, a mezőt és a hibát. A #kod("role=\"alert\"") miatt a felolvasóprogram azonnal kimondja, ha megjelenik.

#kodlap([Felirat, mező, hiba.], [Az #kod("rx.el.label") köré zárja a mezőt, így a szövegre kattintva is a mezőbe kerülsz.], "ugyelet/ugyelet/lapok/bejelentes.py", false, ((0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("k", "from "), ("", "..allapot.bejelentes "), ("k", "import "), ("", "HELYEK, Bejelentes"), )), (0, (("k", "from "), ("", "..elemek.keret "), ("k", "import "), ("", "keret"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "mezo"), ("", "(felirat: "), ("t", "str"), ("", ", nev: "), ("t", "str"), ("", ", bevitel: rx.Component) -> rx.Component:"), )), (4, (("c", "    \"\"\"Felirat, beviteli elem és alatta a hiba, ha van.\"\"\""), )), (4, (("k", "    return "), ("", "rx.el.label("), )), (8, (("", "        rx.text(felirat, weight="), ("s", "\"medium\""), ("", ", size="), ("s", "\"2\""), ("", ", margin_bottom="), ("s", "\"var(--space-1)\""), ("", ", as_="), ("s", "\"div\""), ("", "),"), )), (8, (("", "        bevitel,"), )), (8, (("", "        rx.cond(Bejelentes.hibak.contains(nev), rx.text(Bejelentes.hibak[nev], color_scheme="), ("s", "\"red\""), ("", ", size="), ("s", "\"2\""), ("", ", role="), ("s", "\"alert\""), ("", ")),"), )), (8, (("", "        width="), ("s", "\"100%\""), ("", ","), )), (4, (("", "    )"), )),), repl: true)

#place.flush()
#biz((("15.1", [A #kod("name") tulajdonsággal ellátott mezők a küldéskor egy szótárban érkeznek.]), ("15.2", [A #kod("TypedDict") és az űrlap eltérése fordítási hiba.]), ("15.3", [Az értékhez kötött szövegmező magától késleltetve küld.]),), (("15.4", [Kötött mező csak ott kell, ahol gépelés közben változik valami a lapon.]),), (("15.5", [Háromszáz ezredmásodperc a jó várakozás? Lassan gépelőnek hosszabb volna kényelmes.]),))

#place.flush()
#fejezet(16, "Saját React-darab", [Ha a világ összes gombja közt nincs meg, ami kell.], c: piros)
A React köré sok ezer kész elem készült: naptár, térkép, színválasztó. A Reflex ezeket becsomagolja neked, ha megmondod, hol vannak és mit fogadnak.

== Kész csomag becsomagolása

#kodlap([A #kod("library") az npm-csomag neve, a #kod("tag") a benne lévő komponensé.], [A mezők a tulajdonságai.], "", false, ((0, (("k", "class "), ("t", "SzinValaszto"), ("", "(rx.NoSSRComponent):"), )), (4, (("", "    library = "), ("s", "\"react-colorful\""), )), (4, (("", "    tag = "), ("s", "\"HexColorPicker\""), )), (0, ()), (4, (("", "    color: rx.Var["), ("t", "str"), ("", "]"), )), (4, (("", "    on_change: rx.EventHandler["), ("k", "lambda "), ("", "szin: [szin]]"), )), (0, ()), (0, ()), (0, (("", "szinvalaszto = SzinValaszto.create"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Szin"), ("", "(rx.State):"), )), (4, (("", "    most: "), ("t", "str "), ("", "= "), ("s", "\"#db114b\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "allit"), ("", "("), ("t", "self"), ("", ", szin: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".most = szin"), )), (0, ()), (0, ()), (0, (("", "szinvalaszto(color=Szin.most, on_change=Szin.allit)"), )), (0, (("v", "▸ jsx(HexColorPicker,{color:Szin.most,onChange:((_szin) => (addEvents([(ReflexEvent(\"Szin.allit\", ({ [\"szin\"] : _szin }), ({  })))], [_szin], ({  }))))},)"), )),), repl: true)

Az #kod("rx.", "No", "SSRComponent") azt jelenti, hogy a darab csak a böngészőben készül el, az előre elkészített HTML-ben nincs benne. Azoknál kell, amelyek betöltéskor az ablak méretét kérdezik, vagy másképp a böngészőre támaszkodnak. Ha egy becsomagolt elem #emph[window is not defined] hibával száll el, ezt keresd.

Az #kod("on_change") leírása azt mondja meg, hogy a JavaScript-függvény paramétereiből mi jusson el a Python-kezelőhöz. Itt egy érkezik, a szín, és egy megy tovább.

A csomagot nem kell külön telepíteni. A Reflex a #kod("library") nevéből tudja, mit kérjen. A verziót érdemes rögzíteni: #kod("library = \"react-", "colorful@5.", "6.", "1\""). Enélkül a következő tiszta telepítés más verziót is hozhat.

== Hat sor saját kód

Néha nem csomag kell, csak egy hiányzó mozdulat. Az Ügyeletben ez volt a kérdés: #emph[süss el egy eseményt, amikor egy állapotváltozó értéke megváltozik]. Az elemeknek van #kod("on_mount") eseményük, amikor megjelennek, de „változáskor” nincs.

A React ezt a #kod("useEffect") nevű horoggal tudja: egy függvény, amely lefut, ha a felsorolt értékek valamelyike más lett.~#hiv(43)

#kodlap([Egy elem, amely semmit sem rajzol.], [Az #kod("rx.Fragment") üres keret, a horog dolgozik benne.], "ugyelet/ugyelet/elemek/valtozaskor.py", false, ((0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Valtozaskor"), ("", "(rx.Fragment):"), )), (4, (("c", "    \"\"\"Nem rajzol semmit. Betöltéskor és `mire` minden változásakor elsüti az `on_valtozas` eseményt.\"\"\""), )), (0, ()), (4, (("", "    mire: rx.Var["), ("t", "int"), ("", "]"), )), (4, (("", "    on_valtozas: rx.EventHandler[rx.event.no_args_event_spec]"), )), (0, ()), (4, (("k", "    def "), ("f", "add_imports"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "]:"), )), (8, (("k", "        return "), ("", "{"), ("s", "\"react\""), ("", ": "), ("s", "\"useEffect\""), ("", "}"), )), (0, ()), (4, (("k", "    def "), ("f", "add_hooks"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "list"), ("", "["), ("t", "str "), ("", "| rx.Var]:"), )), (8, (("", "        esemeny = rx.Var.create("), ("t", "self"), ("", ".event_triggers["), ("s", "\"on_valtozas\""), ("", "])"), )), (8, (("k", "        return "), ("", "["), ("s", "f\"useEffect(() => "), ("n", "{{"), ("s", " ({"), ("", "esemeny"), ("s", "!s})(); "), ("n", "}}"), ("s", ", [{"), ("t", "self"), ("", ".mire"), ("s", "!s}]);\""), ("", "]"), )), (0, ()), (0, ()), (0, (("", "valtozaskor = Valtozaskor.create"), )),), repl: true)

Az #kod("rx.", "event.", "no_", "args_", "event_", "spec") jelzi, hogy az esemény adat nélkül érkezik. Az #kod("add_hooks") szövege szó szerint a komponens törzsébe kerül. A #kod("useEffect") második tagja a figyelt értékek listája: ha valamelyik más, mint az előző rajzoláskor, a függvény lefut. A lap megnyitásakor is lefut egyszer, a tábla így kapja meg az első adatait.

#kep("/02_ILLUSZTRACIOK/horog.svg", 126.0mm, "16.1", [A #kod("valtozat") hármasról négyesre lép, a horog észreveszi, és elküldi a #kod("frissit") eseményt. A táblázat csak ezután, külön körben érkezik.])

== Ami nem működött

Előtte egy kézenfekvőbb út: adjunk egy üres elemnek #kod("key") tulajdonságot, amely a változóval együtt változik. A React ilyenkor eldobja az elemet, és újat készít, az új pedig lefuttatja az #kod("on_mount") eseményt.

#kodlap([Szépnek látszik, és nem csinál semmit.], none, "", false, ((0, (("", "rx.fragment(key=Hirdeto.valtozat.to_string(), on_mount=Tabla.frissit)"), )),), repl: true)

A Reflex az állapotot használó elemeket önálló, megjegyzett komponensbe csomagolja, hogy egy változás ne rajzoltassa újra az egész oldalt. Az #kod("on_mount") horga ennek a #emph[burkolónak] a része, a #kod("key") viszont a belsejében lévő elemé. A belső elem kicserélődik, a burkoló marad, és az esemény sosem fut le újra. Hibaüzenet nincs. A böngészőben derült ki, valódi kattintással, a próbák zöldek voltak.

A tanulság nem az, hogy a kulcs rossz. Hanem hogy ami a React szabályai szerint működne, azt a Reflex csomagolása megváltoztathatja. Ilyen trükköt mindig böngészőben próbálj ki.

#doboz([Mielőtt csomagolnál], [Nézd meg, él-⁠e a csomag: mikor volt az utolsó kiadása, hányan használják, jó-⁠e a te React-verziódhoz. Minden becsomagolt darab kód a látogató gépén fut, és hozzáfér mindenhez, amihez a lapod. Úgy válaszd meg, mint egy munkatársat.])

#place.flush()
#biz((("16.1", [A csomagoláshoz egy osztály kell #kod("library") és #kod("tag") mezővel.]), ("16.2", [A böngészőre támaszkodó darab őse a #kod("No", "SSRComponent").]), ("16.3", [Az #kod("on_mount") a burkoló komponens horga, a belső elem kulcsa nem indítja újra.]),), (("16.4", [A rögzített verziójú csomag kevesebb meglepetést okoz.]),), (("16.5", [Megmarad-⁠e a burkolás mai rendje a következő kiadásokban?]),))

#place.flush()
#fejezet(17, "Saját elemek", [Először függvény. Aztán, ha van rá ok, #kod("rx.memo").], c: piros)
A felület ismétlődik: fejléc, kártya, jelvény, sor. A Reflexben ezek újrahasznosításához nem kell semmit tanulnod, mert az elem függvény, és te is írhatsz függvényt.

#kodlap([Egy kártya, amelyet bárhonnan meghívhatsz.], [A csillagos paraméter a gyerekeké.], "", false, ((0, (("k", "def "), ("f", "kartya"), ("", "(cim: "), ("t", "str"), ("", ", *tartalom, **egyeb) -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.card(rx.heading(cim, size="), ("s", "\"4\""), ("", "), *tartalom, **egyeb)"), )), (0, ()), (0, ()), (0, (("", "kartya("), ("s", "\"Lift\""), ("", ", rx.text("), ("s", "\"Megállt.\""), ("", "), width="), ("s", "\"20em\""), ("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesCard,"), ("v", ""), ("v", "{css:("), ("v", ""), ("v", "{ [\"width\"] : \"20em\" })},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesHeading,"), ("v", ""), ("v", "{size:\"4\"},"), ("v", ""), ("v", "\"Lift\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"Megállt."), ("v", ""), ("v", "\"))"), )),), repl: true)

A #kod("**egyeb") továbbadja, amire most nem gondoltál. Így a hívó adhat szélességet, azonosítót vagy eseményt anélkül, hogy a függvényt bővítenéd.

A paraméter lehet sima szöveg és állapotváltozó is. A függvény törzsében ne döntsd el Python-#kod("if")-fel, amit a változó tud csak.

#kodlap([Egyik hívás állandóval, másik változóval.], [A #kod("cond") mindkettővel elboldogul.], "", false, ((0, (("k", "class "), ("t", "Haz"), ("", "(rx.State):"), )), (4, (("", "    nyitott: "), ("t", "int "), ("", "= "), ("n", "3"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "szamlap"), ("", "(felirat: "), ("t", "str"), ("", ", ertek) -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.vstack(rx.text(felirat), rx.heading(ertek), rx.cond(ertek > "), ("n", "0"), ("", ", rx.badge("), ("s", "\"van teendő\""), ("", ")))"), )), (0, ()), (0, ()), (0, (("", "szamlap("), ("s", "\"Nyitott eset\""), ("", ", Haz.nyitott)"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"column\","), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"Nyitott eset\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesHeading,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "Haz."), ("v", ""), ("v", "nyitott),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "Haz."), ("v", ""), ("v", "nyitott > 0)?("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesBadge,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "\"van teendő\"))):("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", ")))))"), )),), repl: true)

#kodlap([Az Ügyelet kerete.], [Minden lap ezt hívja, ezért a fejléc egy helyen él.], "ugyelet/ugyelet/elemek/keret.py", false, ((0, (("k", "from "), ("", "typing "), ("k", "import "), ("", "Literal"), )), (0, ()), (0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("k", "from "), ("", "..allapot.belepes "), ("k", "import "), ("", "Belepes"), )), (0, (("k", "from "), ("", "..allapot.hirdeto "), ("k", "import "), ("", "Hirdeto"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "menupont"), ("", "(felirat: "), ("t", "str"), ("", ", hova: "), ("t", "str"), ("", ") -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.link(felirat, href=hova, weight="), ("s", "\"medium\""), ("", ", high_contrast="), ("n", "True"), ("", ")"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "fejlec"), ("", "() -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.flex("), )), (8, (("", "        rx.link(rx.heading("), ("s", "\"Ügyelet\""), ("", ", size="), ("s", "\"6\""), ("", ", as_="), ("s", "\"span\""), ("", "), href="), ("s", "\"/\""), ("", ", underline="), ("s", "\"none\""), ("", "),"), )), (8, (("", "        rx.flex("), )), (12, (("", "            menupont("), ("s", "\"Tábla\""), ("", ", "), ("s", "\"/\""), ("", "),"), )), (12, (("", "            menupont("), ("s", "\"Bejelentés\""), ("", ", "), ("s", "\"/bejelentes\""), ("", "),"), )), (12, (("", "            menupont("), ("s", "\"Számok\""), ("", ", "), ("s", "\"/szamok\""), ("", "),"), )), (12, (("", "            spacing="), ("s", "\"4\""), ("", ","), )), (8, (("", "        ),"), )), (8, (("", "        rx.spacer(),"), )), (8, (("", "        rx.cond("), )), (12, (("", "            Belepes.nev,"), )), (12, (("", "            rx.flex(rx.text(Belepes.nev), rx.button("), ("s", "\"Kilépés\""), ("", ", variant="), ("s", "\"soft\""), ("", ", size="), ("s", "\"1\""), ("", ", on_click=Belepes.kilep), spacing="), ("s", "\"3\""), ("", ", align="), ("s", "\"center\""), ("", "),"), )), (12, (("", "            rx.link("), ("s", "\"Belépés\""), ("", ", href="), ("s", "\"/belepes\""), ("", "),"), )), (8, (("", "        ),"), )), (8, (("", "        rx.color_mode.button(size="), ("s", "\"2\""), ("", ", variant="), ("s", "\"ghost\""), ("", ", aria_label="), ("s", "\"Világos vagy sötét\""), ("", "),"), )), (8, (("", "        spacing="), ("s", "\"5\""), ("", ","), )), (8, (("", "        align="), ("s", "\"center\""), ("", ","), )), (8, (("", "        wrap="), ("s", "\"wrap\""), ("", ","), )), (8, (("", "        padding_y="), ("s", "\"var(--space-4)\""), ("", ","), )), (4, (("", "    )"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "keret"), ("", "(cim: "), ("t", "str"), ("", ", *tartalom: rx.Component, szeles: Literal["), ("s", "\"1\""), ("", ", "), ("s", "\"2\""), ("", ", "), ("s", "\"3\""), ("", ", "), ("s", "\"4\""), ("", "] = "), ("s", "\"3\""), ("", ") -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.container("), )), (8, (("", "        fejlec(),"), )), (8, (("", "        rx.el.main(rx.heading(cim, size="), ("s", "\"7\""), ("", ", margin_bottom="), ("s", "\"var(--space-4)\""), ("", "), *tartalom),"), )), (8, (("", "        size=szeles,"), )), (8, (("", "        padding_bottom="), ("s", "\"var(--space-8)\""), ("", ","), )), (8, (("", "        on_mount=Hirdeto.csatlakozik,"), )), (4, (("", "    )"), )),), repl: true)

== Az oldal burka

Ha sok oldalnak közös a kerete, dekorátor is lehet belőle: olyan függvény, amely egy másikat körülvesz.

#kodlap([A #kod("keretes") dekorátor: a lap csak a saját dolgát írja le.], none, "", false, ((0, (("k", "import "), ("", "functools"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "keretes"), ("", "(fv):"), )), (4, (("a", "    @functools"), ("", ".wraps(fv)"), )), (4, (("k", "    def "), ("f", "burok"), ("", "():"), )), (8, (("k", "        return "), ("", "rx.container(rx.heading("), ("s", "\"Ügyelet\""), ("", "), fv())"), )), (0, ()), (4, (("k", "    return "), ("", "burok"), )), (0, ()), (0, ()), (0, (("a", "@keretes"), )), (0, (("k", "def "), ("f", "rolunk"), ("", "():"), )), (4, (("k", "    return "), ("", "rx.text("), ("s", "\"Egy ház, öt ember.\""), ("", ")"), )), (0, ()), (0, ()), (0, (("", "rolunk()"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesContainer,"), ("v", ""), ("v", "{css:("), ("v", ""), ("v", "{ [\"padding\"] : \"16px\" }),"), ("v", ""), ("v", "size:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesHeading,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "\"Ügyelet\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"Egy ház, öt ember."), ("v", ""), ("v", "\"))"), )),), repl: true)

A #kod("functools.", "wraps") itt nem illem dolga: a Reflex a függvény nevéből is készíthet útvonalat, és #kod("wraps") nélkül minden oldal neve #kod("burok") volna.

== Mikor kell az #kod("rx.memo")?

A függvény beolvad az oldalba: ahányszor hívod, annyi példány készül a JavaScriptben. Az #kod("rx.memo") ezzel szemben egyetlen valódi React-komponenst készít, és a hívások arra hivatkoznak.

#kodlap([A paraméterek típusa #kod("rx.Var[…]").], [Az elemben belül is változók.], "", false, ((0, (("a", "@rx"), ("", ".memo"), )), (0, (("k", "def "), ("f", "esetsor"), ("", "(cim: rx.Var["), ("t", "str"), ("", "], surgos: rx.Var["), ("t", "bool"), ("", "]) -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.hstack(rx.text(cim), rx.cond(surgos, rx.badge("), ("s", "\"sürgős\""), ("", ")))"), )), (0, ()), (0, ()), (0, (("", "esetsor(cim="), ("s", "\"Lift\""), ("", ", surgos="), ("n", "True"), ("", ")"), )), (0, (("v", "▸ jsx(Esetsor_19bd640e,{cim:\"Lift\",surgos:true},)"), )),), repl: true)

Három okból érdemes hozzányúlni.

#strong[Sokszor szerepel.] Kisebb lesz a letöltött program, mert a leírás egyszer van benne.

#strong[Drága kirajzolni.] A React csak akkor nyúl hozzá, ha a paraméterei változtak.

#strong[Saját helyi állapota van.] A 28. fejezet névtelen #kod("client_state") változója a memóhoz kötődik, így egy lista minden sora külön-külön nyitható.

#tabla([Melyiket?], ([helyzet], [eszköz],), (([egyszer-kétszer szerepel], [függvény],), ([listában, soronként egy], [#kod("rx.memo")],), ([saját kiszolgálói állapota van példányonként], [#kod("rx.", "Component", "State"), 24. fejezet],), ([kész React-csomag], [#kod("rx.Component"), 16. fejezet],),), (70.19, 55.81,), egyben: true)

A Reflex magától is használja ezt a módszert: az állapotot olvasó elemeket külön komponensbe teszi, hogy egy szám változásakor ne az egész oldal rajzolódjon újra. Ezt #kod("auto_memoize") néven a beállításokban ki is kapcsolhatod, de okod nem nagyon lesz rá.

#place.flush()
#biz((("17.1", [Az elem függvény, ezért a sajátod is az lehet.]), ("17.2", [Az #kod("rx.memo") egyszer kerül a letöltött programba, és csak a paraméterei változásakor rajzolódik újra.]), ("17.3", [A paraméterei változók.]),), (("17.4", [Kezdésnek mindig a sima függvény a jó.]),), (("17.5", [Hol az a listahossz, ahonnan a memó már mérhetően számít? Gépfüggő, a saját listádon mérd.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Harmadik rész], [A gerincvelő], 3, tenger, ((18, [Állapot]), (19, [Műveletek változókkal]), (20, [Számított változók]), (21, [Ami a kiszolgálón marad]), (22, [Több osztály, egy fa]), (23, [Mi számít változásnak?]), (24, [Elem saját állapottal]),))

#fejezet(18, "Állapot", [Minden, amit a program egy látogatóról tud, egyetlen osztályban.], c: tenger)
Az állapot a Reflex gerincvelője. Ide fut be minden esemény, itt dől el, mi legyen, és innen indul a válasz. Kívülről közönséges Python-osztály, de van néhány szabálya.

#kodlap([Négy mező, négy típus.], [Alapérték nélkül a típus „üres” értéke jár: nulla, üres szöveg, üres lista.], "", false, ((0, (("k", "class "), ("t", "Haz"), ("", "(rx.State):"), )), (4, (("", "    nev: "), ("t", "str "), ("", "= "), ("s", "\"Bodza utca 12.\""), )), (4, (("", "    lakasok: "), ("t", "int"), )), (4, (("", "    emeletek: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = ["), ("s", "\"földszint\""), ("", ", "), ("s", "\"első\""), ("", ", "), ("s", "\"második\""), ("", "]"), )), (4, (("", "    kapcsolat: "), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "] = {"), ("s", "\"porta\""), ("", ": "), ("s", "\"101\""), ("", "}"), )), (0, ()), (0, ()), (0, (("t", "print"), ("", "(Haz.get_fields()["), ("s", "\"lakasok\""), ("", "].default_value())"), )), (0, (("v", "▸ 0"), )),), repl: true)

== Mi lehet mező?

Ami a böngészőbe is eljut, annak JSON-ná kell válnia. Szám, szöveg, logikai érték, #kod("None"), lista, szótár, halmaz, dátum, adatosztály, felsorolás: ezeket a Reflex ismeri. Mást, például egy adatbázis-kapcsolatot vagy egy nyitott fájlt, nem lehet elküldeni.

#kodlap([A típus számít.], [A rossz típusú értékadásnál a Reflex figyelmeztetést ír a naplóba, de nem állít meg.], "", false, ((0, (("k", "class "), ("t", "Mero"), ("", "(rx.State):"), )), (4, (("", "    ertek: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "rossz"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".ertek = "), ("s", "\"tizenkettő\""), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Mero.rossz)"), )), (0, (("v", "▸ Expected field 'Mero.ertek' to receive type '<class 'int'>', but got 'tizenkettő' of type '<class 'str'>'."), )), (0, (("v", "▸ delta: Mero {\"ertek\": \"tizenkettő\"}"), )),), repl: true)

Az érték átment, szövegként. A figyelmeztetés a kiszolgáló naplójában jelenik meg, a böngészőben pedig a számnak hitt szöveg furcsaságokat okoz. Ezért kell a kívülről jövő adatot átalakítani, #emph[mielőtt] mezőbe kerül.

== Fülenként egy

A Reflex egysége nem a felhasználó, hanem a #emph[böngészőfül]. Ha ugyanaz az ember két lapot nyit, két állapota lesz. Ez először furcsa, aztán magától értetődő: az egyik lapon szűr, a másikon nem.

Ha valaminek emberenként egynek kell lennie, az nem állapotba való, hanem adatbázisba vagy a böngésző tárolójába. Ha mindenkinek közös, arra a 31. fejezet közös állapota szolgál.

#kodlap([Két fül, két külön állapot, akkor is, ha ugyanaz az ember ül előttük.], none, "", false, ((0, (("k", "class "), ("t", "Jegyzet"), ("", "(rx.State):"), )), (4, (("", "    sorok: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = []"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ir"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".sorok.append(mit)"), )), (0, ()), (0, ()), (0, (("", "egyik, masik = Ful(nev="), ("s", "\"egyik\""), ("", "), Ful(nev="), ("s", "\"másik\""), ("", ")"), )), (0, (("", "egyik(Jegyzet.ir("), ("s", "\"tej\""), ("", "))"), )), (0, (("", "masik(Jegyzet.ir("), ("s", "\"kenyér\""), ("", "))"), )), (0, (("", "egyik(Jegyzet.ir("), ("s", "\"vaj\""), ("", "))"), )), (0, (("v", "▸ [egyik] delta: Jegyzet {\"sorok\": [\"tej\"]}"), )), (0, (("v", "▸ [másik] delta: Jegyzet {\"sorok\": [\"kenyér\"]}"), )), (0, (("v", "▸ [egyik] delta: Jegyzet {\"sorok\": [\"tej\", \"vaj\"]}"), )),), repl: true)

Van itt egy apróság, amely Pythonban csapda volna: a #kod("[]") alapérték. Közönséges osztálynál minden példány ugyanazt az egy listát kapná, és a két fül egymás jegyzeteit látná. A Reflex minden fülnek saját másolatot ad.

#kep("/02_ILLUSZTRACIOK/gerinc.svg", 126.0mm, "18.1", [Egy kiszolgáló, három fül. Mindegyik ugyanabból a tervből készült, de saját példánya van, és a példányok nem látják egymást.])

== Ami az osztályon van, és ami a példányon

Kívülről, az oldalfüggvényben az osztályt használod: #kod("Haz.nev"). Ez változó, leírás. Belülről, a kezelőben a #kod("self.nev") az igazi érték. Az osztályon kívülről állítani nem lehet, mert nem volna kié.

#kodlap([A Reflex megmondja, mi volna a helyes út, ha az alapértéket akarod módosítani.], none, "", false, ((0, (("", "Haz.nev = "), ("s", "\"Másik utca 1.\""), )), (0, (("e", "▸ TypeError: 'nev' is a state var of Haz; assigning it on the class would replace the var. Set its default with Haz.__fields__['nev'].set_default(...), or declare class-level config as ClassVar."), )),), repl: true)

#kodlap([Az állandó, amely nem változik és nem is megy a böngészőbe, #kod("ClassVar").], none, "", false, ((0, (("k", "from "), ("", "typing "), ("k", "import "), ("", "ClassVar"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Lift"), ("", "(rx.State):"), )), (4, (("", "    TEHERBIRAS: ClassVar["), ("t", "int"), ("", "] = "), ("n", "320"), )), (4, (("", "    utasok: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "beszall"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("k", "        if "), ("", "("), ("t", "self"), ("", ".utasok + "), ("n", "1"), ("", ") * "), ("n", "80 "), ("", "<= "), ("t", "self"), ("", ".TEHERBIRAS:"), )), (12, (("t", "            self"), ("", ".utasok += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Lift.beszall)"), )), (0, (("v", "▸ delta: Lift {\"utasok\": 1}"), )),), repl: true)

== Meddig él?

Az állapot az első eseménynél születik, és a kiszolgáló őrzi. Alapbeállításban a memóriában és a lemezen, a #kod(".states") mappában, egy óráig a legutolsó használat után.~#hiv(26) Ha a fül egy óra múlva jelentkezik, új állapotot kap, az alapértékekkel.

A #kod("self.reset()") ugyanezt teszi azonnal, egyetlen osztályra. Kilépéskor hasznos: az Ügyelet ezzel felejti el a nevet és a szerepet.

#place.flush()
#biz((("18.1", [Az állapot böngészőfülenként külön példány.]), ("18.2", [A változtatható alapértéket minden fül saját másolatban kapja.]), ("18.3", [A rossz típusú értékadás figyelmeztetés, nem hiba.]), ("18.4", [A #kod("ClassVar") nem jut a böngészőbe.]),), (("18.5", [Az állapotban tartott adat legyen kevés és könnyen újraépíthető.]),), (("18.6", [Egy óra a jó élettartam? Műszakban dolgozóknak rövid, nyilvános gépen hosszú.]),))

#place.flush()
#fejezet(19, "Műveletek változókkal", [Python-jelek, amelyekből JavaScript lesz.], c: tenger)
Az állapot egy mezője a felületen változó, a Reflex szavával #emph[var]. Számolni lehet vele, szöveget lehet belőle fűzni, listát lehet szeletelni. De semmi sem számolódik ki most: minden művelet egy újabb darab JavaScriptet ír.

#kodlap([Számok.], [A műveletek sorrendjét a Reflex zárójelekkel őrzi meg.], "", false, ((0, (("k", "class "), ("t", "Ar"), ("", "(rx.State):"), )), (4, (("", "    netto: "), ("t", "int "), ("", "= "), ("n", "1500"), )), (4, (("", "    db: "), ("t", "int "), ("", "= "), ("n", "3"), )), (4, (("", "    nev: "), ("t", "str "), ("", "= "), ("s", "\"Lámpa\""), )), (4, (("", "    cimkek: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = ["), ("s", "\"új\""), ("", ", "), ("s", "\"sürgős\""), ("", "]"), )), (0, ()), (0, ()), (0, (("", "Ar.netto * Ar.db * "), ("n", "1.27"), )), (0, (("v", "▸ ((Ar.netto * Ar.db) * 1.27)"), )), (0, ()), (0, (("", "Ar.netto // "), ("n", "1000"), )), (0, (("v", "▸ Math.floor(Ar.netto / 1000)"), )), (0, ()), (0, (("", "Ar.db % "), ("n", "2 "), ("", "== "), ("n", "0"), )), (0, (("v", "▸ (pyMod(Ar.db, 2)?.valueOf?.() === 0?.valueOf?.())"), )),), repl: true)

Az utolsó kettőnél látszik, mennyit dolgozik a háttérben. A Python lefelé kerekít osztásnál, a JavaScript nem ismer ilyen osztást. A maradék negatív számoknál a két nyelvben mást ad. A Reflex 0.12 óta a Python szabályait követi.~#hiv(42)

== Szövegek

#kodlap([Az #kod("f\"…\"") alak működik, és rövidebb, mint az összeadás.], none, "", false, ((0, (("", "Ar.nev.upper()"), )), (0, (("v", "▸ Ar.nev.toUpperCase()"), )), (0, ()), (0, (("", "rx.text("), ("s", "f\"{"), ("", "Ar.nev"), ("s", "}, {"), ("", "Ar.db"), ("s", "} darab\""), ("", ")"), )), (0, (("v", "▸ jsx(RadixThemesText,{as:\"p\"},(Ar.nev+\", \"+Ar.db+\" darab\"))"), )),), repl: true)

Az #kod("f") előtagos szöveg csak #emph[elemen belül] olvasható szépen. Ha kiírod magában, furcsa jeleket látsz: a Reflex így jelöli meg, hol van benne változó, és az elem készítésekor bontja ki.

#tabla([Szövegműveletek], ([művelet], [mit ad],), (([#kod(".upper()"), #kod(".lower()"), #kod(".capitalize()")], [nagybetű, kisbetű, nagy kezdőbetű],), ([#kod(".contains(\"x\")")], [benne van-⁠e],), ([#kod(".startswith(\"x\")"), #kod(".endswith(\"x\")")], [eleje, vége],), ([#kod(".split(\",\")")], [lista],), ([#kod(".strip()")], [szélső szóközök nélkül],), ([#kod(".length()")], [hány betű],),), (63.00, 63.00,), egyben: true)

== Listák és szótárak

#kodlap([Elem, szelet, hossz, összefűzés.], [A negatív sorszám hátulról számol, mint a Pythonban.], "", false, ((0, (("", "Ar.cimkek[-"), ("n", "1"), ("", "]"), )), (0, (("v", "▸ Ar.cimkek?.at?.(-1)"), )), (0, ()), (0, (("", "Ar.cimkek[:"), ("n", "1"), ("", "]"), )), (0, (("v", "▸ Ar.cimkek.slice(undefined, 1)"), )), (0, ()), (0, (("", "Ar.cimkek.join("), ("s", "\", \""), ("", ")"), )), (0, (("v", "▸ Ar.cimkek.join(\", \")"), )),), repl: true)

A #kod(".reverse()") új listát ad, nem forgatja meg a régit. Az #kod("rx.", "Var.", "range(5)") öt számot készít a böngészőben, ha ismételni kell valamit.

== Számok szépen

#kodlap([A Python #kod("round") függvénye a változón is működik.], none, "", false, ((0, (("t", "round"), ("", "(Ar.netto * "), ("n", "1.27"), ("", ", "), ("n", "1"), ("", ")"), )), (0, (("v", "▸ (+(Ar.netto * 1.27).toFixed(1))"), )),), repl: true)

A magyar ezrestagolás nincs beépítve. Két tiszta megoldás van: számított változóban Pythonnal készíted el a szöveget, ami a 20. fejezet anyaga, vagy a böngésző saját formázóját hívod meg egy sor JavaScripttel.

#kodlap([Kész JavaScript-kifejezés, amelybe a változót behelyettesítjük.], [A #kod("to(str)") megmondja a típusát.], "", false, ((0, (("", "rx.Var("), ("s", "f\"new Intl.NumberFormat('hu-HU').format({"), ("", "Ar.netto"), ("s", "!s})\""), ("", ").to("), ("t", "str"), ("", ")"), )), (0, (("v", "▸ new Intl.NumberFormat('hu-HU').format(Ar.netto)"), )),), repl: true)

Ezzel az ajtóval óvatosan. Ami a zárójelek közé kerül, az szó szerint a programba íródik. Kívülről jövő szöveget sose fűzz bele, a 42. fejezetben van példa arra, mi lesz belőle.

== Típus nélkül nincs művelet

#kodlap([Szöveget és számot nem ad össze, ahogy a Python sem.], none, "", false, ((0, (("", "Ar.nev + Ar.db"), )), (0, (("e", "▸ VarTypeError: Unsupported Operand type(s) for +: StringCastedVar, NumberCastedVar"), )),), repl: true)

#kodlap([A Reflex tudja, mit lehet egy típussal.], [Amit nem, arra hibát ad, fordításkor.], "", false, ((0, (("", "Ar.db.upper()"), )), (0, (("e", "▸ VarAttributeError: The State var Ar.db of type <class 'int'> has no attribute 'upper' or may have been annotated wrongly."), )),), repl: true)

Ha a típus elveszett, például mert egy szótárban vegyes értékek vannak, a #kod(".to(int)") megmondja. Nem alakít át semmit, csak ígéret: #emph[ez szám lesz]. Ha nem az, a hiba a látogatónál jön elő.

#tevhit(1, [„A változóval végzett művelet a kiszolgálón fut, és újra elküldi az eredményt.”], [A művelet a böngészőben fut. A #kod("darab * 2") kifejezéshez csak a #kod("darab") utazik, a szorzást a látogató gépe végzi.])

#kep("/02_ILLUSZTRACIOK/muveletek.svg", 126.0mm, "19.1", [Egy kifejezés útja: Pythonban írod, JavaScript lesz belőle, és a böngésző számolja újra, valahányszor a benne lévő változó módosul.])

== Hol a határ?

Amíg egy művelet egy sorban olvasható, jó helyen van a felületen. Ha már magyarázni kell, vagy két helyen ismétled, költöztesd az állapotba, számított változónak.

#place.flush()
#biz((("19.1", [A változókon végzett műveletből JavaScript lesz, és a böngésző számolja ki.]), ("19.2", [A 0.12 óta az osztás, a maradék és az összehasonlítás a Python szabályait követi.]), ("19.3", [A típushibák egy része fordításkor kiderül.]),), (("19.4", [A rövid műveletnek a felületen, a hosszúnak a számított változóban a helye.]),), (("19.5", [Bekerül-⁠e a Reflexbe a nyelvfüggő számformázás?]),))

#place.flush()
#fejezet(20, "Számított változók", [Érték, amelyet senki nem állít be. A többiből következik.], c: tenger)
A nettó árból és a darabszámból következik a végösszeg. Ha külön mezőben tartod, két helyen kell karbantartani, és egyszer elfelejted. A számított változó függvény, amely a felületen mezőnek látszik.

#kodlap([Az #kod("@rx.var") a függvényből változót csinál.], [A visszatérési típus kötelező.], "", false, ((0, (("k", "class "), ("t", "Kosar"), ("", "(rx.State):"), )), (4, (("", "    netto: "), ("t", "int "), ("", "= "), ("n", "1500"), )), (4, (("", "    db: "), ("t", "int "), ("", "= "), ("n", "1"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "brutto"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "str"), ("", ":"), )), (8, (("k", "        return "), ("s", "f\"{"), ("t", "round"), ("", "("), ("t", "self"), ("", ".netto * "), ("t", "self"), ("", ".db * "), ("n", "1.27"), ("", ")"), ("s", ":,} Ft\""), ("", ".replace("), ("s", "\",\""), ("", ", "), ("s", "\" \""), ("", ")"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "tobb"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".db += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Kosar.tobb)"), )), (0, (("v", "▸ delta: Kosar {\"db\": 2, \"brutto\": \"3 810 Ft\"}"), )),), repl: true)

A delta két mezőt vitt: a darabot, amelyet átírtunk, és a bruttót, amely ettől más lett. Senki nem szólt neki.

== Honnan tudja?

A Reflex az osztály elkészültekor megnézi a függvény lefordított bájtkódját, és kiírja magának, melyik #kod("self")-es mezőket olvassa. Amikor egy ilyen mező módosul, a számított érték elévül, és a következő küldés előtt újraszámolódik.~#hiv(26)

#kodlap([A #kod("Kosar") osztály névsora: ha ez a mező változik, azokat kell újraszámolni.], none, "", false, ((0, (("k", "for "), ("", "mezo, kik "), ("k", "in "), ("t", "sorted"), ("", "(Kosar._var_dependencies.items()):"), )), (4, (("t", "    print"), ("", "(mezo, "), ("s", "\"→\""), ("", ", "), ("s", "\", \""), ("", ".join(nev "), ("k", "for "), ("", "_, nev "), ("k", "in "), ("", "kik))"), )), (0, (("v", "▸ db → brutto"), )), (0, (("v", "▸ netto → brutto"), )),), repl: true)

Amíg a függőségei nem változnak, a függvény nem fut le újra. Ez alapbeállítás.

#kodlap([Négy esemény, három számolás.], [Az első a lap megnyitásakor, a másik kettő az #kod("a") változásakor.], "", false, ((0, (("k", "class "), ("t", "Szamol"), ("", "(rx.State):"), )), (4, (("", "    a: "), ("t", "int "), ("", "= "), ("n", "0"), )), (4, (("", "    mas: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "ketszer"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "int"), ("", ":"), )), (8, (("t", "        print"), ("", "("), ("s", "\"  számolok\""), ("", ")"), )), (8, (("k", "        return "), ("t", "self"), ("", ".a * "), ("n", "2"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "novel_a"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".a += "), ("n", "1"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "novel_mas"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".mas += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Szamol.novel_mas, Szamol.novel_a, Szamol.novel_mas, Szamol.novel_a)"), )), (0, (("v", "▸   számolok"), )), (0, (("v", "▸ delta: Szamol {\"mas\": 1}"), )), (0, (("v", "▸   számolok"), )), (0, (("v", "▸ delta: Szamol {\"a\": 1, \"ketszer\": 2}"), )), (0, (("v", "▸ delta: Szamol {\"mas\": 2}"), )), (0, (("v", "▸   számolok"), )), (0, (("v", "▸ delta: Szamol {\"a\": 2, \"ketszer\": 4}"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/fuggosegek.svg", 126.0mm, "20.1", [Két mező, két számított érték. A nyíl azt mutatja, ki kitől függ; a színes út az, ami az #kod("a") változásakor újraszámolódik.])

== Amit nem vesz észre

A függvény kívülről is olvashat: fájlt, órát, adatbázist. Ezek változásáról a Reflex nem tud, ezért az érték örökre a régi marad.

#kodlap([Az eszköz hőmérséklete a világban változik, nem az állapotban.], [Az első érték beragad.], "", false, ((0, (("k", "import "), ("", "itertools"), )), (0, ()), (0, (("", "homero = itertools.count("), ("n", "20"), ("", ")"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Kazan"), ("", "(rx.State):"), )), (4, (("", "    kerdes: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "beragadt"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "int"), ("", ":"), )), (8, (("k", "        return "), ("t", "next"), ("", "(homero)"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var(cache="), ("n", "False"), ("", ")"), )), (4, (("k", "    def "), ("f", "friss"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "int"), ("", ":"), )), (8, (("k", "        return "), ("t", "next"), ("", "(homero)"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "kerdez"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".kerdes += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Kazan.kerdez, Kazan.kerdez, Kazan.kerdez)"), )), (0, (("v", "▸ delta: Kazan {\"kerdes\": 1, \"friss\": 24}"), )), (0, (("v", "▸ delta: Kazan {\"kerdes\": 2, \"friss\": 25}"), )), (0, (("v", "▸ delta: Kazan {\"kerdes\": 3, \"friss\": 26}"), )),), repl: true)

A #kod("cache=False") minden eseménynél újraszámol, #emph[bármelyik] esemény legyen is az. Lassú függvénynél ez az egész lapot lassítja. A jobb megoldás legtöbbször az, hogy nem számított változót használsz, hanem egy eseményt, amely frissít egy mezőt.

#doboz([A számított változó ne kérdezzen adatbázist], [Megteheti, #kod("async") függvénnyel akár szépen is. De a futását nem te időzíted, hanem a függőségei. Az Ügyelet első változata így kérte le a táblát, és kiderült, hogy a lekérdezés minden egyes eseménynél lefutott, a világos-sötét kapcsolót kivéve. A teljes történet a 31. fejezetben van.])

== Szűrt lista

A leghálásabb felhasználás: egy lista és egy szűrő.

#kodlap([A felület a #kod("latszik") listát rajzolja.], [A teljes lista is a böngészőbe megy, mert nincs elrejtve.], "", false, ((0, (("k", "class "), ("t", "Lakok"), ("", "(rx.State):"), )), (4, (("", "    mind: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = ["), ("s", "\"Szabó Réka\""), ("", ", "), ("s", "\"Balla Ákos\""), ("", ", "), ("s", "\"Nyári Emese\""), ("", "]"), )), (4, (("", "    keres: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "latszik"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "list"), ("", "["), ("t", "str"), ("", "]:"), )), (8, (("k", "        return "), ("", "[n "), ("k", "for "), ("", "n "), ("k", "in "), ("t", "self"), ("", ".mind "), ("k", "if "), ("t", "self"), ("", ".keres.lower() "), ("k", "in "), ("", "n.lower()]"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ir"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".keres = mit"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Lakok.ir("), ("s", "\"ba\""), ("", "))"), )), (0, (("v", "▸ delta: Lakok {\"keres\": \"ba\", \"latszik\": [\"Balla Ákos\"]}"), )),), repl: true)

A megjegyzés a képaláírásban fontos. A #kod("mind") mező a kezdőértékével együtt ott van minden látogatónál. Ha a listában olyasmi van, amit nem láthat, aláhúzás kell elé. Ez a következő fejezet.

#place.flush()
#biz((("20.1", [A számított változó a függőségei változásakor számolódik újra, és a deltával megy.]), ("20.2", [A függőségeket a Reflex a bájtkódból olvassa ki.]), ("20.3", [Külső adat változását nem veszi észre, a #kod("cache=False") minden eseménynél futtat.]),), (("20.4", [Néhány ezer elemig a szűrés így gyors.]),), (("20.5", [Mennyire megbízható a függőségek kiolvasása bonyolult, egymást hívó függvényeknél? Kétes esetben a #kod("deps") paraméterrel te is megadhatod.]),))

#place.flush()
#fejezet(21, "Ami a kiszolgálón marad", [Egy aláhúzás, és a böngésző sose hall róla.], c: tenger)
A látható mező a böngészőé is. A kezdőértéke benne van a letöltött programban, a változásai átmennek a dróton. Akkor is, ha egyetlen oldal sem mutatja.

#kodlap([Két mező.], [Az egyik eléri a böngészőt, a másik nem, pedig mind a kettő módosult.], "", false, ((0, (("k", "class "), ("t", "Fiok"), ("", "(rx.State):"), )), (4, (("", "    nev: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (4, (("", "    _jelszo_probak: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "probal"), ("", "("), ("t", "self"), ("", ", nev: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".nev = nev"), )), (8, (("t", "        self"), ("", "._jelszo_probak += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Fiok.probal("), ("s", "\"Réka\""), ("", "))"), )), (0, (("v", "▸ delta: Fiok {\"nev\": \"Réka\"}"), )),), repl: true)

Az aláhúzással kezdődő név #emph[háttérmező]. Pythonban ez szokás: „kérlek, ne nyúlj hozzá”. A Reflexben szabály: a tartalma nem hagyja el a kiszolgálót.

#tabla([Mi hova való?], ([adat], [hova],), (([amit a látogató lát], [látható mező],), ([azonosító, amelyből kiderül valami], [háttérmező],), ([jelszó, titok, kulcs], [sehova; ellenőrizd és dobd el],), ([nagy adathalmaz, amelyből csak egy szelet látszik], [háttérmező és számított változó],), ([amit JSON nem tud leírni], [háttérmező],),), (73.29, 52.71,), egyben: true)

== Nagy adat, kis szelet

A leggyakoribb ok nem a titok, hanem a méret. Egy tízezer soros táblából a látogató húszat lát.

#kodlap([A tízezer sor a kiszolgálón marad, a böngészőbe laponként három megy.], none, "", false, ((0, (("k", "class "), ("t", "Naplo"), ("", "(rx.State):"), )), (4, (("", "    _sorok: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = []"), )), (4, (("", "    lap: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "betolt"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", "._sorok = ["), ("s", "f\"{"), ("", "i"), ("s", "}. bejegyzés\" "), ("k", "for "), ("", "i "), ("k", "in "), ("t", "range"), ("", "("), ("n", "10_000"), ("", ")]"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "lapoz"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".lap += "), ("n", "1"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "latszik"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "list"), ("", "["), ("t", "str"), ("", "]:"), )), (8, (("k", "        return "), ("t", "self"), ("", "._sorok["), ("t", "self"), ("", ".lap * "), ("n", "3 "), ("", ": "), ("t", "self"), ("", ".lap * "), ("n", "3 "), ("", "+ "), ("n", "3"), ("", "]"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Naplo.betolt)"), )), (0, (("", "ful(Naplo.lapoz)"), )), (0, (("v", "▸ delta: Naplo {\"latszik\": [\"0. bejegyzés\", \"1. bejegyzés\", \"2. bejegyzés\"]}"), )), (0, (("v", "▸ delta: Naplo {\"lap\": 1, \"latszik\": [\"3. bejegyzés\", \"4. bejegyzés\", \"5. bejegyzés\"]}"), )),), repl: true)

A számított változó a háttérmező módosulását is figyeli. Neked csak a lapszámot kell léptetni.

#kep("/02_ILLUSZTRACIOK/jeghegy.svg", 126.0mm, "21.1", [A jéghegy. A víz fölött, amit a böngésző megkap; a víz alatt, ami csak a kiszolgálón létezik. A vízvonal egy aláhúzás.])

A kiszolgálón maradó adatnak is ára van. Minden fülnek saját példánya van belőle, és minden esemény után el kell menteni. Tízezer sor még belefér, tízmillió nem. Ami adatbázisban van, azt onnan kérdezd laponként, ne másold állapotba.

== Ha mégis kitennéd

#kodlap([A háttérmezőnek a böngészőben nincs értéke, ezért a felületre sem kerülhet.], none, "", false, ((0, (("", "rx.text(Naplo._sorok)"), )), (0, (("e", "▸ BackendVarFormatError: Backend var 'Naplo._sorok' exists only on the server and has no frontend value, so it cannot be used in the UI. Use Naplo._sorok.default_value() for its default value, declare it as ClassVar[...] for a constant shared by all sessions, or use a regular state var for a value the UI should show and update. To print or log the field itself in server code, use repr()."), )),), repl: true)

A hiba fordításkor jön, és a megoldásokat is felsorolja. Régebbi kiadások az alapértéket írták ki, csendben.~#hiv(42)

#doboz([Volt itt lyuk], [2025 májusáig a böngésző egy ügyesen megírt üzenettel a háttérmezőket #emph[átírhatta], noha olvasni nem tudta őket. A 0.7.11 zárta be.~#hiv(21) Azóta ez az egyik ok, amiért a kiadásszámot nem szabad elhanyagolni. A 42. fejezet a hat ismert közlemény közül elsőnek ezt veszi sorra.])

== Nem erre való

A háttérmező a fülhöz tartozik, nem az emberhez, és nem a programhoz. Ha egy kapcsolatot vagy egy betöltött modellt mindenki közösen használ, az modulszintű változó, egyetlen példányban. Az Ügyelet adatbázis-motorja is ilyen: a #kod("kapcsolat.py") hozza létre, egyszer.

Fordítva is igaz. Modulszintű listába sose tegyél látogatóhoz tartozó adatot. Mindenki ugyanazt a listát látná, és több folyamatnál mindenki mást.

#place.flush()
#biz((("21.1", [Az aláhúzással kezdődő mező tartalma nem jut a böngészőbe.]), ("21.2", [A látható mező kezdőértéke és minden változása igen, akkor is, ha egyik oldal sem mutatja.]), ("21.3", [A háttérmezőt a felületen használni fordítási hiba.]),), (("21.4", [Ha kétséges, kezdd aláhúzással, és csak akkor tedd láthatóvá, ha kell.]),), (("21.5", [Mekkora állapot fér el fülenként? A Reflex ezer kilobájtnál figyelmeztet, de az ésszerű határ jóval lejjebb van.]),))

#place.flush()
#fejezet(22, "Több osztály, egy fa", [Mindenkinek a saját dolga, és út egymáshoz.], c: tenger)
Ötven mező egyetlen osztályban olvashatatlan. A Reflexben annyi állapotosztályt írsz, ahányat akarsz, és egy eseménykezelő bármelyikhez hozzáfér.

#kodlap([Két osztály, mindkettő közvetlenül az #kod("rx.State") alatt.], [A kosár elkéri a vevőt.], "", false, ((0, (("k", "class "), ("t", "Vevo"), ("", "(rx.State):"), )), (4, (("", "    nev: "), ("t", "str "), ("", "= "), ("s", "\"vendég\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "belep"), ("", "("), ("t", "self"), ("", ", nev: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".nev = nev"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Kosar"), ("", "(rx.State):"), )), (4, (("", "    uzenet: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "rendel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("", "        vevo = "), ("k", "await "), ("t", "self"), ("", ".get_state(Vevo)"), )), (8, (("t", "        self"), ("", ".uzenet = "), ("s", "f\"Köszönjük, {"), ("", "vevo.nev"), ("s", "}!\""), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Vevo.belep("), ("s", "\"Réka\""), ("", "))"), )), (0, (("", "ful(Kosar.rendel)"), )), (0, (("v", "▸ delta: Vevo {\"nev\": \"Réka\"}"), )), (0, (("v", "▸ delta: Kosar {\"uzenet\": \"Köszönjük, Réka!\"}"), )),), repl: true)

A #kod("get_state") ugyanannak a fülnek a másik állapotát adja. Kezelőben, számított változóban használhatod, mindkettőt #kod("async") függvényként. Amit a kapott objektumon átírsz, az is a deltába kerül.

Ha csak egy érték kell, rövidebb a #kod("get_var_value").

#kodlap([Egy másik osztály változója, számított értékben.], [Az #kod("initial_value") az, ami az első futás előtt látszik.], "", false, ((0, (("k", "class "), ("t", "Fejlec"), ("", "(rx.State):"), )), (4, (("a", "    @rx"), ("", ".var(initial_value="), ("s", "\"\""), ("", ")"), )), (4, (("k", "    async def "), ("f", "udvozles"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "str"), ("", ":"), )), (8, (("k", "        return "), ("s", "\"Szia, \" "), ("", "+ "), ("k", "await "), ("t", "self"), ("", ".get_var_value(Vevo.nev) + "), ("s", "\"!\""), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Vevo.belep("), ("s", "\"Ákos\""), ("", "))"), )), (0, (("v", "▸ delta: Fejlec {\"udvozles\": \"Szia, Ákos!\"}, Vevo {\"nev\": \"Ákos\"}"), )),), repl: true)

A fejléc észrevette, hogy a #emph[másik] osztály mezője változott. Aszinkron függvénynél is látja a függőséget.

== Öröklés: mikor igen?

Egy állapotosztály örökölhet egy másik állapottól. Ilyenkor nem másolat készül, hanem alállapot: a szülő mezői közösek, a gyerek kezelői elérik őket.

#kodlap([A gyerek a szülő mezőjét írja, és a változás a szülő neve alatt utazik.], none, "", false, ((0, (("k", "class "), ("t", "Lista"), ("", "(rx.State):"), )), (4, (("", "    valasztott: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Reszlet"), ("", "(Lista):"), )), (4, (("", "    nyitva: "), ("t", "bool "), ("", "= "), ("n", "False"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "mutat"), ("", "("), ("t", "self"), ("", ", szam: "), ("t", "int"), ("", "):"), )), (8, (("t", "        self"), ("", ".valasztott = szam"), )), (8, (("t", "        self"), ("", ".nyitva = "), ("n", "True"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Reszlet.mutat("), ("n", "7"), ("", "))"), )), (0, (("v", "▸ delta: Lista {\"valasztott\": 7}, Reszlet {\"nyitva\": true}"), )),), repl: true)

Ez kényelmes, de van ára. Ha a gyereket kérik, a szülőt is be kell tölteni, ezért a mély fa lassabb. A leírás a lapos szerkezetet ajánlja: minden osztály közvetlenül az #kod("rx.State") alá, és #kod("get_state") köztük.~#hiv(26)

#kep("/02_ILLUSZTRACIOK/allapotfa.svg", 126.0mm, "22.1", [Balra a mély fa: egyetlen esemény az egész ágat felébreszti. Jobbra a lapos: csak az töltődik be, akit kérnek.])

#kepalvo("/03_KEPEK_RENDEREK/fotok/cajal.jpg", 78.0mm, "22.2", [Santiago Ramón y Cajal rajza a kisagy egyik idegsejtjéről. Egyetlen törzs, több száz ág. Az idegsejt megengedheti magának a mélységet, az állapotfa nem.])

== Közös viselkedés: mixin

Más az, ha két osztály #emph[ugyanolyan], de külön. Három táblázat, mindhárom lapozható, mindháromnak saját lapszáma. Erre való a mixin.

#kodlap([A #kod("mixin=True") osztály önmagában nem állapot.], [Aki örökli, az saját példányt kap a mezőiből.], "", false, ((0, (("k", "class "), ("t", "Lapozo"), ("", "(rx.State, mixin="), ("n", "True"), ("", "):"), )), (4, (("", "    lap: "), ("t", "int "), ("", "= "), ("n", "1"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "tovabb"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".lap += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Esetek"), ("", "(Lapozo, rx.State):"), )), (4, (("k", "    pass"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Lakok"), ("", "(Lapozo, rx.State):"), )), (4, (("k", "    pass"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Esetek.tovabb)"), )), (0, (("", "ful(Esetek.tovabb)"), )), (0, (("", "ful(Lakok.tovabb)"), )), (0, (("v", "▸ delta: Esetek {\"lap\": 2}"), )), (0, (("v", "▸ delta: Esetek {\"lap\": 3}"), )), (0, (("v", "▸ delta: Lakok {\"lap\": 2}"), )),), repl: true)

#tabla([Három kapcsolat két osztály között], ([kérdés], [eszköz],), (([kell egy adata a másiknak], [#kod("get_state"), #kod("get_var_value")],), ([ugyanaz a dolog, részletesebben], [öröklés],), ([ugyanolyan dolog, több példányban], [mixin],),), (70.19, 55.81,), egyben: true)

== Az Ügyelet osztályai

Hat osztály van benne, mind lapos: #kod("Belepes"), #kod("Tabla"), #kod("Bejelentes"), #kod("EsetLap"), #kod("Szamok") és a közös #kod("Hirdeto"). Mindegyik egy lapé vagy egy fogalomé. Amelyiknek tudnia kell, ki ül a gép előtt, az a #kod("Belepes") osztályt kérdezi.

#place.flush()
#biz((("22.1", [A #kod("get_state") ugyanannak a fülnek a másik állapotát adja, és amit azon írsz, az is elküldődik.]), ("22.2", [Az öröklés közös mezőt jelent, a mixin külön példányt.]),), (("22.3", [Lapos szerkezettel a kisebb események gyorsabbak, mert kevesebb állapotot kell betölteni.]),), (("22.4", [Hány osztály fölött válik nehézzé a követés? Ízlés és elnevezés dolga.]),))

#place.flush()
#fejezet(23, "Mi számít változásnak?", [A Reflex egy listát egészben küld. Akkor is, ha egyetlen betű változott benne.], c: tenger)
A delta mezőkből áll. Hogy egy mezőn #emph[belül] mi változott, azt nem részletezi. Ez a legtöbb programnál mindegy. Ha nem az, akkor ez a leglassabb pontja.

#kodlap([Ezer sor, és egyetlen sor egyetlen betűje módosul.], [Nézzük, hány bájt megy.], "", false, ((0, (("k", "import "), ("", "json"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Tabla"), ("", "(rx.State):"), )), (4, (("", "    sorok: "), ("t", "list"), ("", "["), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "]] = []"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "betolt"), ("", "("), ("t", "self"), ("", ", hany: "), ("t", "int"), ("", "):"), )), (8, (("t", "        self"), ("", ".sorok = [{"), ("s", "\"cim\""), ("", ": "), ("s", "f\"{"), ("", "i"), ("s", "}. eset\""), ("", ", "), ("s", "\"allapot\""), ("", ": "), ("s", "\"uj\""), ("", "} "), ("k", "for "), ("", "i "), ("k", "in "), ("t", "range"), ("", "(hany)]"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "atvesz"), ("", "("), ("t", "self"), ("", ", i: "), ("t", "int"), ("", "):"), )), (8, (("t", "        self"), ("", ".sorok[i]["), ("s", "\"allapot\""), ("", "] = "), ("s", "\"ok\""), )), (0, ()), (0, ()), (0, (("k", "for "), ("", "hany "), ("k", "in "), ("", "("), ("n", "10"), ("", ", "), ("n", "100"), ("", ", "), ("n", "1000"), ("", "):"), )), (4, (("", "    ful = Ful(csendes="), ("n", "True"), ("", ")"), )), (4, (("", "    ful(Tabla.betolt(hany))"), )), (4, (("", "    ful(Tabla.atvesz("), ("n", "3"), ("", "))"), )), (4, (("t", "    print"), ("", "("), ("s", "f\"{"), ("", "hany"), ("s", ":5} sor: {"), ("t", "len"), ("", "(json.dumps(ful.kivonatok[-"), ("n", "1"), ("", "]))"), ("s", ":6} bájt\""), ("", ")"), )), (0, (("v", "▸    10 sor:    392 bájt"), )), (0, (("v", "▸   100 sor:   3812 bájt"), )), (0, (("v", "▸  1000 sor:  38912 bájt"), )),), repl: true)

Ezer sornál egyetlen kattintás majdnem negyven kilobájt. Egy pillanat alatt átmegy, de minden kattintásnál, mindenkinél. Ha a tábla közös, és húszan nézik, egy átvétel háromnegyed megabájt.

#kep("/02_ILLUSZTRACIOK/delta.svg", 126.0mm, "23.1", [Ugyanaz a változás kétféleképpen tárolva. Balra egy nagy lista, amely egészben megy; jobbra lapozva, ahol csak a látható sorok.])

Három kiút van, ebben a sorrendben próbáld őket.

#strong[Lapozz.] A látogató úgysem lát ezer sort. Az Ügyelet táblája nyolcat mutat, a többi az adatbázisban marad.

#strong[Válaszd szét.] Ami ritkán változik, és ami gyakran, külön mezőbe. A sorok szövege az egyikbe, az állapotuk egy szótárba.

#kodlap([A cím és az állapot külön.], [Az átvétel csak a kis szótárt küldi.], "", false, ((0, (("k", "class "), ("t", "Ketfele"), ("", "(rx.State):"), )), (4, (("", "    cimek: "), ("t", "dict"), ("", "["), ("t", "int"), ("", ", "), ("t", "str"), ("", "] = {i: "), ("s", "f\"{"), ("", "i"), ("s", "}. eset\" "), ("k", "for "), ("", "i "), ("k", "in "), ("t", "range"), ("", "("), ("n", "1000"), ("", ")}"), )), (4, (("", "    atvett: "), ("t", "dict"), ("", "["), ("t", "int"), ("", ", "), ("t", "str"), ("", "] = {}"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "atvesz"), ("", "("), ("t", "self"), ("", ", i: "), ("t", "int"), ("", "):"), )), (8, (("t", "        self"), ("", ".atvett[i] = "), ("s", "\"Ákos\""), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Ketfele.atvesz("), ("n", "3"), ("", "))"), )), (0, (("v", "▸ delta: Ketfele {\"atvett\": {\"3\": \"Ákos\"}}"), )),), repl: true)

#strong[Tedd aláhúzás mögé] a nagyot, és számított változóval add ki a látható szeletet, ahogy a 21. fejezetben.

== Helyben módosítani

A fenti #kod("self.", "sorok[i][\"allapot\"] = \"ok\"") sor egy lista egyik szótárába írt, két szinttel lejjebb. Honnan tudta meg a Reflex? Nem magát a listát adta oda, hanem egy burkot, amely minden írást jelent.

#kodlap([A kezelőben a lista egy burok.], [Úgy viselkedik, mint a lista, de szól, ha hozzányúlnak.], "", false, ((0, (("k", "class "), ("t", "Burok"), ("", "(rx.State):"), )), (4, (("", "    lista: "), ("t", "list"), ("", "["), ("t", "int"), ("", "] = ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "2"), ("", "]"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "nez"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        print"), ("", "("), ("t", "type"), ("", "("), ("t", "self"), ("", ".lista)."), ("l", "__name__"), ("", ", "), ("t", "self"), ("", ".lista == ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "2"), ("", "], "), ("t", "isinstance"), ("", "("), ("t", "self"), ("", ".lista, "), ("t", "list"), ("", "))"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "rendez"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".lista.sort()"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Burok.nez)"), )), (0, (("", "ful(Burok.rendez)"), )), (0, (("v", "▸ MutableProxy True True"), )), (0, (("v", "▸ delta: Burok {\"lista\": [1, 2, 3]}"), )),), repl: true)

A burok átlátszó, de nem mindenkinek. Ha egy könyvtár C-ben írt kódja kap ilyet, megijedhet tőle. Ilyenkor add oda a másolatát: #kod("list(self.", "lista)").

A saját osztályaidat csak akkor követi, ha adatosztályok. Más objektum belsejének változását nem látja.

#kodlap([Közönséges osztály: a belső írás nem változás.], [Ugyanaz az érték újra beírva már az.], "", false, ((0, (("k", "class "), ("t", "Doboz"), ("", ":"), )), (4, (("k", "    def "), ("f", "__init__"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".db = "), ("n", "0"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Raktar"), ("", "(rx.State):"), )), (4, (("", "    _doboz: Doboz = Doboz()"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "db"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "int"), ("", ":"), )), (8, (("k", "        return "), ("t", "self"), ("", "._doboz.db"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "tesz"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", "._doboz.db += "), ("n", "1"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "tesz_es_szol"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", "._doboz.db += "), ("n", "1"), )), (8, (("t", "        self"), ("", "._doboz = "), ("t", "self"), ("", "._doboz"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Raktar.tesz)"), )), (0, (("", "ful(Raktar.tesz_es_szol)"), )), (0, (("v", "▸ delta: Raktar {\"db\": 2}"), )),), repl: true)

Az első kattintás után a képernyő hallgat. A másodiknál kettőt ugrik. Ha egy szám „késik egy kattintást”, ez az első gyanúsított.

== Ugyanaz az érték

#kodlap([A kezelő háromszor ír, de a delta a végállapotot viszi, egyszer.], none, "", false, ((0, (("k", "class "), ("t", "Szam"), ("", "(rx.State):"), )), (4, (("", "    n: "), ("t", "int "), ("", "= "), ("n", "5"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ujra"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".n = "), ("n", "1"), )), (8, (("t", "        self"), ("", ".n = "), ("n", "2"), )), (8, (("t", "        self"), ("", ".n = "), ("n", "5"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Szam.ujra)"), )), (0, (("v", "▸ delta: Szam {\"n\": 5}"), )),), repl: true)

Hiába lett a vége ugyanannyi, mint az eleje, a mező elment. A Reflex azt jegyzi, hogy #emph[írtak bele], nem azt, hogy más lett. Kis mezőnél mindegy, nagynál érdemes előbb megnézni: #kod("if uj != self.", "lista").

#place.flush()
#biz((("23.1", [A megváltozott mező egészben megy át, egy ezer soros lista egyetlen betű miatt is.]), ("23.2", [A listák, szótárak, adatosztályok belső változását a Reflex követi, a közönséges osztályokét nem.]), ("23.3", [Az azonos értékű írás is küldéssel jár.]),), (("23.4", [Száz sor alatt nem érdemes ezzel foglalkozni.]),), (("23.5", [Lesz-⁠e a Reflexben elemenkénti delta? Más keretrendszerekben van, itt egyelőre nincs.]),))

#place.flush()
#fejezet(24, "Elem saját állapottal", [Három számláló egy oldalon, és mindegyik a magáét számolja.], c: tenger)
Az eddigi állapotok a lapé voltak. Ha a számlálót kétszer teszed ki, a két gomb ugyanazt a számot növeli. Néha ez kell. Máskor olyan elemet szeretnél, amely #emph[hozza magával] az állapotát, és bárhányszor lerakhatod.

#kodlap([A #kod("Component", "State") állapot és felület egyben.], [A #kod("create") hívásakor saját osztály születik.], "", false, ((0, (("k", "class "), ("t", "Szamlalo"), ("", "(rx.ComponentState):"), )), (4, (("", "    n: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "novel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".n += "), ("n", "1"), )), (0, ()), (4, (("a", "    @classmethod"), )), (4, (("k", "    def "), ("f", "get_component"), ("", "("), ("t", "cls"), ("", ", felirat: "), ("t", "str"), ("", ", **egyeb):"), )), (8, (("k", "        return "), ("", "rx.hstack(rx.button(felirat, on_click="), ("t", "cls"), ("", ".novel), rx.text("), ("t", "cls"), ("", ".n), **egyeb)"), )), (0, ()), (0, ()), (0, (("", "alma, korte = Szamlalo.create("), ("s", "\"Alma\""), ("", "), Szamlalo.create("), ("s", "\"Körte\""), ("", ")"), )), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(alma.State.novel)"), )), (0, (("", "ful(alma.State.novel)"), )), (0, (("", "ful(korte.State.novel)"), )), (0, (("v", "▸ delta: SzamlaloN1 {\"n\": 1}"), )), (0, (("v", "▸ delta: SzamlaloN1 {\"n\": 2}"), )), (0, (("v", "▸ delta: SzamlaloN2 {\"n\": 1}"), )),), repl: true)

A #kod("get_component") a felület, a #kod("cls") pedig az a frissen készült osztály, amely ehhez az egy példányhoz tartozik. A nevében sorszám van, így nem keverednek. Kívülről a #kod("State") mezőn éred el.

== Mire való?

Kapcsoló, amely megjegyzi, ki van-⁠e nyitva. Lapozható táblázat, amelyből három van az oldalon. Szavazósáv egy cikk alatt. Minden, amiről így beszélsz: #emph[egy olyan], nem #emph[az a].

== A határa

A #kod("create") fordításkor fut. Az osztályok száma akkor eldől, tehát annyi példány lehet, ahányat a kód leír.

#kodlap([Listán belül egyetlen osztály születik, és minden sor azt használja.], [Hibaüzenet nincs.], "", false, ((0, (("k", "class "), ("t", "Lista"), ("", "(rx.State):"), )), (4, (("", "    nevek: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = ["), ("s", "\"Réka\""), ("", ", "), ("s", "\"Ákos\""), ("", "]"), )), (0, ()), (0, ()), (0, (("", "rx.foreach(Lista.nevek, "), ("k", "lambda "), ("", "n: Szamlalo.create(n))"), )), (0, (("v", "▸ Array."), ("v", ""), ("v", "prototype."), ("v", ""), ("v", "map."), ("v", ""), ("v", "call("), ("v", ""), ("v", "Lista."), ("v", ""), ("v", "nevek ?? [],"), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "n,"), ("v", ""), ("v", "index)=>("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"row\","), ("v", ""), ("v", "key:index,"), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesButton,"), ("v", ""), ("v", "{onClick:("), ("v", ""), ("v", "(_e) => ("), ("v", ""), ("v", "addEvents("), ("v", ""), ("v", "[("), ("v", ""), ("v", "ReflexEvent("), ("v", ""), ("v", "\"reflex___"), ("v", ""), ("v", "state____state."), ("v", ""), ("v", "reflex___"), ("v", ""), ("v", "istate___"), ("v", ""), ("v", "dynamic____szamlalo_n3."), ("v", ""), ("v", "novel\", ("), ("v", ""), ("v", "{  }), ("), ("v", ""), ("v", "{  })))], [_e], ("), ("v", ""), ("v", "{  }))))},"), ("v", ""), ("v", "n),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "reflex___"), ("v", ""), ("v", "state____state__reflex___"), ("v", ""), ("v", "istate___"), ("v", ""), ("v", "dynamic____szamlalo_n3."), ("v", ""), ("v", "n)))))"), )),), repl: true)

A #kod("foreach") függvénye egyszer fut, ezért egyetlen #kod("create") hívás történik. Réka gombja Ákos számát is növeli.

Ha soronként kell állapot egy olyan listában, amelynek a hosszát nem tudod előre, két út van. Ha a kiszolgálónak nem kell tudnia róla, a sor legyen #kod("rx.memo"), benne névtelen #kod("rx.", "client_", "state"), a 28. fejezet szerint. Ha kell, akkor egy szótár a lap állapotában, az elem azonosítójával.

#kodlap([Egy szótár a soroknak.], [A kulcs az eset száma, az érték a sor állapota.], "", false, ((0, (("k", "class "), ("t", "Nyitva"), ("", "(rx.State):"), )), (4, (("", "    sorok: "), ("t", "dict"), ("", "["), ("t", "int"), ("", ", "), ("t", "bool"), ("", "] = {}"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "valt"), ("", "("), ("t", "self"), ("", ", "), ("t", "id"), ("", ": "), ("t", "int"), ("", "):"), )), (8, (("t", "        self"), ("", ".sorok["), ("t", "id"), ("", "] = "), ("k", "not "), ("t", "self"), ("", ".sorok.get("), ("t", "id"), ("", ", "), ("n", "False"), ("", ")"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Nyitva.valt("), ("n", "4"), ("", "))"), )), (0, (("", "ful(Nyitva.valt("), ("n", "9"), ("", "))"), )), (0, (("", "ful(Nyitva.valt("), ("n", "4"), ("", "))"), )), (0, (("v", "▸ delta: Nyitva {\"sorok\": {\"4\": true}}"), )), (0, (("v", "▸ delta: Nyitva {\"sorok\": {\"4\": true, \"9\": true}}"), )), (0, (("v", "▸ delta: Nyitva {\"sorok\": {\"4\": false, \"9\": true}}"), )),), repl: true)

#tabla([Kié az állapot?], ([az állapot…], [eszköz],), (([az egész lapé], [#kod("rx.State")],), ([egy lerakott elemé, a kiszolgálónak is kell], [#kod("rx.", "Component", "State")],), ([egy elemé, csak a böngészőben], [#kod("rx.", "client_", "state")],), ([egy listasoré, a kiszolgálónak is kell], [szótár a lap állapotában],), ([mindenkié egyszerre], [#kod("rx.", "Shared", "State")],),), (76.03, 49.97,), egyben: true)

#kep("/02_ILLUSZTRACIOK/kie.svg", 126.0mm, "24.1", [Öt hely, ahol egy érték lakhat, a legközelebbitől a legtávolabbiig. Balra gyors és magányos, jobbra lassabb és közös.])

Ez a táblázat a könyv egyik legfontosabb kérdését teszi föl. Mielőtt mezőt írsz, döntsd el, kié. Ha rossz helyre kerül, később mindent át kell költöztetni, ami hozzáér.

#place.flush()
#biz((("24.1", [A #kod("Component", "State") minden #kod("create") hívásnál külön állapotosztályt készít, fordításkor.]), ("24.2", [Változó hosszúságú listában minden sor ugyanazt az állapotot kapja.]),), (("24.3", [Ötnél több példánynál a szótár vagy a böngészőoldali állapot kényelmesebb.]),), (("24.4", [Kell-⁠e egyáltalán kiszolgálói állapot egy lenyíló dobozhoz? A 28. fejezet szerint szinte sosem.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Negyedik rész], [Az idegpálya], 4, lila, ((25, [Eseménykezelők]), (26, [Egy kattintás, több lépés]), (27, [Háttérmunka]), (28, [Helyi reflex]), (29, [Fékek]), (30, [Oldalak és címek]), (31, [Közös állapot]), (32, [Hibák]),))

#fejezet(25, "Eseménykezelők", [Mi jut el a kattintásból a függvényedig?], c: lila)
Az esemény üzenet: #emph[ezt a kezelőt, ezzel az adattal]. A böngésző küldi, a kezelő fogadja. Három kérdés van vele: mikor sül el, mit visz magával, és mit kezdesz vele a túloldalon.

== Mikor?

#tabla([A leggyakoribb események], ([név], [mikor], [mit visz],), (([#kod("on_click")], [kattintás], [ha kéred, a helyét és a lenyomott billentyűket],), ([#kod("on_change")], [a mező értéke változott], [az új értéket],), ([#kod("on_blur"), #kod("on_focus")], [a mező elveszti vagy megkapja a figyelmet], [az értéket],), ([#kod("on_submit")], [űrlap küldése], [a mezők szótárát],), ([#kod("on_key_down")], [billentyű], [a billentyű nevét és a módosítókat],), ([#kod("on_mount")], [az elem megjelent a lapon], [semmit],), ([#kod("on_drop")], [fájlt húztak rá], [a fájlokat],),), (25.54, 48.15, 52.31,), egyben: true)

#kep("/03_KEPEK_RENDEREK/fotok/galvani.jpg", 126mm, "25.1", [Galvani kísérlete a békacombbal. Két fém összeér, és az izom összehúzódik. A comb nem tudja, ki nyúlt hozzá, csak azt, hogy jelet kapott. A kezelőd is így van vele.], vag: 81.0mm)

== Mit visz magával?

Ha a kezelőnek nincs paramétere, elég a nevét odaadni. Ha az esemény adatot hoz, a kezelő első paramétere fogja meg.

#kodlap([Három kötés.], [Az első adat nélküli, a második az eseményét kapja, a harmadik a tiédet.], "", false, ((0, (("k", "class "), ("t", "Eset"), ("", "(rx.State):"), )), (4, (("", "    megjegyzes: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (4, (("", "    csillag: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "torol"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".megjegyzes = "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ir"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".megjegyzes = mit"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ertekel"), ("", "("), ("t", "self"), ("", ", hany: "), ("t", "int"), ("", "):"), )), (8, (("t", "        self"), ("", ".csillag = hany"), )), (0, ()), (0, ()), (0, (("", "rx.button("), ("s", "\"Törlöm\""), ("", ", on_click=Eset.torol)"), )), (0, (("v", "▸ jsx(RadixThemesButton,{onClick:((_e) => (addEvents([(ReflexEvent(\"Eset.torol\", ({  }), ({  })))], [_e], ({  }))))},\"Törlöm\")"), )), (0, ()), (0, (("", "rx.el.input(on_blur=Eset.ir)"), )), (0, (("v", "▸ jsx(\"input\",{onBlur:((_e) => (addEvents([(ReflexEvent(\"Eset.ir\", ({ [\"mit\"] : _e?.[\"target\"]?.[\"value\"] }), ({  })))], [_e], ({  }))))},)"), )), (0, ()), (0, (("", "rx.button("), ("s", "\"Öt csillag\""), ("", ", on_click=Eset.ertekel("), ("n", "5"), ("", "))"), )), (0, (("v", "▸ jsx(RadixThemesButton,{onClick:((_e) => (addEvents([(ReflexEvent(\"Eset.ertekel\", ({ [\"hany\"] : 5 }), ({  })))], [_e], ({  }))))},\"Öt csillag\")"), )),), repl: true)

A harmadiknál az #kod("Eset.", "ertekel(5)") nem futtatja le a kezelőt. Eseményleírást készít: #emph[ha megnyomják, küldd el ezt a nevet, és mellé azt, hogy öt]. A JavaScriptben látszik is, az ötös ott áll a #kod("hany") mellett.

Ha a sajátod is kell és az eseményé is, a sajátod kerül előre, az esemény adata a maradék helyre.

#kodlap([A #kod("functools.", "partial") módjára: az első paramétert mi adjuk, a másodikat a mező.], none, "", false, ((0, (("k", "class "), ("t", "Tabla"), ("", "(rx.State):"), )), (4, (("", "    cellak: "), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "] = {}"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "cella"), ("", "("), ("t", "self"), ("", ", oszlop: "), ("t", "str"), ("", ", ertek: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".cellak[oszlop] = ertek"), )), (0, ()), (0, ()), (0, (("", "rx.el.input(on_blur=Tabla.cella("), ("s", "\"hely\""), ("", "))"), )), (0, (("v", "▸ jsx(\"input\",{onBlur:((_e) => (addEvents([(ReflexEvent(\"Tabla.cella\", ({ [\"oszlop\"] : \"hely\", [\"ertek\"] : _e?.[\"target\"]?.[\"value\"] }), ({  })))], [_e], ({  }))))},)"), )), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Tabla.cella("), ("s", "\"hely\""), ("", ", "), ("s", "\"Pince\""), ("", "))"), )), (0, (("v", "▸ delta: Tabla {\"cellak\": {\"hely\": \"Pince\"}}"), )),), repl: true)

== A típus számít

#kodlap([A kezelő számot vár, a mező szöveget ad.], [A Reflex fordításkor szól.], "", false, ((0, (("", "rx.el.input(on_blur=Eset.ertekel)"), )), (0, (("e", "▸ EventHandlerArgTypeMismatchError: Event handler on_blur expects <class 'str'> for argument hany but got <class 'int'> as annotated in Eset.ertekel instead."), )),), repl: true)

Ez az ellenőrzés a legtöbb elírást megfogja, még mielőtt a látogató találkozna vele. De csak akkor, ha a paraméterednek van típusa.

Futás közben a Reflex a típus szerint át is alakítja, ami érkezik: szótárból adatosztály lesz, listából halmaz, ha azt kértél. A szöveget azonban nem alakítja számmá, arra neked kell gondolni.

== Több esemény egyszerre

#kodlap([Lista: mindkettő elsül, sorban.], [Feltételesen is lehet, #kod("rx.cond") segítségével.], "", false, ((0, (("", "rx.button("), ("s", "\"Bezár\""), ("", ", on_click=[Eset.torol, Eset.ertekel("), ("n", "0"), ("", ")])"), )), (0, (("v", "▸ jsx(RadixThemesButton,{onClick:((_e) => {(addEvents([(ReflexEvent(\"Eset.torol\", ({  }), ({  })))], [_e], ({  })));(addEvents([(ReflexEvent(\"Eset.ertekel\", ({ [\"hany\"] : 0 }), ({  })))], [_e], ({  })));})},\"Bezár\")"), )), (0, ()), (0, (("", "rx.button("), ("s", "\"Csak ha van mit\""), ("", ", on_click=rx.cond(Eset.megjegyzes != "), ("s", "\"\""), ("", ", Eset.torol, rx.console_log("), ("s", "\"üres\""), ("", ")))"), )), (0, (("v", "▸ jsx(RadixThemesButton,{onClick:((_e) => (addEvents([(!((Eset.megjegyzes?.valueOf?.() === \"\"?.valueOf?.())) ? (ReflexEvent(\"Eset.torol\", ({  }), ({  }))) : (ReflexEvent(\"_call_function\", ({ [\"function\"] : (() => (console?.[\"log\"](\"üres\"))), [\"callback\"] : null }), ({  }))))], [_e], ({  }))))},\"Csak ha van mit\")"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/esemeny.svg", 126.0mm, "25.2", [Egy esemény részei. A név a kezelőt választja ki, a teher az adatot viszi, a harmadik rész megmondja, melyik lapról jött.])

== Mit tegyél a kezelőben?

Bármit, amit Pythonban szoktál, három szokással.

#strong[Ellenőrizz először.] Az adat a hálózatról jön. Hogy a gombod mindig ötöt küld, az nem jelenti, hogy mindig öt érkezik.

#strong[Legyen rövid.] A lap többi eseménye addig vár. Ami fél másodpercnél tovább tart, annak a 27. fejezetben van a helye.

#strong[Ne tegyél bele számolást, amit más is használ.] Az adatréteg függvényeit könyvtárként írd, a kezelő csak hívja.

#kodlap([Az #kod("@rx.event") nélküli metódus is esemény lehet.], [Ez kényelmes, és ezért veszélyes.], "", false, ((0, (("k", "class "), ("t", "Ovatlan"), ("", "(rx.State):"), )), (4, (("k", "    def "), ("f", "segedfuggveny"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("c", "        \"\"\"Csak belső használatra szánták.\"\"\""), )), (0, ()), (0, ()), (0, (("t", "sorted"), ("", "(Ovatlan.event_handlers)"), )), (0, (("v", "▸ ['segedfuggveny', 'setvar']"), )),), repl: true)

Az alapbeállítás minden nyilvános metódust eseménynek vesz, tehát a böngésző azt is meghívhatja, amit te csak segédfüggvénynek szántál. A #kod("state_", "explicit_", "event_", "handlers=", "True") beállítással csak az lesz esemény, amire ráírtad. Kapcsold be minden új projektben, és a segédfüggvények nevét kezdd aláhúzással.

#place.flush()
#biz((("25.1", [Az eseményhez a kezelő neve és a paraméterei tartoznak.]), ("25.2", [A saját paraméterek elöl, az esemény adata utánuk.]), ("25.3", [A típuseltérést a Reflex fordításkor jelzi.]), ("25.4", [Alapból minden nyilvános metódus hívható a böngészőből.]),), (("25.5", [A #kod("state_", "explicit_", "event_", "handlers") bekapcsolása minden új projektben megéri.]),), (("25.6", [Alapértelmezett lesz-⁠e a szigorúbb mód az 1.0-⁠ban?]),))

#place.flush()
#fejezet(26, "Egy kattintás, több lépés", [A #kod("yield") azt mondja: ezt már mutasd, mindjárt folytatom.], c: lila)
A kezelő végén a Reflex megnézi, mi változott, és elküldi. Ha a kezelő két másodpercig dolgozik, a képernyő két másodpercig nem mozdul. A látogató ilyenkor még egyszer megnyomja a gombot.

#kodlap([A #kod("yield") a kezelő közepén küld.], [A három állapot külön deltában érkezik.], "", false, ((0, (("k", "import "), ("", "asyncio"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Keszit"), ("", "(rx.State):"), )), (4, (("", "    dolgozik: "), ("t", "bool "), ("", "= "), ("n", "False"), )), (4, (("", "    eredmeny: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "indit"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".dolgozik = "), ("n", "True"), )), (8, (("k", "        yield"), )), (8, (("k", "        await "), ("", "asyncio.sleep("), ("n", "0.05"), ("", ")"), )), (8, (("t", "        self"), ("", ".eredmeny = "), ("s", "\"kész a lista\""), )), (8, (("t", "        self"), ("", ".dolgozik = "), ("n", "False"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Keszit.indit)"), )), (0, (("v", "▸ delta: Keszit {\"dolgozik\": true}"), )), (0, (("v", "▸ delta: Keszit {\"dolgozik\": false, \"eredmeny\": \"kész a lista\"}"), )),), repl: true)

A gombnak van egy #kod("loading") tulajdonsága. Ha a #kod("dolgozik") mezőhöz kötöd, pörgő ikont mutat, és nem nyomható meg kétszer.

#kodlap([Egy sor a felületen, és a látogató tudja, hogy történik valami.], none, "", false, ((0, (("", "rx.button("), ("s", "\"Készítsd el\""), ("", ", on_click=Keszit.indit, loading=Keszit.dolgozik)"), )), (0, (("v", "▸ jsx(RadixThemesButton,{loading:Keszit.dolgozik,onClick:((_e) => (addEvents([(ReflexEvent(\"Keszit.indit\", ({  }), ({  })))], [_e], ({  }))))},\"Készítsd el\")"), )),), repl: true)

== Átadni a stafétát

Egy kezelő másik eseményt is elindíthat: visszaadja, vagy #kod("yield") után írja. A böngésző felé ugyanígy küldhetsz parancsot.

#kodlap([A #kod("return") egy eseményt ad vissza.], [Előbb a sajátja fejeződik be, aztán az új kerül a sorba.], "", false, ((0, (("k", "class "), ("t", "Belepes"), ("", "(rx.State):"), )), (4, (("", "    nev: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "belep"), ("", "("), ("t", "self"), ("", ", nev: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".nev = nev"), )), (8, (("k", "        return "), ("", "[Belepes.udvozol, rx.redirect("), ("s", "\"/\""), ("", ")]"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "udvozol"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("k", "        return "), ("", "rx.toast("), ("s", "f\"Szia, {"), ("t", "self"), ("", ".nev"), ("s", "}!\""), ("", ")"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Belepes.belep("), ("s", "\"Réka\""), ("", "))"), )), (0, (("v", "▸ delta: Belepes {\"nev\": \"Réka\"}"), )), (0, (("v", "▸ böngészőnek: _redirect {\"path\": \"/\", \"external\": false, \"popup\": false, \"replace\": false}"), )), (0, (("v", "▸ böngészőnek: _call_function {\"function\": \"(() => (refs['__toast'](\\\"Szia, R\\\\u00e9ka!\\\")))\", \"callback\": null}"), )),), repl: true)

#tabla([Amit a kiszolgáló a böngészőnek mondhat], ([hívás], [mit tesz],), (([#kod("rx.", "redirect(\"/", "lap\")")], [másik oldalra visz],), ([#kod("rx.toast(\"…\")"), #kod("rx.", "toast.", "error(\"…\")")], [kis felugró üzenet],), ([#kod("rx.", "download(data=…, filename=…)")], [letöltés],), ([#kod("rx.", "set_", "value(\"azonosito\", \"\")")], [beviteli mező értéke],), ([#kod("rx.", "set_", "focus(\"azonosito\")")], [ide kerüljön a kurzor],), ([#kod("rx.", "scroll_", "to(\"azonosito\")")], [odagörget],), ([#kod("rx.", "set_", "clipboard(\"…\")")], [vágólap],), ([#kod("rx.", "call_", "script(\"…\")")], [saját JavaScript],),), (75.07, 50.93,), egyben: true)

#kep("/02_ILLUSZTRACIOK/lancolat.svg", 126.0mm, "26.1", [Balra a #kod("yield"): egy kezelő több deltát küld. Jobbra a lánc: az egyik kezelő a másikat hívja, a kettő közé más esemény is beférhet.])

Közvetlenül is meghívhatod a másik kezelőt: #kod("self.", "udvozol()"). Ilyenkor a jelenlegi részeként fut le, nem külön eseményként. Ha a másik azonnal kell, hívd. Ha csak #emph[utána] jöjjön, add vissza.

== Egy csapda a kettő között

Ha a kezelőben van #kod("yield"), akkor generátor. A Python az #kod("async") generátorból nem enged értéket visszaadni.

#kodlap([Ez el sem indul:], [#kod("Syntax", "Error: 'return' with value in async generator").], "", false, ((0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "async def "), ("f", "atvesz"), ("", "("), ("t", "self"), ("", ", szam: "), ("t", "int"), ("", "):"), )), (4, (("k", "    if not "), ("", "jogosult:"), )), (8, (("k", "        return "), ("", "rx.toast.error("), ("s", "\"Ezt nem teheted.\""), ("", ")"), )), (4, (("k", "    yield "), ("", "Tabla.frissit"), )),), repl: true)

Két jó alak van. Vagy mindent #kod("yield") küld, és utána üres #kod("return") áll, vagy nincs benne #kod("yield"), és mindent a #kod("return") visz. Az Ügyelet a másodikat választja, ahol lehet.

#kodlap([Az átvétel.], [Négy lépés: ki ez, szabad-⁠e, sikerült-⁠e, szóljunk a többieknek.], "ugyelet/ugyelet/allapot/tabla.py", false, ((0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "async def "), ("f", "atvesz"), ("", "("), ("t", "self"), ("", ", szam: "), ("t", "int"), ("", "):"), )), (4, (("", "    belepes = "), ("k", "await "), ("t", "self"), ("", ".get_state(Belepes)"), )), (4, (("", "    ember = "), ("k", "await "), ("", "belepes._ki()"), )), (4, (("k", "    if "), ("", "ember "), ("k", "is "), ("n", "None "), ("k", "or "), ("", "ember.szerep == "), ("s", "\"lako\""), ("", ":"), )), (8, (("k", "        return "), ("", "rx.toast.error("), ("s", "\"Ezt csak ügyeletes teheti.\""), ("", ")"), )), (4, (("", "    sikerult = "), ("k", "await "), ("", "esetek.atvesz(szam, ember.id, ember.nev)"), )), (4, (("", "    ("), ("k", "await "), ("t", "self"), ("", ".get_state(Hirdeto)).szol()"), )), (4, (("k", "    return "), ("n", "None "), ("k", "if "), ("", "sikerult "), ("k", "else "), ("", "rx.toast.warning("), ("s", "\"Valaki megelőzött.\""), ("", ")"), )),), repl: true)

== Újra, újra

A türelmetlen látogató ötször kattint. Az öt esemény sorba áll, és mind lefut. Az #emph[átveszem] gombnál ez nem baj, mert az adatbázis csak az elsőt engedi. A keresőnél viszont pazarlás: csak az utolsó érdekes.

#kodlap([A #kod("supersedes=", "True") kezelőnél az új esemény kiejti a még futó régit.], none, "", false, ((0, (("k", "class "), ("t", "Kereso"), ("", "(rx.State):"), )), (4, (("", "    talalat: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event(supersedes="), ("n", "True"), ("", ")"), )), (4, (("k", "    async def "), ("f", "keres"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (8, (("k", "        await "), ("", "asyncio.sleep("), ("n", "0.05"), ("", ")"), )), (8, (("t", "        self"), ("", ".talalat = mit"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Kereso.keres("), ("s", "\"l\""), ("", "), Kereso.keres("), ("s", "\"li\""), ("", "), Kereso.keres("), ("s", "\"lift\""), ("", "))"), )), (0, (("v", "▸ delta: Kereso {\"talalat\": \"l\"}"), )), (0, (("v", "▸ delta: Kereso {\"talalat\": \"li\"}"), )), (0, (("v", "▸ delta: Kereso {\"talalat\": \"lift\"}"), )),), repl: true)

Itt mind a három eredmény megérkezett, mert a próbapad egyenként kattint, és megvárja a végét. Valódi böngészőben, ahol a betűk egymás hegyén-hátán jönnek, a futó keresést az új megszakítja. Ezt a különbséget jegyezd meg: amit az időzítés dönt el, azt csak valódi körülmények között lehet kipróbálni.

#place.flush()
#biz((("26.1", [A #kod("yield") a kezelő közben küldi el a változásokat.]), ("26.2", [A visszaadott esemény külön sorszámot kap a sorban, a közvetlenül hívott metódus a jelenlegi esemény része.]), ("26.3", [Aszinkron generátorból nem lehet értéket visszaadni.]),), (("26.4", [A #kod("loading") és egy #kod("yield") a legolcsóbb javítás, amitől egy lap gyorsnak érződik.]),), (("26.5", [Mennyi idő után kell a látogatónak visszajelzés? A szokásos mérce szerint egytized másodpercig azonnalinak hat.]),))

#place.flush()
#fejezet(27, "Háttérmunka", [Engedd el a zárat, dolgozz, és csak a szavaidhoz kérd vissza.], c: lila)
Amíg egy közönséges kezelő fut, a fül többi eseménye vár. Húsz másodperces kimutatásnál ez húsz másodperc süketség: a menü sem nyílik, a kilépés sem működik. A háttérkezelő ezt oldja meg.

#kodlap([A háttérkezelő az állapotot csak az #kod("async with self") belsejében írhatja.], none, "", false, ((0, (("k", "import "), ("", "asyncio"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Kimutatas"), ("", "(rx.State):"), )), (4, (("", "    szazalek: "), ("t", "int "), ("", "= "), ("n", "0"), )), (4, (("", "    mas: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event(background="), ("n", "True"), ("", ")"), )), (4, (("k", "    async def "), ("f", "keszit"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("k", "        for "), ("", "i "), ("k", "in "), ("t", "range"), ("", "("), ("n", "1"), ("", ", "), ("n", "4"), ("", "):"), )), (12, (("k", "            await "), ("", "asyncio.sleep("), ("n", "0.05"), ("", ")"), )), (12, (("k", "            async with "), ("t", "self"), ("", ":"), )), (16, (("t", "                self"), ("", ".szazalek = i * "), ("n", "33"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "kattint"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".mas += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Kimutatas.keszit)"), )), (0, (("", "ful(Kimutatas.kattint)"), )), (0, (("", "ful.varj("), ("n", "0.3"), ("", ")"), )), (0, (("v", "▸ delta: Kimutatas {\"mas\": 1}"), )), (0, (("v", "▸ delta: Kimutatas {\"szazalek\": 33}"), )), (0, (("v", "▸ delta: Kimutatas {\"szazalek\": 66}"), )), (0, (("v", "▸ delta: Kimutatas {\"szazalek\": 99}"), )),), repl: true)

A #kod("kattint") a munka közben is azonnal lefutott. Az #kod("async with self") belépéskor elkéri a zárat és a #emph[friss] állapotot, kilépéskor elküldi, ami változott. A blokkon kívül a fül szabad.

#kep("/02_ILLUSZTRACIOK/hatter.svg", 126.0mm, "27.1", [Fent a közönséges kezelő: a zár végig nála van. Lent a háttérkezelő: csak a rövid írásokhoz kéri el, a szünetekben más is sorra kerül.])

== Írni csak bent lehet

#kodlap([A blokkon kívüli írást a Reflex megtagadja.], [Így nem írhatsz régi adatra.], "", false, ((0, (("k", "class "), ("t", "Rossz"), ("", "(rx.State):"), )), (4, (("", "    n: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event(background="), ("n", "True"), ("", ")"), )), (4, (("k", "    async def "), ("f", "ront"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".n = "), ("n", "5"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Rossz.ront)"), )), (0, (("", "ful.varj("), ("n", "0.05"), ("", ")"), )), (0, (("e", "▸ ImmutableStateError: Rossz is read-only outside of the event that holds its lock. Use `async with self` to modify state."), )),), repl: true)

Olvasni szabad, de amit kint olvasol, az lehet elavult. A két blokk között bármi történhet: a látogató szűrt, lapozott, kilépett. Ezért a blokk elején mindig nézd meg újra, amire építesz.

== A teljes minta

#kodlap([Az Ügyelet táblázatkészítője.], [A jogosultságot és a kettős indítást az első blokk intézi, a #kod("finally") pedig mindig visszaállítja a gombot.], "ugyelet/ugyelet/allapot/szamok.py", false, ((4, (("a", "    @rx"), ("", ".event(background="), ("n", "True"), ("", ")"), )), (4, (("k", "    async def "), ("f", "kivitel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("c", "        \"\"\"Táblázat az összes esetről. Közben a lap használható marad.\"\"\""), )), (8, (("k", "        async with "), ("t", "self"), ("", ":"), )), (12, (("", "            belepes = "), ("k", "await "), ("t", "self"), ("", ".get_state(Belepes)"), )), (12, (("k", "            if "), ("t", "self"), ("", ".megy "), ("k", "or await "), ("", "belepes._ki() "), ("k", "is "), ("n", "None"), ("", ":"), )), (16, (("k", "                return"), )), (12, (("t", "            self"), ("", ".megy, "), ("t", "self"), ("", ".kesz = "), ("n", "True"), ("", ", "), ("n", "0"), )), (8, (("k", "        try"), ("", ":"), )), (12, (("", "            adagok = "), ("k", "await "), ("", "esetek.mind_adagban()"), )), (12, (("", "            ki = io.StringIO()"), )), (12, (("", "            w = csv.writer(ki, delimiter="), ("s", "\";\""), ("", ")"), )), (12, (("", "            w.writerow(["), ("s", "\"szám\""), ("", ", "), ("s", "\"cím\""), ("", ", "), ("s", "\"hely\""), ("", ", "), ("s", "\"állapot\""), ("", ", "), ("s", "\"felelős\""), ("", ", "), ("s", "\"mikor\""), ("", "])"), )), (12, (("k", "            for "), ("", "i, adag "), ("k", "in "), ("t", "enumerate"), ("", "(adagok, "), ("n", "1"), ("", "):"), )), (16, (("", "                w.writerows([e.id, vedett(e.cim), vedett(e.hely), e.allapot, e.felelos.nev "), ("k", "if "), ("", "e.felelos "), ("k", "else "), ("s", "\"\""), ("", ", e.mikor.isoformat()] "), ("k", "for "), ("", "e "), ("k", "in "), ("", "adag)"), )), (16, (("k", "                async with "), ("t", "self"), ("", ":"), )), (20, (("t", "                    self"), ("", ".kesz = "), ("n", "100 "), ("", "* i // "), ("t", "len"), ("", "(adagok)"), )), (16, (("k", "                await "), ("", "asyncio.sleep("), ("n", "0"), ("", ")"), )), (12, (("k", "            yield "), ("", "rx.download(data=ki.getvalue().encode("), ("s", "\"utf-8-sig\""), ("", "), filename="), ("s", "\"esetek.csv\""), ("", ")"), )), (8, (("k", "        finally"), ("", ":"), )), (12, (("k", "            async with "), ("t", "self"), ("", ":"), )), (16, (("t", "                self"), ("", ".megy = "), ("n", "False"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "vedett"), ("", "(cella: "), ("t", "str"), ("", ") -> "), ("t", "str"), ("", ":"), )), (4, (("c", "    \"\"\"A táblázatkezelő az `=`, `+`, `-`, `@` jellel kezdődő cellát képletnek venné.\"\"\""), )), (4, (("k", "    return "), ("s", "\"'\" "), ("", "+ cella "), ("k", "if "), ("", "cella[:"), ("n", "1"), ("", "] "), ("k", "in "), ("s", "\"=+-@"), ("n", "\\t\\r"), ("s", "\" "), ("k", "else "), ("", "cella"), )),), repl: true)

Négy dolgot érdemes ellesni belőle.

A #kod("megy") mezőt az első blokk nézi meg #emph[és] állítja be. Ha ez két külön blokk volna, két gyors kattintás között becsúszna még egy.

Az #kod("await asyncio.", "sleep(0)") egy pillanatra átadja a szót. Anélkül a ciklus úgy fut végig, hogy más nem jut levegőhöz.

A #kod("try") és a #kod("finally") miatt a gomb hiba után is kattintható marad.

Végül a #kod("vedett") függvény a cellák elejét nézi. A táblázatkezelő az egyenlőségjellel kezdődő szöveget képletnek veszi, és egy rosszindulatú bejelentés címe így futtatott volna valamit az ügyeletes gépén.~#hiv(17)

== Számolni nem ugyanaz, mint várni

Az #kod("async") csak akkor segít, ha #emph[várunk]: hálózatra, adatbázisra, fájlra. Ha a processzor dolgozik, az egész program megáll, minden látogatóval együtt.

#kodlap([Két feladat egyszerre.], [A #kod("time.sleep") megállítja a másikat, a külön szál nem.], "", false, ((0, (("k", "import "), ("", "time"), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "ketto"), ("", "(munka):"), )), (4, (("", "    t = time.perf_counter()"), )), (4, (("k", "    await "), ("", "asyncio.gather(munka(), munka())"), )), (4, (("k", "    return "), ("t", "round"), ("", "(time.perf_counter() - t, "), ("n", "1"), ("", ")"), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "blokkol"), ("", "():"), )), (4, (("", "    time.sleep("), ("n", "0.2"), ("", ")"), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "szalon"), ("", "():"), )), (4, (("k", "    await "), ("", "asyncio.to_thread(time.sleep, "), ("n", "0.2"), ("", ")"), )), (0, ()), (0, ()), (0, (("t", "print"), ("", "("), ("s", "\"egymás után:\""), ("", ", asyncio.run(ketto(blokkol)), "), ("s", "\"mp;  szálon:\""), ("", ", asyncio.run(ketto(szalon)), "), ("s", "\"mp\""), ("", ")"), )), (0, (("v", "▸ egymás után: 0.4 mp;  szálon: 0.2 mp"), )),), repl: true)

A jelszó ellenőrzése például szándékosan lassú számolás, itt nagyjából százötven ezredmásodperc. Az Ügyelet ezért az #kod("asyncio.", "to_", "thread") hívással külön szálra teszi. Fejlesztés közben a Reflex figyelmeztet is, ha valami kétszáz ezredmásodpercnél tovább fogja a hurkot.

== Amit nem bír ki

A háttérkezelő a kiszolgáló folyamatában él. Ha újraindítod a programot, elvész. Ha a látogató bezárja a lapot, tovább fut, csak nincs kinek szólnia. Fél óránál hosszabb vagy pótolhatatlan munkához külön munkásprogram való, amely adatbázisból veszi a feladatot, és oda írja az eredményt. A Reflexhez ilyen is készült, #kod("reflex-", "workflow") néven, PostgreSQL alapon.~#hiv(28)

#place.flush()
#biz((("27.1", [A háttérkezelő futása közben a fül más eseményei is lefutnak.]), ("27.2", [Írni csak az #kod("async with self") blokkban lehet, ott az állapot friss.]), ("27.3", [A processzort terhelő munka az #kod("async") függvényben is megállít mindenkit.]),), (("27.4", [A folyamatjelző és a háttérkezelő együtt jobb, mint egy gyorsabb, de néma munka.]),), (("27.5", [Mikor érdemes külön munkásprogramot bevezetni? Amikor egy félbeszakadt feladat pénzbe kerül.]),))

#place.flush()
#fejezet(28, "Helyi reflex", [Nem minden mozdulatnak kell megjárnia a gerincvelőt.], c: lila)
1850-⁠ben Hermann von Helmholtz megmérte, milyen gyorsan fut a jel a béka idegében. Addig sokan mérhetetlenül gyorsnak hitték. Huszonöt és negyvenhárom méter közötti értékek jöttek ki másodpercenként, annyi, mint egy autó az országúton.~#hiv(31) Kiderült, hogy a test késik, és hogy ez a késés számolható.

A te programod is késik. Minden kattintás megjárja az utat a kiszolgálóig és vissza. A fejlesztői gépeden ez semmi, mert a kettő ugyanaz a gép. A látogatónál nem az.

== Mekkora a késés?

A könyv példái között van egy reakcióidő-mérő, a #kod("reakcio"). Ugyanazt a játékot játssza kétféleképpen: ha a mező zöld lesz, nyomd meg. Az egyik változatban a kiszolgáló állítja zöldre és ő méri az időt. A másikban a böngésző.

Egy program játszott vele, amely a zöld után mindig pontosan kétszáz ezredmásodperccel „kattint”. A hálózatot egy közbeiktatott program lassította.

#kep("/02_ILLUSZTRACIOK/reakcio.svg", 126.0mm, "28.1", [Kétszáz ezredmásodperces utánzott reakció, két pályán mérve. A kiszolgáló órája a teljes hálózati utat a játékos rovására írja.])

#tabla([A mért reakcióidő középértéke, ezredmásodpercben], ([a hálózat oda-vissza], [a kiszolgálón mérve], [a böngészőben mérve],), (([0], [214], [212],), ([20], [238], [208],), ([50], [269], [209],), ([100], [312], [212],), ([200], [416], [207],),), (43.04, 41.48, 41.48,), egyben: true)

A szám érthető: a kiszolgáló akkor indítja az órát, amikor #emph[elküldte] a zöldet, és akkor állítja meg, amikor #emph[megérkezett] a kattintás. A teljes út a játékosra terhelődik. Százas hálózaton a legjobb játékos is lomhának látszik.

#kepalvo("/03_KEPEK_RENDEREK/fotok/myographion.jpg", 78.0mm, "28.2", [Helmholtz myographionja a heidelbergi egyetem múzeumában. Az izom rándulását forgó hengerre rajzolta. Két különböző helyen ingerelte az ideget, és a két görbe közti eltolódás megmondta, mennyit késik a jel az úton.])

== A böngésző saját állapota

Ami csak a képernyőn érdekes, annak nem kell elhagynia a képernyőt. Erre való az #kod("rx.", "client_", "state").

#kodlap([Egy lenyíló rész.], [A kattintásból nem lesz üzenet, a kiszolgáló nem is tud róla.], "", false, ((0, (("", "nyitva = rx.client_state("), ("n", "False"), ("", ")"), )), (0, ()), (0, (("", "rx.vstack("), )), (4, (("", "    rx.button("), ("s", "\"Részletek\""), ("", ", on_click=nyitva.set("), ("k", "lambda "), ("", "n: ~n)),"), )), (4, (("", "    rx.cond(nyitva.value, rx.text("), ("s", "\"A bejárattól balra, vödör van alatta.\""), ("", ")),"), )), (0, (("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"column\","), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesButton,"), ("v", ""), ("v", "{onClick:("), ("v", ""), ("v", "(_e) => ("), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "."), ("v", ""), ("v", "."), ("v", ""), ("v", "."), ("v", ""), ("v", "args) => ("), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", ") => ("), ("v", ""), ("v", "cs$0RxClientStateSet("), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "prev0RxClientStateArg) => !("), ("v", ""), ("v", "prev0RxClientStateArg)))))("), ("v", ""), ("v", "("), ("v", ""), ("v", "{ [\"button\"] : _e?."), ("v", ""), ("v", "[\"button\"], [\"buttons\"] : _e?."), ("v", ""), ("v", "[\"buttons\"], [\"client_x\"] : _e?."), ("v", ""), ("v", "[\"clientX\"], [\"client_y\"] : _e?."), ("v", ""), ("v", "[\"clientY\"], [\"alt_key\"] : _e?."), ("v", ""), ("v", "[\"altKey\"], [\"ctrl_key\"] : _e?."), ("v", ""), ("v", "[\"ctrlKey\"], [\"meta_key\"] : _e?."), ("v", ""), ("v", "[\"metaKey\"], [\"shift_key\"] : _e?."), ("v", ""), ("v", "[\"shiftKey\"], [\"detail\"] : _e?."), ("v", ""), ("v", "[\"detail\"] }), ."), ("v", ""), ("v", "."), ("v", ""), ("v", "."), ("v", ""), ("v", "args)))(_e)))},"), ("v", ""), ("v", "\"Részletek\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "("), ("v", ""), ("v", "cs$0RxClientState?("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"A bejárattól balra, vödör van alatta."), ("v", ""), ("v", "\"))):("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "Fragment,"), ("v", ""), ("v", "{},"), ("v", ""), ("v", ")))))"), )),), repl: true)

A #kod("value") olvassa, a #kod("set") írja. A #kod("set") értéket is kaphat, vagy függvényt, amely a jelenlegi értékből csinál újat.

Két fajta van. Név nélkül annak az oldalnak vagy #kod("rx.memo") elemnek a sajátja, amelyben használod. Névvel az egész alkalmazásé, és a kiszolgáló is elérheti.

#kodlap([A névvel ellátott állapotba a kiszolgáló is tehet értéket, a #kod("push") hívással.], none, "", false, ((0, (("", "fulecske = rx.client_state("), ("s", "\"adatok\""), ("", ", name="), ("s", "\"fulecske\""), ("", ")"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Lap"), ("", "(rx.State):"), )), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "vissza"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("k", "        return "), ("", "fulecske.push("), ("s", "\"adatok\""), ("", ")"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Lap.vissza)"), )), (0, (("v", "▸ böngészőnek: _client_state_set {\"var_name\": \"fulecske\", \"value\": \"adatok\"}"), )),), repl: true)

#tabla([Hova való?], ([ez], [ide],), (([nyitva van-⁠e a menü, melyik fül látszik], [böngésző],), ([egér alatti kiemelés, húzás, rajzolás], [böngésző],), ([szűrő, amely már letöltött sorokat rejt], [böngésző],), ([ami adatbázisba kerül], [kiszolgáló],), ([amit más is lát], [kiszolgáló],), ([amitől pénz, jog vagy mérés függ], [kiszolgáló, akkor is, ha lassabb],),), (67.48, 58.52,), egyben: true)

Az utolsó sor nem elírás. A böngészőben mért idő pontosabb, de hamisítható. Versenyen a kiszolgáló órája a tisztességesebb, még ha pontatlanabb is. A reakcióidő-mérő ezért csak játék.

== Saját JavaScript

Ha a #kod("client_state") kevés, egy sor JavaScript is elsüthető az #kod("rx.", "call_", "script") hívással, és az eredménye visszajuthat egy kezelőhöz. A reakcióidő-mérő órája így működik: az #kod("assets") mappában van egy harmincsoros #kod("stopper.js"), a gomb azt hívja, és csak a kész szám utazik.

#kodlap([Két hívás.], [A #kod("callback") megkapja, amit a JavaScript visszaadott.], "reakcio/reakcio/reakcio.py", false, ((0, (("", "helyi_szin = rx.client_state("), ("s", "\"all\""), ("", ", name="), ("s", "\"helyi_szin\""), ("", ")"), )), (0, ()), (0, (("", "INDIT = rx.call_script("), ("s", "f\"window.stopper.indit({"), ("", "helyi_szin.global_set"), ("s", "!s})\""), ("", ")"), )), (0, (("", "ALLJ = rx.call_script("), ("s", "f\"window.stopper.allj({"), ("", "helyi_szin.global_set"), ("s", "!s})\""), ("", ", callback=Meres.helyi_eredmeny)"), )),), repl: true)

A #kod("global_set") egy JavaScript-függvény, amely a névvel ellátott állapotot írja. A saját kódod így tud szólni a Reflex elemeinek.

#doboz([A határ], [Ahogy a JavaScripted nő, egyre több logika kerül oda, ahol a próbáid nem látják. Néhány sor rendben van. Ha a harmadik fájlnál tartasz, gondold végig, hogy azt az oldalt nem kellene-⁠e inkább React-darabként megírni.])

#place.flush()
#biz((("28.1", [A kiszolgálón át vezető kattintás ideje a hálózat oda-vissza idejével nő.]), ("28.2", [A #kod("client_state") változásából nem lesz üzenet.]), ("28.3", [A név nélküli az oldalé vagy a memóé, a névvel ellátott az egész alkalmazásé.]),), (("28.4", [Ötven ezredmásodperc alatti úton a legtöbb gomb a kiszolgálóval is azonnalinak érződik.]),), (("28.5", [Hol a határ a kényelmes és a zavaró között? Emberenként és feladatonként más.]),))

#place.flush()
#fejezet(29, "Fékek", [Nem minden eseményt kell elküldeni, amit a böngésző észrevesz.], c: lila)
A gerincvelő nemcsak továbbít, hanem gátol is. Ha a combizom megfeszül, a mögötte lévő izomnak el kell ernyednie, különben a láb nem mozdul. Charles Sherrington ezért a #emph[gátlásért] legalább annyit tett, mint az ingerület leírásáért.~#hiv(35)

#kepalvo("/03_KEPEK_RENDEREK/fotok/sherrington.jpg", 56.9mm, "29.1", [Charles Scott Sherrington, aki a reflexek összjátékát leírta. 1932-⁠ben Nobel-díjat kapott, és az előadását a gátlásnak szentelte.])

A böngésző másodpercenként akár száz görgetési eseményt is jelez. Ha mind elindul a dróton, a lap megfullad. Az eseményekre ezért fékeket tehetsz.

#kodlap([A fék a kezelőhöz tapad, és a böngészőben működik.], [A #kod("throttle") szava az ezredmásodperc.], "", false, ((0, (("k", "class "), ("t", "Olvaso"), ("", "(rx.State):"), )), (4, (("", "    hely: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ment"), ("", "("), ("t", "self"), ("", ", hely: "), ("t", "int"), ("", "):"), )), (8, (("t", "        self"), ("", ".hely = hely"), )), (0, ()), (0, ()), (0, (("", "rx.el.div(on_scroll=Olvaso.ment("), ("n", "5"), ("", ").throttle("), ("n", "500"), ("", "))"), )), (0, (("v", "▸ jsx(\"div\",{onScroll:((...args) => (addEvents([(ReflexEvent(\"Olvaso.ment\", ({ [\"hely\"] : 5 }), ({ [\"throttle\"] : 500 })))], args, ({  }))))},)"), )),), repl: true)

#tabla([Öt fék], ([hívás], [hatása], [mikor],), (([#kod(".throttle(500)")], [legfeljebb félmásodpercenként egy], [görgetés, egérmozgás],), ([#kod(".debounce(300)")], [csak ha háromszáz ezredmásodpercig csend volt], [gépelés, csúszka],), ([#kod(".temporal")], [eldobja, ha éppen nincs kapcsolat], [óra, folyamatos adat],), ([#kod(".stop_", "propagation")], [a külső elem nem tud róla], [gomb egy kattintható soron belül],), ([#kod(".prevent_", "default")], [a böngésző a maga dolgát ne tegye], [saját jobbkattintás, link],),), (28.58, 54.66, 42.76,), egyben: true)

#kep("/02_ILLUSZTRACIOK/fekek.svg", 126.0mm, "29.2", [Ugyanaz a kattintássorozat fék nélkül, ritkítva és csendre várva. A pontok az elküldött események.])

A két első különbsége a lényeg. A #emph[ritkító] az elejét engedi át, aztán szünetet tart: jó, ha közben is kell a jelzés. A #emph[kiváró] csak a végét küldi: jó, ha úgyis csak az utolsó érték számít.

== Kattintható sorban gomb

A tábla sora kattintásra megnyitja az esetet. A sorban lévő gomb átveszi. Fék nélkül a gomb mindkettőt elsüti, mert a kattintás a külső elemhez is eljut.

#kodlap([A belső gomb megállítja az eseményt.], [A külső sor nem értesül róla.], "", false, ((0, (("k", "class "), ("t", "Tabla"), ("", "(rx.State):"), )), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "nyit"), ("", "("), ("t", "self"), ("", ", "), ("t", "id"), ("", ": "), ("t", "int"), ("", "):"), )), (8, (("k", "        return "), ("", "rx.redirect("), ("s", "f\"/eset/{"), ("t", "id"), ("s", "}\""), ("", ")"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "atvesz"), ("", "("), ("t", "self"), ("", ", "), ("t", "id"), ("", ": "), ("t", "int"), ("", "):"), )), (8, (("c", "        \"\"\"Átveszi az esetet.\"\"\""), )), (0, ()), (0, ()), (0, (("", "rx.hstack("), )), (4, (("", "    rx.text("), ("s", "\"Megállt a lift\""), ("", "),"), )), (4, (("", "    rx.button("), ("s", "\"Átveszem\""), ("", ", on_click=Tabla.atvesz("), ("n", "7"), ("", ").stop_propagation),"), )), (4, (("", "    on_click=Tabla.nyit("), ("n", "7"), ("", "),"), )), (0, (("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"row\","), ("v", ""), ("v", "onClick:("), ("v", ""), ("v", "(_e) => ("), ("v", ""), ("v", "addEvents("), ("v", ""), ("v", "[("), ("v", ""), ("v", "ReflexEvent("), ("v", ""), ("v", "\"Tabla."), ("v", ""), ("v", "nyit\", ("), ("v", ""), ("v", "{ [\"id\"] : 7 }), ("), ("v", ""), ("v", "{  })))], [_e], ("), ("v", ""), ("v", "{  })))),"), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"Megállt a lift\"),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesButton,"), ("v", ""), ("v", "{onClick:("), ("v", ""), ("v", "(_e) => ("), ("v", ""), ("v", "addEvents("), ("v", ""), ("v", "[("), ("v", ""), ("v", "ReflexEvent("), ("v", ""), ("v", "\"Tabla."), ("v", ""), ("v", "atvesz\", ("), ("v", ""), ("v", "{ [\"id\"] : 7 }), ("), ("v", ""), ("v", "{ [\"stopPropagation\"] : true })))], [_e], ("), ("v", ""), ("v", "{  }))))},"), ("v", ""), ("v", "\"Átveszem\"))"), )),), repl: true)

== Ismétlődő feladat

Néha az kell, hogy valami magától történjen, félpercenként. Erre az #kod("rx.moment") elem való: egy kiírt idő, amely ütemre eseményt is küld.

#kodlap([Harminc másodpercenként egy esemény.], [A #kod("temporal") miatt kapcsolat nélkül nem gyűlik össze.], "", false, ((0, (("k", "class "), ("t", "Ora"), ("", "(rx.State):"), )), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "utem"), ("", "("), ("t", "self"), ("", ", mikor: "), ("t", "str"), ("", "):"), )), (8, (("c", "        \"\"\"Frissít valamit.\"\"\""), )), (0, ()), (0, ()), (0, (("", "rx.moment(interval="), ("n", "30_000"), ("", ", on_change=Ora.utem.temporal, display="), ("s", "\"none\""), ("", ")"), )), (0, (("v", "▸ jsx(Moment,{css:({ [\"display\"] : \"none\" }),interval:30000,onChange:((_ev_0) => (addEvents([(ReflexEvent(\"Ora.utem\", ({ [\"mikor\"] : _ev_0 }), ({ [\"temporal\"] : true })))], [_ev_0], ({  }))))},)"), )),), repl: true)

A #kod("temporal") nélkül érdekes dolog történik. Az alvó laptop félóráig nem küld semmit, aztán felébred, és hatvan elmaradt ütemet próbál pótolni. Ami csak a #emph[mostról] szól, azt ne tartsuk meg későbbre.

#doboz([Kérdezgetni vagy szólni?], [Az ütemezett kérdezés egyszerű és megbízható, de sokszor fölösleges, és mindig késik. Ha a változás a te programodban történik, jobb szólni róla: a 31. fejezet közös állapotával a tábla magától frissül, és csak akkor, ha van miért.])

== A kiszolgáló fékje

A fékek a látogató gépén működnek, tehát udvariasak, nem erősek. Aki a drótra közvetlenül ír, annyi eseményt küld, amennyit akar. A Reflexben erre nincs beépített korlát. A belépésnél ezért magadnak kell számolni a próbálkozásokat, a 40. fejezet szerint, a tömeges kérések ellen pedig az elé tett webkiszolgáló véd, a 44. fejezetben.

#place.flush()
#biz((("29.1", [A #kod("throttle") az elsőt küldi és utána szünetet tart, a #kod("debounce") csend után az utolsót küldi.]), ("29.2", [A #kod("temporal") kapcsolat nélkül eldobja az eseményt.]), ("29.3", [Mind a böngészőben működik.]),), (("29.4", [A gépelés és a csúszka szinte mindig kiváró féket kér.]),), (("29.5", [Kap-⁠e a Reflex beépített korlátot a kiszolgáló oldalán is?]),))

#place.flush()
#fejezet(30, "Oldalak és címek", [Egy cím, egy függvény. Néha ezer cím, egy függvény.], c: lila)
Minden oldal egy függvény, és egy sor, amely megmondja, milyen címen érhető el.

#kodlap([Egy a 7. fejezet öt sorából.], [Az #kod("on_load") eseményei a lap megnyitásakor sülnek el, sorban.], "", false, ((0, (("", "app.add_page(eset, route="), ("s", "\"/eset/[szam]\""), ("", ", title="), ("s", "\"Eset | Ügyelet\""), ("", ", on_load=[Belepes.megnez, EsetLap.betolt])"), )),), repl: true)

Az #kod("add_page") helyett az #kod("@rx.", "page(route=\"/\")") dekorátor is jó, a függvény fölé írva. Kis programban kényelmesebb, nagyobban az egy helyen lévő lista többet ér: ebből látni, mi minden van kint.

== Cím, amelyben adat van

A szögletes zárójel változó részt jelöl. Az #kod("/eset/[szam]") a hetes és a hetvenhetes esetre is illik.

#kodlap([A cím darabja magától állapotváltozó lesz.], [Mindig szöveg, akkor is, ha számnak látszik.], "", false, ((0, (("k", "class "), ("t", "Eset"), ("", "(rx.State):"), )), (4, (("", "    cim: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "megnyit"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".cim = "), ("s", "f\"{"), ("t", "self"), ("", ".szam"), ("s", "}. eset\" "), ("k", "if "), ("t", "self"), ("", ".szam.isdecimal() "), ("k", "else "), ("s", "\"nincs ilyen\""), )), (0, ()), (0, ()), (0, (("", "app.add_page(eset_lapja, route="), ("s", "\"/eset/[szam]\""), ("", ", on_load=Eset.megnyit)"), )),), repl: true)

A #kod("self.szam") mezőt sehol nem írtad le, a típusellenőrző ezért panaszkodni fog rá. Az Ügyelet a teljes címből veszi ki a számot, mert az mindkettőjüknek érthető.

#tabla([Útvonalminták], ([minta], [illik rá], [nem illik rá],), (([#kod("/eset/[szam]")], [#kod("/eset/7")], [#kod("/eset")],), ([#kod("/eset/[szam]/", "kep/[nev]")], [#kod("/eset/", "7/", "kep/", "elso")], [#kod("/eset/7")],), ([#kod("/sugo/[[...", "splat]]")], [#kod("/sugo"), #kod("/sugo/a/b/c")], [#kod("/sugok")],),), (50.45, 43.97, 31.58,), egyben: true)

A címsorba bárki bármit írhat: #kod("/eset/", "hetvenhet"), #kod("/eset/-1"), #kod("/eset/999999"). A kezelő első dolga megnézni, szám-⁠e, és létezik-⁠e.

#kodlap([Az eset lapjának betöltése.], [A nem létező eset nem hiba, hanem egy üres lap, magyarázattal.], "ugyelet/ugyelet/allapot/eset.py", false, ((0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("k", "from "), ("", "..adat "), ("k", "import "), ("", "esetek"), )), (0, (("k", "from "), ("", "..adat.esetek "), ("k", "import "), ("", "Sor"), )), (0, (("k", "from "), ("", ".belepes "), ("k", "import "), ("", "Belepes"), )), (0, (("k", "from "), ("", ".hirdeto "), ("k", "import "), ("", "Hirdeto"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "EsetLap"), ("", "(rx.State):"), )), (4, (("", "    fej: Sor = Sor()"), )), (4, (("", "    leiras: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (4, (("", "    kep: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (4, (("", "    naplo: "), ("t", "list"), ("", "["), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "]] = []"), )), (0, ()), (4, (("k", "    def "), ("f", "_szam"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "int"), ("", ":"), )), (8, (("c", "        \"\"\"A cím utolsó tagja. Azt a látogató írja, ezért itt lesz belőle szám.\"\"\""), )), (8, (("", "        nyers = "), ("t", "self"), ("", ".router.url.path.rstrip("), ("s", "\"/\""), ("", ").rpartition("), ("s", "\"/\""), ("", ")["), ("n", "2"), ("", "]"), )), (8, (("k", "        return "), ("t", "int"), ("", "(nyers) "), ("k", "if "), ("", "nyers.isdecimal() "), ("k", "else "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "betolt"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("", "        e = "), ("k", "await "), ("", "esetek.egy("), ("t", "self"), ("", "._szam())"), )), (8, (("k", "        if "), ("", "e "), ("k", "is "), ("n", "None"), ("", ":"), )), (12, (("t", "            self"), ("", ".fej = Sor()"), )), (12, (("k", "            return"), )), (8, (("t", "        self"), ("", ".fej, "), ("t", "self"), ("", ".leiras, "), ("t", "self"), ("", ".kep = esetek.sorra(e), e.leiras, e.kep"), )), (8, (("t", "        self"), ("", ".naplo = [{"), ("s", "\"ki\""), ("", ": b.ki, "), ("s", "\"szoveg\""), ("", ": b.szoveg, "), ("s", "\"mikor\""), ("", ": b.mikor.isoformat()} "), ("k", "for "), ("", "b "), ("k", "in "), ("", "e.bejegyzesek]"), )),), repl: true)

== Mit tudunk a címről?

#kodlap([A #kod("router.url") a teljes cím, részekre bontva.], [A kérdőjel utáni rész is itt van.], "", false, ((0, (("k", "class "), ("t", "Hol"), ("", "(rx.State):"), )), (4, (("", "    szuro: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "nez"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        print"), ("", "("), ("t", "self"), ("", ".router.url.path, "), ("t", "dict"), ("", "("), ("t", "self"), ("", ".router.url.query_parameters))"), )), (8, (("t", "        self"), ("", ".szuro = "), ("t", "self"), ("", ".router.url.query_parameters.get("), ("s", "\"mutat\""), ("", ", "), ("s", "\"nyitott\""), ("", ")"), )), (0, ()), (0, ()), (0, (("", "ful = Ful("), ("s", "\"/tabla?mutat=kesz\""), ("", ")"), )), (0, (("", "ful(Hol.nez)"), )), (0, (("v", "▸ /tabla {'mutat': 'kesz'}"), )), (0, (("v", "▸ delta: Hol {\"szuro\": \"kesz\"}"), )),), repl: true)

Ami a címben van, az megosztható, könyvjelzőzhető, és a vissza gomb is érti. Ha a szűrőt a kérdőjel mögé teszed, a kolléga pontosan azt a táblát látja, amit elküldtél neki. Ami csak állapotban van, az a fül titka marad.

A címhez jelszót, kulcsot, személyes adatot viszont ne tegyél. Benne marad az előzményekben és minden naplóban, amerre elhalad.

#kep("/02_ILLUSZTRACIOK/utvonal.svg", 126.0mm, "30.1", [A böngésző cserél lapot, a kiszolgáló adatot. A linkre kattintva nincs új letöltés, csak az #kod("on_load") esemény megy át.])

== Lapváltás újratöltés nélkül

A belső #kod("rx.link") nem tölt le új HTML-t. A React Router kicseréli az oldalt, és az #kod("on_load") lefut.~#hiv(14) Az állapot megmarad, mert ugyanaz a fül.

Ebből következik egy gyakori meglepetés. A #kod("/eset/7") lapról a #kod("/eset/8") lapra lépve ugyanaz az állapotosztály szolgál ki, és amíg az új adat megérkezik, a régi látszik. Lassú lekérdezésnél az #kod("on_load") első dolga legyen kiüríteni a mezőket, utána egy #kod("yield"), és csak aztán a kérdés.

== Ami nem látszik a lapon

Az #kod("add_page") adja a böngészőfül feliratát (#kod("title")), a keresőknek szánt leírást (#kod("description")) és a megosztáskor látszó képet (#kod("image")). A #kod("SitemapPlugin"), amelyet az #kod("rxconfig.py") fájlban kapcsolsz be, oldaltérképet készít a keresőknek.

A nem létező címre a Reflex egyetlen angol sort mutat. Sajátot a #kod("404") útvonallal adsz: #kod("app.", "add_", "page(nincs, route=\"404\")").

#place.flush()
#biz((("30.1", [A címben a szögletes zárójel változó, amely szövegként érkezik az állapotba.]), ("30.2", [A belső link nem tölti újra a lapot, az #kod("on_load") viszont minden megnyitáskor lefut.]),), (("30.3", [Ami megosztható, tedd a címbe; ami személyes, hagyd az állapotban.]),), (("30.4", [Mennyire találják meg a keresők azt, ami csak a kapcsolat felépülése után jelenik meg? Az előre elkészített HTML-ben a kezdőértékek vannak.]),))

#place.flush()
#fejezet(31, "Közös állapot", [Ákos átveszi az esetet. Emese képernyőjén is eltűnik a gomb. Ki szólt neki?], c: lila)
Eddig minden fül magányos volt. Az #kod("rx.", "Shared", "State") olyan állapot, amelyhez több fül is hozzákapcsolódhat. Ha bármelyik ír bele, mindegyik megkapja.

#kodlap([Egy közös számláló.], [A kapcsolódás neve dönti el, ki kivel osztozik.], "", false, ((0, (("k", "class "), ("t", "Fal"), ("", "(rx.SharedState):"), )), (4, (("", "    jelenlevok: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "belep"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("", "        kozos = "), ("k", "await "), ("t", "self"), ("", "._link_to("), ("s", "\"fal\""), ("", ")"), )), (8, (("", "        kozos.jelenlevok += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "egyik, masik = Ful(nev="), ("s", "\"Ákos\""), ("", "), Ful(nev="), ("s", "\"Emese\""), ("", ")"), )), (0, (("", "egyik(Fal.belep)"), )), (0, (("", "masik(Fal.belep)"), )), (0, (("v", "▸ [Ákos] delta: Fal {\"jelenlevok\": 1}"), )), (0, (("v", "▸ [Emese] delta: Fal {\"jelenlevok\": 2}"), )), (0, (("v", "▸ [Ákos] delta: Fal {\"jelenlevok\": 2}"), )),), repl: true)

A második belépés Ákosnál is megjelent, pedig ő nem csinált semmit. A #kod("_link_to") a közös névhez tartozó példányt adja vissza, és azontúl a fül annak a változásait is megkapja.

A névből annyi közös példány lehet, amennyi kell. #kod("\"fal\"") mindenkié, #kod("f\"eset-{szam}\"") azoké, akik ugyanazt az esetet nézik.

#kep("/02_ILLUSZTRACIOK/kozos.svg", 126.0mm, "31.1", [Két fül és egy közös példány. A változás mindkettőhöz elér, a saját állapotuk közben külön marad.])

== Mennyit tegyünk bele?

Kézenfekvő volna az egész táblát közös állapotba tenni. Ezt próbáltuk, és meg is mértük, mi történik. Három dolog derült ki.

#strong[A nagy lista mindenkinek elmegy.] A 23. fejezetből tudjuk, hogy a delta nem részletez. Egy átvétel az egész táblát elküldi minden nézőnek.

#strong[A függő számított változók is újrafutnak.] A közös példányhoz kapcsolt fülnél minden eseménykor újraszámolódik minden, ami a közös mezőt olvassa, akkor is, ha az nem változott.

#kodlap([Emese a #emph[saját] gombját nyomja.], [A közös mező nem változott, a számított érték mégis újra fut.], "", false, ((0, (("k", "class "), ("t", "Fal"), ("", "(rx.SharedState):"), )), (4, (("", "    jelenlevok: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "belep"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("", "        ("), ("k", "await "), ("t", "self"), ("", "._link_to("), ("s", "\"fal\""), ("", ")).jelenlevok += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Sajat"), ("", "(rx.State):"), )), (4, (("", "    n: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var(initial_value="), ("s", "\"\""), ("", ")"), )), (4, (("k", "    async def "), ("f", "felirat"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "str"), ("", ":"), )), (8, (("", "        fal = "), ("k", "await "), ("t", "self"), ("", ".get_state(Fal)"), )), (8, (("t", "        print"), ("", "("), ("s", "\"  [számolok]\""), ("", ")"), )), (8, (("k", "        return "), ("s", "f\"{"), ("", "fal.jelenlevok"), ("s", "} jelenlévő\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "nyom"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".n += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful(nev="), ("s", "\"Emese\""), ("", ")"), )), (0, (("", "ful(Fal.belep)"), )), (0, (("t", "print"), ("", "("), ("s", "\"--- saját gomb\""), ("", ")"), )), (0, (("", "ful(Sajat.nyom)"), )), (0, (("v", "▸   [számolok]"), )), (0, (("v", "▸   [számolok]"), )), (0, (("v", "▸   [számolok]"), )), (0, (("v", "▸ [Emese] delta: Fal {\"jelenlevok\": 1}, Sajat {\"felirat\": \"1 jelenlévő\"}"), )), (0, (("v", "▸ --- saját gomb"), )), (0, (("v", "▸   [számolok]"), )), (0, (("v", "▸ [Emese] delta: Sajat {\"n\": 1, \"felirat\": \"1 jelenlévő\"}"), )),), repl: true)

#strong[A közös példány túléli az embereket.] Az állapot a lemezre is kikerül. Ha a program leállt, és közben valaki bezárta a lapot, a „jelenlévők” száma sosem csökken le.

== Az Ügyelet megoldása

A közös állapotban nem az adat van, hanem egyetlen szám: #emph[hányadik változatnál tartunk]. Aki változtat, növeli. Aki látja, hogy nőtt, az adatbázisból frissíti a sajátját.

#kodlap([A Hirdető.], [Egy sorszám, és háttérmezőben a nézők névsora, fülenként.], "ugyelet/ugyelet/allapot/hirdeto.py", false, ((0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("k", "from "), ("", ".belepes "), ("k", "import "), ("", "Belepes"), )), (0, ()), (0, (("", "TABLA = "), ("s", "\"tabla\""), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Hirdeto"), ("", "(rx.SharedState):"), )), (4, (("", "    valtozat: "), ("t", "int "), ("", "= "), ("n", "0"), )), (4, (("", "    _itt: "), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "] = {}"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "nezok"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "list"), ("", "["), ("t", "str"), ("", "]:"), )), (8, (("k", "        return "), ("t", "sorted"), ("", "("), ("t", "set"), ("", "("), ("t", "self"), ("", "._itt.values()))"), )), (0, ()), (4, (("k", "    def "), ("f", "szol"), ("", "("), ("t", "self"), ("", ") -> "), ("n", "None"), ("", ":"), )), (8, (("c", "        \"\"\"Valami változott az esetek között. Nem esemény: böngészőből nem hívható.\"\"\""), )), (8, (("t", "        self"), ("", ".valtozat += "), ("n", "1"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "csatlakozik"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("c", "        \"\"\"Fölírja ezt a fület a nézők közé, és kihúzza, akit egy újraindítás ott felejtett.\"\"\""), )), (8, (("", "        nev = ("), ("k", "await "), ("t", "self"), ("", ".get_state(Belepes)).nev"), )), (8, (("", "        kozos = "), ("t", "self "), ("k", "if "), ("t", "self"), ("", "._linked_to "), ("k", "else await "), ("t", "self"), ("", "._link_to(TABLA)"), )), (8, (("", "        kapcsolatok = rx.get_token_manager()"), )), (8, (("", "        maradt = {j: n "), ("k", "for "), ("", "j, n "), ("k", "in "), ("", "kozos._itt.items() "), ("k", "if await "), ("", "kapcsolatok.is_token_connected(j)}"), )), (8, (("", "        kozos._itt = maradt | {"), ("t", "self"), ("", ".router.session.client_token: nev "), ("k", "or "), ("s", "\"vendég\""), ("", "}"), )), (8, (("k", "        return "), ("", "Hirdeto.figyel"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event(background="), ("n", "True"), ("", ")"), )), (4, (("k", "    async def "), ("f", "figyel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("c", "        \"\"\"Kihúzza, ha a kapcsolat megszakad.\"\"\""), )), (8, (("", "        jel = "), ("t", "self"), ("", ".router.session.client_token"), )), (8, (("k", "        await "), ("", "rx.get_token_manager().when_token_disconnects(jel).wait()"), )), (8, (("k", "        async with "), ("t", "self"), ("", ":"), )), (12, (("t", "            self"), ("", "._itt.pop(jel, "), ("n", "None"), ("", ")"), )),), repl: true)

A lapon a 16. fejezet #kod("Valtozaskor") eleme figyeli a sorszámot, és ha más lett, elsüti a #kod("Tabla.frissit") eseményt. Minden fül a #emph[saját] szűrőjével, a #emph[saját] jogaival kérdez.

#kep("/02_ILLUSZTRACIOK/hirdeto.svg", 126.0mm, "31.2", [Az átvétel útja. Egy szám megy mindenkihez, és ki-ki annyit kérdez le az adatbázisból, amennyit lát belőle.])

Ez két kör egy helyett: előbb a szám, aztán a friss tábla. Cserébe a dróton nem utazik olyasmi, amit valaki nem láthat, és a közös példány mindig pár bájt marad.

Ha tudni akarod, jól működik-⁠e, nyiss két ablakot egymás mellé, két különböző belépéssel. Az egyikben vedd át az esetet, a másikban nézd, eltűnik-⁠e a gomb. A 43. fejezetben ezt a próbapad is megteszi.

== Ki van itt?

A tábla alján ott áll, kik nézik éppen. Belépni könnyű, a #emph[kilépésről] viszont senki nem szól: aki lecsukja a laptopot, nem küld búcsúlevelet. A Hirdető ezért háttérkezelőt indít minden fülhöz. A #kod("when_", "token_", "disconnects") addig vár, amíg a kapcsolat megszakad, és akkor kihúzza a nevet.

Marad egy eset: a program közben leállt, a várakozó kezelővel együtt. Ezért új néző érkezésekor a #kod("csatlakozik") végignézi a névsort, és törli, akinek nincs élő kapcsolata.

#place.flush()
#biz((("31.1", [A #kod("SharedState") változása minden kapcsolt fülhöz eljut.]), ("31.2", [Kapcsolt fülnél a közös mezőt olvasó számított változók minden eseménykor újrafutnak, a 0.12.1 kiadásban így mértük.]), ("31.3", [A közös példány az újraindítást is túléli.]),), (("31.4", [Közös állapotba jelzés való, nem adat.]),), (("31.5", [Változik-⁠e a fölösleges újraszámolás a későbbi kiadásokban? A forrás szerint most szándékos.]),))

#place.flush()
#fejezet(32, "Hibák", [Kinek mit mondj, ha valami elromlott?], c: lila)
A hibának három közönsége van. A fejlesztő fordításkor látja, az üzemeltető a naplóban, a látogató a képernyőn. Mindháromnak más kell.

== Ami fordításkor derül ki

A legolcsóbb hiba. A Reflex a 0.9 óta egyre többet fog meg ekkor: elírt tulajdonság típusa, össze nem illő űrlap, #kod("if") egy változón, rossz eseményparaméter.

#kodlap([Számot kap, ahol szöveg kellene.], [A hibaüzenet az elem, a tulajdonság és a várt típus.], "", false, ((0, (("", "rx.button("), ("s", "\"Mentés\""), ("", ", loading="), ("s", "\"igen\""), ("", ")"), )), (0, (("e", "▸ TypeError: Invalid var passed for prop Button.loading, expected type <class 'bool'>, got value 'igen' of type <class 'str'>."), )),), repl: true)

Amit #emph[nem] fog meg: az ismeretlen nevű tulajdonságot. Az a 10. fejezet szerint stílus lesz.

== Ami futás közben

Ha egy kezelő kivételt dob, három dolog történik. A naplóba kerül a teljes nyomkövetés. A látogató egy felugró üzenetet kap. A harmadikra kevesen számítanak: amit a kezelő a kivétel előtt az állapotba írt, az ott marad.

#kodlap([A kezelő félúton elhasal.], [Ami előtte módosult, elmegy a böngészőbe.], "", false, ((0, (("k", "class "), ("t", "Oszto"), ("", "(rx.State):"), )), (4, (("", "    a: "), ("t", "int "), ("", "= "), ("n", "0"), )), (4, (("", "    b: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "rossz"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".a = "), ("n", "1"), )), (8, (("t", "        self"), ("", ".b = "), ("n", "1 "), ("", "// "), ("n", "0"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Oszto.rossz)"), )), (0, (("v", "▸ delta: Oszto {\"a\": 1}"), )), (0, (("e", "▸ ZeroDivisionError: integer division or modulo by zero"), )),), repl: true)

Az #kod("a") értéke egyes lett, a #kod("b") nulla maradt, és a látogató ezt a felemás állapotot látja. #emph[Nincs visszagörgetés], mint egy adatbázisban. Ha a kezelő több lépésből áll, és félúton megállhat, előbb számolj helyi változókba, és csak a végén írj az állapotba.

== A saját üzeneted

Az alapértelmezett felugró üzenet angol, és fejlesztéskor a kivétel szövegét is mutatja. Az Ügyelet sajátot ad.

#kodlap([A látogató egy mondatot és egy rövid jelet kap, a napló mindent.], [A paraméter neve kötelezően #kod("exception").], "ugyelet/ugyelet/ugyelet.py", false, ((0, (("k", "def "), ("f", "hibara"), ("", "(exception: Exception) -> rx.event.EventSpec:"), )), (4, (("c", "    \"\"\"Ami az eseményekben elszáll: a részletek a naplóba, a látogatónak egy mondat és egy jel.\"\"\""), )), (4, (("", "    jel = secrets.token_hex("), ("n", "3"), ("", ")"), )), (4, (("", "    naplo.error("), ("s", "\"eseményhiba %s\""), ("", ", jel, exc_info=exception)"), )), (4, (("k", "    return "), ("", "rx.toast.error("), ("s", "f\"Valami elromlott. Próbáld újra egy perc múlva. (Hibajel: {"), ("", "jel"), ("s", "})\""), ("", ")"), )),), repl: true)

Három szabálya van. Emberi nyelven szól. Nem árul el semmit a belsejéről: a táblanév, a fájlút és a verziószám a támadónak ajándék. És ad valamit, amivel a látogató kezdhet valamit, itt egy hibajelet, amelyet telefonon be lehet olvasni, és a naplóban is megtalálsz.

== Várt és váratlan

A „nincs ilyen eset” nem kivétel, hanem válasz. A „már Ákosnál van” szintén. Amire számítasz, arra legyen rendes ág a kezelőben, és mondd el a látogatónak. Kivételnek az maradjon, amire nem számítottál.

#kodlap([A várt eset szöveg, a váratlan kivétel.], [A hívó mindkettőt meg tudja különböztetni.], "", false, ((0, (("k", "def "), ("f", "atvesz"), ("", "(szabad: "), ("t", "bool"), ("", ") -> "), ("t", "str"), ("", ":"), )), (4, (("k", "    return "), ("s", "\"tiéd\" "), ("k", "if "), ("", "szabad "), ("k", "else "), ("s", "\"már másnál van\""), )), (0, ()), (0, ()), (0, (("", "atvesz("), ("n", "False"), ("", ")"), )), (0, (("v", "▸ 'már másnál van'"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/hibak.svg", 126.0mm, "32.1", [Ugyanaz a hiba három szemmel. A naplóban minden benne van, a képernyőn csak az, amivel a látogató kezdhet valamit.])

== Megszakadt kapcsolat

A leggyakoribb hiba nem a tiéd. A vonat bemegy az alagútba. A Reflex ilyenkor kis jelet tesz ki a sarokba, és próbálkozik. Az alatt elsütött események a böngészőben várnak, és a kapcsolat visszatértekor elindulnak, kivéve amelyikre #kod("temporal") féket tettél.

Ha a megszakadás hosszabb volt, mint az állapot élettartama, a fül új állapotot kap. A képernyő visszaugrik az alaphelyzetbe. Hosszú űrlapnál érdemes a félkész szöveget a böngészőben is őrizni, a 36. fejezet szerint.

#tabla([Gyakori hibák, és hol keresd], ([jelenség], [ok],), (([„mindig a kezdőérték látszik”], [Python #kod("if") vagy f-szöveg az oldalfüggvényben, elemen kívül],), ([a gomb nem csinál semmit], [nincs kapcsolat: rossz #kod("api_url"), vagy a proxy nem engedi a WebSocketet],), ([„a kattintás egyet késik”], [nem követett objektum belsejét módosítottad],), ([régi lap jön vissza élesítés után], [a böngésző gyorstára, 44. fejezet],), ([a számított érték beragadt], [külső adatból számol, 20. fejezet],), ([hálózati hiba más gépről], [a kiszolgáló csak a saját gépedre figyel],),), (46.65, 79.35,), egyben: true)

#place.flush()
#biz((("32.1", [A kivétel a naplóba kerül, a látogató felugró üzenetet kap.]), ("32.2", [A kezelőben addig módosított mezők megmaradnak, és el is mennek a böngészőbe.]),), (("32.3", [A várt eseteket jobb válaszként kezelni, nem kivételként.]),), (("32.4", [Mennyit mondjunk a látogatónak? Eleget, hogy tovább tudjon lépni.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Ötödik rész], [Az emlékezet], 5, borostyan, ((33, [Adatbázis]), (34, [Lekérdezések]), (35, [A séma változik]), (36, [A böngésző fiókjai]), (37, [Fájlok föl és le]), (38, [API a gépeknek]),))

#fejezet(33, "Adatbázis", [Az állapot elfelejt. Az emlékezet máshol lakik.], c: borostyan)
Az állapot egy fülé, és egy óráig él. Ami ennél tovább kell, vagy másnak is kell, az adatbázisba kerül. A Reflex nem írt saját adatbázisréteget. A SQLAlchemyt használja, a Python-világ húszéves, megbízható eszközét.~#hiv(36)

#doboz([Ha régebbi leírást olvasol], [Az #kod("rx.Model") és az #kod("rx.session") 0.9.2 óta elavult. Működnek, de új programba a sima SQLAlchemy való, és ez a fejezet azt mutatja. A legtöbb interneten talált példa még a régit használja.])

== Beállítás

Két cím kell, ugyanarra az adatbázisra. Az egyikkel a Reflex parancsai dolgoznak, a másikkal a programod.

#kodlap([A két cím az Ügyelet beállításai közül.], [Az #kod("aiosqlite") az aszinkron meghajtó, amely nem állítja meg a többi látogatót. PostgreSQL-hez az #kod("asyncpg") való.], "", false, ((0, (("", "db_url="), ("s", "\"sqlite:///ugyelet.db\""), ("", ","), )), (0, (("", "async_db_url="), ("s", "\"sqlite+aiosqlite:///ugyelet.db\""), ("", ","), )),), repl: true)

Fejlesztéshez az SQLite tökéletes: egy fájl, semmi telepítés. Élesben a PostgreSQL a szokásos választás. A programhoz nem kell nyúlni, a #kod("REFLEX_DB_URL") és a #kod("REFLEX_", "ASYNC_", "DB_", "URL") környezeti változó fölülírja a két címet.

== Táblák osztályként

#kodlap([Az eset és a hozzá tartozó bejegyzések.], [A #kod("Mapped[…]") típusból lesz az oszlop típusa, a kérdőjel helyett a #kod("| None") jelenti az üresen hagyhatót.], "ugyelet/ugyelet/adat/modellek.py", false, ((0, (("k", "class "), ("t", "Eset"), ("", "(Alap):"), )), (4, (("", "    __tablename__ = "), ("s", "\"eset\""), )), (0, ()), (4, (("t", "    id"), ("", ": Mapped["), ("t", "int"), ("", "] = mapped_column(init="), ("n", "False"), ("", ", primary_key="), ("n", "True"), ("", ")"), )), (4, (("", "    cim: Mapped["), ("t", "str"), ("", "] = mapped_column(String("), ("n", "120"), ("", "))"), )), (4, (("", "    hely: Mapped["), ("t", "str"), ("", "] = mapped_column(String("), ("n", "60"), ("", "))"), )), (4, (("", "    leiras: Mapped["), ("t", "str"), ("", "]"), )), (4, (("", "    bejelento_id: Mapped["), ("t", "int "), ("", "| "), ("n", "None"), ("", "] = mapped_column(ForeignKey("), ("s", "\"ember.id\""), ("", "), default="), ("n", "None"), ("", ")"), )), (4, (("", "    felelos_id: Mapped["), ("t", "int "), ("", "| "), ("n", "None"), ("", "] = mapped_column(ForeignKey("), ("s", "\"ember.id\""), ("", "), default="), ("n", "None"), ("", ")"), )), (4, (("", "    surgos: Mapped["), ("t", "bool"), ("", "] = mapped_column(default="), ("n", "False"), ("", ")"), )), (4, (("", "    allapot: Mapped["), ("t", "str"), ("", "] = mapped_column(String("), ("n", "12"), ("", "), default="), ("s", "\"uj\""), ("", ", index="), ("n", "True"), ("", ")"), )), (4, (("", "    kep: Mapped["), ("t", "str"), ("", "] = mapped_column(default="), ("s", "\"\""), ("", ")"), )), (4, (("", "    mikor: Mapped[datetime] = mapped_column(Ido, default_factory=most, index="), ("n", "True"), ("", ")"), )), (4, (("", "    lezarva: Mapped[datetime | "), ("n", "None"), ("", "] = mapped_column(Ido, default="), ("n", "None"), ("", ")"), )), (4, (("", "    felelos: Mapped[Ember | "), ("n", "None"), ("", "] = relationship(foreign_keys=[felelos_id], init="), ("n", "False"), ("", ", "), ("t", "repr"), ("", "="), ("n", "False"), ("", ")"), )), (4, (("", "    bejegyzesek: Mapped["), ("t", "list"), ("", "["), ("s", "\"Bejegyzes\""), ("", "]] = relationship(default_factory="), ("t", "list"), ("", ", "), ("t", "repr"), ("", "="), ("n", "False"), ("", ", order_by="), ("s", "\"Bejegyzes.id\""), ("", ")"), )),), repl: true)

Az osztályok őse a #kod("Mapped", "As", "Dataclass") és a #kod("Declarative", "Base"). Az első miatt a modell egyben adatosztály is, tehát a Reflex állapotában is elférne. Az Ügyelet mégsem teszi oda: egy #kod("Sor") nevű kis adatosztályba másolja, amit a tábla mutat. Így a lakó jelszavának lenyomata véletlenül sem kerülhet a dróton túlra.

== Az idő csapdája

#kodlap([Saját oszloptípus.], [Befelé egyezményes időre vált, kifelé visszateszi mellé az időzónát.], "ugyelet/ugyelet/adat/modellek.py", false, ((0, (("k", "class "), ("t", "Ido"), ("", "(TypeDecorator[datetime]):"), )), (4, (("c", "    \"\"\"Mindig UTC. Az SQLite eldobja az időzónát, ezért olvasáskor visszatesszük.\"\"\""), )), (0, ()), (4, (("", "    impl = DateTime"), )), (4, (("", "    cache_ok = "), ("n", "True"), )), (0, ()), (4, (("k", "    def "), ("f", "process_bind_param"), ("", "("), ("t", "self"), ("", ", ertek: datetime | "), ("n", "None"), ("", ", _):"), )), (8, (("k", "        return "), ("", "ertek.astimezone(UTC).replace(tzinfo="), ("n", "None"), ("", ") "), ("k", "if "), ("", "ertek "), ("k", "else "), ("n", "None"), )), (0, ()), (4, (("k", "    def "), ("f", "process_result_value"), ("", "("), ("t", "self"), ("", ", ertek: datetime | "), ("n", "None"), ("", ", _):"), )), (8, (("k", "        return "), ("", "ertek.replace(tzinfo=UTC) "), ("k", "if "), ("", "ertek "), ("k", "else "), ("n", "None"), )),), repl: true)

Az SQLite nem ismeri az időzónát. Beleírsz egy egyezményes időt, és amit visszakapsz, arról már nem derül ki, hogy az. Összehasonlításkor kivétel, kiíráskor két óra tévedés a vége. Ez a tucatnyi sor elejét veszi.

#kep("/02_ILLUSZTRACIOK/idozona.svg", 126.0mm, "33.1", [Ugyanaz a pillanat három helyen: a kiszolgálón, az adatbázisban és a látogató képernyőjén. Csak az utolsó helyi idő.])

A szabály egyszerű: tárolni mindig egyezményes időt, helyi időre csak a látogató képernyőjén váltani. Az Ügyeletben ezt az #kod("rx.moment") végzi, a böngésző saját időzónájával.

== A kapcsolat

#kodlap([A motor egyetlen példány, modulszinten.], [A #kod("Kapcsolat()") minden kéréshez új munkamenetet ad belőle.], "ugyelet/ugyelet/adat/kapcsolat.py", false, ((0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, (("k", "from "), ("", "sqlalchemy "), ("k", "import "), ("", "event"), )), (0, (("k", "from "), ("", "sqlalchemy.ext.asyncio "), ("k", "import "), ("", "async_sessionmaker, create_async_engine"), )), (0, ()), (0, (("", "motor = create_async_engine("), ("t", "str"), ("", "(rx.config.get_config().async_db_url))"), )), (0, (("", "Kapcsolat = async_sessionmaker(motor, expire_on_commit="), ("n", "False"), ("", ")"), )), (0, ()), (0, ()), (0, (("a", "@event"), ("", ".listens_for(motor.sync_engine, "), ("s", "\"connect\""), ("", ")"), )), (0, (("k", "def "), ("f", "_beallit"), ("", "(kapcsolat, _):"), )), (4, (("", "    kapcsolat.execute("), ("s", "\"PRAGMA foreign_keys = ON\""), ("", ")"), )), (4, (("", "    kapcsolat.execute("), ("s", "\"PRAGMA journal_mode = WAL\""), ("", ")"), )),), repl: true)

Az SQLite két beállítást kap. A #kod("journal_", "mode=", "WAL") miatt olvasni lehet írás közben is. A #kod("foreign_", "keys=", "ON") pedig bekapcsolja a hivatkozások ellenőrzését, amely az SQLite-ban meglepő módon alapból ki van kapcsolva.~#hiv(37)

#kodlap([A használat mintája.], [Az #kod("async with") végén a kapcsolat visszakerül, kivételnél is.], "", false, ((0, (("k", "async with "), ("", "Kapcsolat() "), ("k", "as "), ("", "k:"), )), (4, (("", "    eset = "), ("k", "await "), ("", "k.get(Eset, "), ("n", "7"), ("", ")"), )), (4, (("", "    eset.allapot = "), ("s", "\"kesz\""), )), (4, (("k", "    await "), ("", "k.commit()"), )),), repl: true)

== Hol legyen a kód?

Az Ügyelet szabálya: állapotosztályban nincs lekérdezés, és az #kod("adat") mappában nincs Reflex. A kezelő függvényt hív, az visszaad valamit, és a kezelő azt írja az állapotba. Így az adatréteget külön lehet próbálni, és ha egyszer nem Reflex lesz a felület, változatlanul marad.

#place.flush()
#biz((("33.1", [Az #kod("rx.Model") 0.9.2 óta elavult, helyette sima SQLAlchemy való.]), ("33.2", [Az SQLite nem őrzi meg az időzónát, és alapból nem ellenőrzi a hivatkozásokat.]),), (("33.3", [A felület és az adatréteg szétválasztása már kis programnál is megtérül.]),), (("33.4", [Mikor kell PostgreSQL? Ha egyszerre többen írnak, vagy több gépen fut a program.]),))

#place.flush()
#fejezet(34, "Lekérdezések", [Kérdezd meg pontosan azt, amit mutatni fogsz.], c: borostyan)
#kodlap([A tábla lekérdezése.], [Szűrés, keresés, rendezés, lapozás, mind az adatbázisban.], "ugyelet/ugyelet/adat/esetek.py", false, ((0, (("k", "def "), ("f", "szukit"), ("", "(q: Select[Any], szuro: "), ("t", "str"), ("", ", keres: "), ("t", "str"), ("", ") -> Select[Any]:"), )), (4, (("k", "    if "), ("", "szuro == "), ("s", "\"nyitott\""), ("", ":"), )), (8, (("", "        q = q.where(Eset.allapot != "), ("s", "\"kesz\""), ("", ")"), )), (4, (("k", "    elif "), ("", "szuro != "), ("s", "\"mind\""), ("", ":"), )), (8, (("", "        q = q.where(Eset.allapot == szuro)"), )), (4, (("k", "    if "), ("", "keres:"), )), (8, (("", "        q = q.where(or_(Eset.cim.contains(keres, autoescape="), ("n", "True"), ("", "), Eset.hely.contains(keres, autoescape="), ("n", "True"), ("", ")))"), )), (4, (("k", "    return "), ("", "q"), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "lista"), ("", "(szuro: "), ("t", "str "), ("", "= "), ("s", "\"nyitott\""), ("", ", keres: "), ("t", "str "), ("", "= "), ("s", "\"\""), ("", ", lap: "), ("t", "int "), ("", "= "), ("n", "1"), ("", ") -> Oldal:"), )), (4, (("c", "    \"\"\"Egy lapnyi eset: a sürgős elöl, utána a legfrissebb.\"\"\""), )), (4, (("", "    q = szukit(select(Eset), szuro, keres).options(selectinload(Eset.felelos))"), )), (4, (("", "    q = q.order_by(Eset.surgos.desc(), Eset.mikor.desc(), Eset.id.desc())"), )), (4, (("k", "    async with "), ("", "Kapcsolat() "), ("k", "as "), ("", "k:"), )), (8, (("", "        ossz = "), ("k", "await "), ("", "k.scalar(szukit(select(func.count(Eset.id)), szuro, keres)) "), ("k", "or "), ("n", "0"), )), (8, (("", "        sorok = "), ("k", "await "), ("", "k.scalars(q.limit(LAPMERET).offset((lap - "), ("n", "1"), ("", ") * LAPMERET))"), )), (8, (("k", "        return "), ("", "Oldal([sorra(e) "), ("k", "for "), ("", "e "), ("k", "in "), ("", "sorok], ossz, "), ("t", "max"), ("", "("), ("n", "1"), ("", ", math.ceil(ossz / LAPMERET)))"), )),), repl: true)

Négy dolgot csinál, amit Pythonban is meg lehetne: szűr, rendez, számol, vág. Mégis az adatbázis végzi, mert ott az index, és mert így nem utazik ezer sor a semmiért.

== Keresés

A keresett szöveg a látogatótól jön. A SQLAlchemy nem fűzi bele a lekérdezésbe, hanem külön küldi, ezért nem lehet vele kitörni belőle. Van viszont egy finomság: a #kod("%") és a #kod("_") jelnek a #kod("LIKE") keresésben külön jelentése van. Az #kod("autoescape=", "True") ezeket is közönséges betűvé teszi.

#kodlap([A lekérdezés és az értékek külön utaznak.], [A látogató szövege sosem lesz parancs.], "", false, ((0, (("k", "from "), ("", "sqlalchemy "), ("k", "import "), ("", "Column, Integer, MetaData, String, Table, select"), )), (0, ()), (0, (("", "eset = Table("), ("s", "\"eset\""), ("", ", MetaData(), Column("), ("s", "\"id\""), ("", ", Integer), Column("), ("s", "\"cim\""), ("", ", String))"), )), (0, (("", "kerdes = select(eset.c.id).where(eset.c.cim.contains("), ("s", "\"100%'; --\""), ("", ", autoescape="), ("n", "True"), ("", "))"), )), (0, (("t", "print"), ("", "(kerdes.compile().params)"), )), (0, (("v", "▸ {'cim_1': \"100/%'; --\"}"), )),), repl: true)

== A sok kis kérdés

A tábla minden sora mutatja, ki az eset gazdája. Ha soronként kérdezed meg, húsz sorhoz huszonegy lekérdezés kell. Kicsiben észrevétlen, nagyban ez a leggyakoribb oka a lassú lapnak.

#kodlap([Ugyanaz a húsz sor kétféleképpen.], [A számláló minden lekérdezést megfog.], "", false, ((0, (("k", "from "), ("", "sqlalchemy "), ("k", "import "), ("", "ForeignKey, create_engine, event"), )), (0, (("k", "from "), ("", "sqlalchemy.orm "), ("k", "import "), ("", "DeclarativeBase, Mapped, Session, joinedload, mapped_column, relationship"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Alap"), ("", "(DeclarativeBase): ..."), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Ember"), ("", "(Alap):"), )), (4, (("", "    __tablename__ = "), ("s", "\"ember\""), )), (4, (("t", "    id"), ("", ": Mapped["), ("t", "int"), ("", "] = mapped_column(primary_key="), ("n", "True"), ("", ")"), )), (4, (("", "    nev: Mapped["), ("t", "str"), ("", "]"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Ugy"), ("", "(Alap):"), )), (4, (("", "    __tablename__ = "), ("s", "\"ugy\""), )), (4, (("t", "    id"), ("", ": Mapped["), ("t", "int"), ("", "] = mapped_column(primary_key="), ("n", "True"), ("", ")"), )), (4, (("", "    gazda_id: Mapped["), ("t", "int"), ("", "] = mapped_column(ForeignKey("), ("s", "\"ember.id\""), ("", "))"), )), (4, (("", "    gazda: Mapped[Ember] = relationship()"), )), (0, ()), (0, ()), (0, (("", "motor = create_engine("), ("s", "\"sqlite://\""), ("", ")"), )), (0, (("", "Alap.metadata.create_all(motor)"), )), (0, (("k", "with "), ("", "Session(motor) "), ("k", "as "), ("", "k:"), )), (4, (("", "    k.add_all([Ugy(gazda=Ember(nev="), ("s", "f\"{"), ("", "i"), ("s", "}. ember\""), ("", ")) "), ("k", "for "), ("", "i "), ("k", "in "), ("t", "range"), ("", "("), ("n", "20"), ("", ")])"), )), (4, (("", "    k.commit()"), )), (0, ()), (0, (("", "szamlalo = []"), )), (0, (("", "event.listen(motor, "), ("s", "\"before_cursor_execute\""), ("", ", "), ("k", "lambda "), ("", "*a: szamlalo.append(a["), ("n", "2"), ("", "]))"), )), (0, (("k", "for "), ("", "nev, kerdes "), ("k", "in "), ("", "(("), ("s", "\"soronként\""), ("", ", select(Ugy)), ("), ("s", "\"együtt\""), ("", ", select(Ugy).options(joinedload(Ugy.gazda)))):"), )), (4, (("", "    szamlalo.clear()"), )), (4, (("k", "    with "), ("", "Session(motor) "), ("k", "as "), ("", "k:"), )), (8, (("", "        [u.gazda.nev "), ("k", "for "), ("", "u "), ("k", "in "), ("", "k.scalars(kerdes)]"), )), (4, (("t", "    print"), ("", "("), ("s", "f\"{"), ("", "nev"), ("s", "}: {"), ("t", "len"), ("", "(szamlalo)"), ("s", "} lekérdezés\""), ("", ")"), )), (0, (("v", "▸ soronként: 21 lekérdezés"), )), (0, (("v", "▸ együtt: 1 lekérdezés"), )),), repl: true)

Aszinkron munkamenetben ez nem csendben lassú, hanem hangosan hibás. A később kért kapcsolat #kod("Missing", "Greenlet") kivételt dob, mert a mező olvasása rejtett várakozás volna. Bosszantó, de hasznos: rákényszerít, hogy előre megmondd, mi kell. Az Ügyelet #kod("selectinload") hívásai ezért vannak ott: az a megoldás két lekérdezésből hozza el ugyanazt, amit a #kod("joinedload") egyből.

#kep("/02_ILLUSZTRACIOK/nplusz.svg", 126.0mm, "34.1", [Huszonegy kis kérdés és egy nagy. Az idő java nem a kereséssel megy el, hanem az oda-vissza úttal.])

== Ketten egyszerre

Ákos és Emese ugyanabban a másodpercben nyomja meg az #emph[átveszem] gombot. A rossz megoldás kézenfekvő: megnézem, szabad-⁠e, és ha igen, beírom a nevem. A két lépés közé befér a másik.

#kodlap([Egyetlen utasítás.], [A feltétel és az írás együtt történik, az adatbázis nem enged közéjük senkit.], "ugyelet/ugyelet/adat/esetek.py", false, ((0, (("k", "async def "), ("f", "atvesz"), ("", "(szam: "), ("t", "int"), ("", ", ember_id: "), ("t", "int"), ("", ", nev: "), ("t", "str"), ("", ") -> "), ("t", "bool"), ("", ":"), )), (4, (("c", "    \"\"\"Igaz, ha sikerült. Ha ketten nyúlnak érte egyszerre, csak az egyik kap igazat.\"\"\""), )), (4, (("k", "    async with "), ("", "Kapcsolat() "), ("k", "as "), ("", "k:"), )), (8, (("", "        r = "), ("k", "await "), ("", "k.execute(update(Eset).where(Eset.id == szam, Eset.allapot == "), ("s", "\"uj\""), ("", ").values(allapot="), ("s", "\"folyamatban\""), ("", ", felelos_id=ember_id).returning(Eset.id))"), )), (8, (("k", "        if "), ("", "r.first() "), ("k", "is "), ("n", "None"), ("", ":"), )), (12, (("k", "            return "), ("n", "False"), )), (8, (("", "        k.add(Bejegyzes(eset_id=szam, ki=nev, szoveg="), ("s", "\"Átvettem.\""), ("", "))"), )), (8, (("k", "        await "), ("", "k.commit()"), )), (8, (("k", "        return "), ("n", "True"), )),), repl: true)

A #kod("returning") visszaadja a módosított sort. Ha van ilyen, tiéd az eset. Ha nincs, valaki megelőzött. Nem kell zárolni, nem kell újrapróbálni, és bármennyien nyomják egyszerre, pontosan egy nyer. A 43. fejezet próbája húsz egyidejű kísérlettel ellenőrzi.

#kep("/02_ILLUSZTRACIOK/verseny.svg", 126.0mm, "34.2", [Balra a kétlépéses út, ahol mindketten szabadnak látják. Jobbra az egylépéses, ahol a második már nem talál megfelelő sort.])

== Összesítések

#kodlap([A Számok oldal kérdései.], [Az adatbázis számol, a program csak a kész számokat kapja.], "ugyelet/ugyelet/adat/esetek.py", false, ((0, (("k", "async def "), ("f", "helyenkent"), ("", "() -> "), ("t", "list"), ("", "["), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str "), ("", "| "), ("t", "int"), ("", "]]:"), )), (4, (("c", "    \"\"\"Helyenként a nyitott és a kész esetek száma, a grafikonnak.\"\"\""), )), (4, (("", "    kesz = func.sum(func.iif(Eset.allapot == "), ("s", "\"kesz\""), ("", ", "), ("n", "1"), ("", ", "), ("n", "0"), ("", "))"), )), (4, (("k", "    async with "), ("", "Kapcsolat() "), ("k", "as "), ("", "k:"), )), (8, (("", "        r = "), ("k", "await "), ("", "k."), ("", ""), ("", "execute("), ("", ""), ("", "select("), ("", ""), ("", "Eset."), ("", ""), ("", "hely, func."), ("", ""), ("", "count("), ("", ""), ("", "Eset."), ("", ""), ("", "id), kesz)."), ("", ""), ("", "group_by("), ("", ""), ("", "Eset."), ("", ""), ("", "hely)."), ("", ""), ("", "order_by("), ("", ""), ("", "func."), ("", ""), ("", "count("), ("", ""), ("", "Eset."), ("", ""), ("", "id)."), ("", ""), ("", "desc("), ("", ""), ("", ")))"), )), (8, (("k", "        return "), ("", "[{"), ("s", "\"hely\""), ("", ": h, "), ("s", "\"nyitott\""), ("", ": o - z, "), ("s", "\"kesz\""), ("", ": z} "), ("k", "for "), ("", "h, o, z "), ("k", "in "), ("", "r.all()]"), )),), repl: true)

#place.flush()
#biz((("34.1", [A SQLAlchemy a kívülről jövő értékeket külön küldi, nem fűzi a lekérdezésbe.]), ("34.2", [A feltételes #kod("UPDATE") egyetlen lépés, ezért két kérés közül csak egy nyerhet.]), ("34.3", [Aszinkron munkamenetben a később betöltött kapcsolat kivételt dob.]),), (("34.4", [A lassú lap mögött gyakrabban áll sok kis kérdés, mint egy nagy.]),), (("34.5", [Hány sornál kell már index a keresett oszlopra? Az adatbázis #kod("EXPLAIN") parancsa megmondja.]),))

#place.flush()
#fejezet(35, "A séma változik", [Az élő táblát nem lehet kidobni és újracsinálni.], c: borostyan)
Az első héten elég a #kod("create_all"): létrehozza a hiányzó táblákat. A második héten új oszlop kell, és a #kod("create_all") nem tesz semmit, mert a tábla már megvan. A megoldás a #emph[vándorlás]: kis, sorba rakott programok, amelyek a sémát egyik állapotból a másikba viszik. A Reflex az Alembic nevű eszközt használja hozzá.~#hiv(2)

#tabla([Négy parancs], ([parancs], [mit tesz],), (([#kod("reflex db init")], [egyszer, az elején: létrehozza az #kod("alembic") mappát],), ([#kod("reflex db makemigrations --", "message \"surgos\"")], [összeveti a modelleket a táblákkal, és megírja a különbséget],), ([#kod("reflex db migrate")], [lefuttatja a hátralévő lépéseket],), ([#kod("reflex db status")], [hol tartunk],),), (55.99, 70.01,), egyben: true)

#kodlap([Az Ügyelettel két lépés jár: az első táblák, és a belépési kísérletek táblája, amely később jött.], none, "", true, ((0, (("k", "$ REFLEX_DB_URL=sqlite:///proba.db reflex db status"), )), (0, (("", "0001 -> 0002 (head), Belépési kísérletek"), )), (0, (("", "<base> -> 0001, Az első táblák"), )), (0, (("k", "$ REFLEX_DB_URL=sqlite:///proba.db reflex db migrate"), )), (0, (("k", "$ REFLEX_DB_URL=sqlite:///proba.db reflex db status"), )), (0, (("", "0001 -> 0002 (head) (current), Belépési kísérletek"), )), (0, (("", "<base> -> 0001, Az első táblák"), )),))

Ha a táblákat korábban a #kod("create_all") hozta létre, a #kod("migrate") azzal áll meg, hogy a tábla már létezik. Ilyenkor az #kod("alembic stamp head") parancs mondja meg neki, hol tartunk.

== Olvasd el, amit írt

A #kod("makemigrations") tippel. Azt látja, mi van és mi lesz, de nem tudja, #emph[mit akartál]. Ha átneveztél egy oszlopot, ő azt látja, hogy egy eltűnt, és egy másik született. A megírt lépés eldobja a régit, az adatokkal együtt.

#kodlap([A gép tippje és a helyes változat.], [Mindkettő ugyanazt a sémát adja, de az egyik üres oszlopot hagy.], "", false, ((0, (("k", "def "), ("f", "upgrade"), ("", "():"), )), (4, (("c", "    # ezt írta a makemigrations:"), )), (4, (("", "    op.add_column("), ("s", "\"eset\""), ("", ", sa.Column("), ("s", "\"helyszin\""), ("", ", sa.String()))"), )), (4, (("", "    op.drop_column("), ("s", "\"eset\""), ("", ", "), ("s", "\"hely\""), ("", ")"), )), (0, ()), (4, (("c", "    # ezt akartuk:"), )), (4, (("", "    op.alter_column("), ("s", "\"eset\""), ("", ", "), ("s", "\"hely\""), ("", ", new_column_name="), ("s", "\"helyszin\""), ("", ")"), )),), repl: true)

Ezért a vándorlás fájlja is kód: átolvasod, a többivel együtt tárolod, és nem írod át, miután mások is lefuttatták.

#doboz([A saját típusodat nem ismeri], [Az Ügyelet első vándorlása el sem indult: #emph[name ’ugyelet’ is not defined]. A gép beleírta a lépésbe a saját #kod("Ido") típusunkat, de az importját nem. Egyszer kell segíteni rajta: az #kod("alembic/", "script.", "py.", "mako") sablonba beírni, hogy #kod("import ugyelet.", "adat.", "modellek"). Azóta minden új lépésben benne van.])

== Kötelező oszlop élő táblában

Új oszlop, amely nem lehet üres. A meglévő ezer sorba mi kerüljön? Az adatbázis megkérdezi, méghozzá hibával. A tisztességes út három lépés: fölveszed üresen hagyhatóként, kitöltöd, aztán kötelezővé teszed.

#kep("/02_ILLUSZTRACIOK/vandorlas.svg", 126.0mm, "35.1", [A séma három változata és a köztük lévő két lépés. Az adat végig megmarad.])

== Élesítés közben

Van egy perc, amikor az új séma már kint van, de a régi program még fut, vagy fordítva. Ha a vándorlás eldobott egy oszlopot, a régi program ebben a percben hibázik. Biztonságos sorrend: előbb #emph[hozzáadni], aztán kitenni az új programot, és a következő héten #emph[elvenni], amire már nincs szükség.

#tabla([Melyik változás veszélyes?], ([változás], [kockázat],), (([új tábla], [nincs],), ([új, üresen hagyható oszlop], [nincs],), ([új index], [nagy táblán percekre zárolhat],), ([kötelező oszlop], [kitöltés kell előtte],), ([átnevezés], [két lépésben, vagy rövid leállással],), ([oszlop törlése], [csak ha már senki nem olvassa],),), (56.28, 69.72,), egyben: true)

És mindez előtt a legfontosabb: mentés. Olyan, amelyből már legalább egyszer sikerült visszaállítani.

#place.flush()
#biz((("35.1", [A #kod("makemigrations") az átnevezést törlésnek és létrehozásnak látja, az adat elvész vele.]), ("35.2", [A #kod("create_all") meglévő táblához nem nyúl.]),), (("35.3", [A megírt lépést mindig érdemes elolvasni és egy másolaton kipróbálni.]),), (("35.4", [Kell-⁠e visszafelé vezető lépés is? Éles rendszernél a mentés többnyire biztosabb.]),))

#place.flush()
#fejezet(36, "A böngésző fiókjai", [Három hely a látogató gépén, három különböző élettartam.], c: borostyan)
Van, amit a látogató gépén érdemes tartani. A belépőjegyet, a választott nyelvet, a félkész bejelentés szövegét. A böngésző három fiókot ad rá, a Reflex mindhármat állapotmezőként kezeli.

#kodlap([Három mező, három fiók.], [A kezelőben ugyanúgy írod őket, mint a többit.], "", false, ((0, (("k", "class "), ("t", "Fiokok"), ("", "(rx.State):"), )), (4, (("", "    jegy: "), ("t", "str "), ("", "= rx.Cookie("), ("s", "\"\""), ("", ", name="), ("s", "\"jegy\""), ("", ", max_age="), ("n", "1_209_600"), ("", ", same_site="), ("s", "\"lax\""), ("", ", secure="), ("n", "True"), ("", ")"), )), (4, (("", "    nyelv: "), ("t", "str "), ("", "= rx.LocalStorage("), ("s", "\"hu\""), ("", ", name="), ("s", "\"nyelv\""), ("", ", sync="), ("n", "True"), ("", ")"), )), (4, (("", "    piszkozat: "), ("t", "str "), ("", "= rx.SessionStorage("), ("s", "\"\""), ("", ", name="), ("s", "\"piszkozat\""), ("", ")"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "ment"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".piszkozat = mit"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Fiokok.ment("), ("s", "\"Csöpög a\""), ("", "))"), )), (0, (("v", "▸ delta: Fiokok {\"piszkozat\": \"Csöpög a\"}"), )),), repl: true)

#tabla([Melyik mire?], ([fiók], [meddig él], [ki olvassa],), (([süti (#kod("rx.Cookie"))], [amíg le nem jár], [a kiszolgáló is, minden kéréssel megkapja],), ([helyi tároló (#kod("rx.", "Local", "Storage"))], [amíg ki nem törlik], [csak a böngésző],), ([munkamenet-tároló (#kod("rx.", "Session", "Storage"))], [a fül bezárásáig], [csak a böngésző, csak az a fül],),), (48.28, 27.67, 50.05,), egyben: true)

A #kod("sync=True") a helyi tárolónál azt jelenti, hogy ha az egyik fülön nyelvet váltasz, a másikon is megváltozik.

== Hogyan jut el a kiszolgálóig?

A fiókok a látogató gépén vannak, a kezelőid a kiszolgálón. A lap megnyitásakor a Reflex kiolvassa őket, és az első üzenettel elküldi. Visszafelé pedig a delta viszi, és a böngésző beírja a fiókba.

#kep("/02_ILLUSZTRACIOK/fiokok.svg", 126.0mm, "36.1", [A lap megnyitásakor a fiókok tartalma fölmegy, változáskor lejön. A süti ezen kívül minden közönséges kéréssel is utazik.])

Ebből három dolog következik.

A fiók tartalma #emph[bemenet]. A látogató a böngészője beállításaiban átírhatja, ahogy a mezőkbe is azt ír, amit akar. Sose tárolj benne olyat, hogy #kod("szerep = ugyeletes").

A Reflex sütijeit a JavaScript írja, tehát a JavaScript olvasni is tudja. Aki idegen programot futtat a lapodon, a belépőjegyet is elviszi. A Reflex saját munkamenet-sütije ezért más úton jön létre, és #kod("HttpOnly"), a 41. fejezet szól róla.

Az egésznek négy kilobájt a határa a sütinél, nagyjából öt megabájt a tárolóknál. Képet ne tegyél bele.

== Az Ügyelet jegye

#kodlap([A jegy csak egy véletlen szöveg.], [Hogy kié, azt az adatbázis tudja, és minden védett lépés előtt újra megkérdezzük.], "ugyelet/ugyelet/allapot/belepes.py", false, ((0, (("k", "from "), ("", "typing "), ("k", "import "), ("", "TypedDict"), )), (0, ()), (0, (("k", "import "), ("", "reflex "), ("k", "as "), ("", "rx"), )), (0, ()), (0, (("k", "from "), ("", "..adat "), ("k", "import "), ("", "emberek"), )), (0, (("k", "from "), ("", "..adat.modellek "), ("k", "import "), ("", "Ember"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "BelepoLap"), ("", "(TypedDict):"), )), (4, (("", "    email: "), ("t", "str"), )), (4, (("", "    jelszo: "), ("t", "str"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Belepes"), ("", "(rx.State):"), )), (4, (("", "    jegy: "), ("t", "str "), ("", "= rx.LocalStorage("), ("s", "\"\""), ("", ", name="), ("s", "\"ugyelet_jegy\""), ("", ", sync="), ("n", "True"), ("", ")"), )), (4, (("", "    nev: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (4, (("", "    szerep: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (4, (("", "    hiba: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("k", "    async def "), ("f", "_ki"), ("", "("), ("t", "self"), ("", ") -> Ember | "), ("n", "None"), ("", ":"), )), (8, (("c", "        \"\"\"A jegy tulajdonosa. Minden védett esemény ezt kérdezi meg, nem a `szerep` mezőt.\"\"\""), )), (8, (("k", "        return await "), ("", "emberek.kie("), ("t", "self"), ("", ".jegy)"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "megnez"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("c", "        \"\"\"Minden lap betöltésekor: ki ez?\"\"\""), )), (8, (("", "        ember = "), ("k", "await "), ("t", "self"), ("", "._ki()"), )), (8, (("t", "        self"), ("", ".nev, "), ("t", "self"), ("", ".szerep = (ember.nev, ember.szerep) "), ("k", "if "), ("", "ember "), ("k", "else "), ("", "("), ("s", "\"\""), ("", ", "), ("s", "\"\""), ("", ")"), )),), repl: true)

Miért helyi tároló, és nem süti? Mert itt a kettő egyformán védett, a tároló viszont nem utazik minden képkéréssel. A #kod("sync=True") pedig megoldja a kilépést: ha az egyik fülön kilépsz, a másik is tudni fogja.

A lejáratot nem a böngészőre bízzuk. A jegy az adatbázisban jár le, két hét után, és onnan ki is húzható.

#doboz([Süti és hozzájárulás], [A működéshez nélkülözhetetlen süti az uniós szabályok szerint hozzájárulás nélkül is használható, a követésre szolgáló nem.~#hiv(4) A szabály a helyi tárolóra is áll. A belépőjegy az első fajta. Az adatkezelési tájékoztatóban ettől még szerepelnie kell.])

#place.flush()
#biz((("36.1", [A #kod("Cookie"), a #kod("LocalStorage") és a #kod("Session", "Storage") állapotmező, amelynek a tartalma a látogató gépén van.]), ("36.2", [Megnyitáskor érkezik meg, és a látogató átírhatja.]), ("36.3", [A Reflex-mezőként írt sütit a JavaScript is olvassa.]),), (("36.4", [Belépéshez bármelyik jó, ha csak véletlen azonosító van benne.]),), (("36.5", [Mennyi ideig éljen a belépőjegy? A két hét az Ügyelet választása, nem szabály.]),))

#place.flush()
#fejezet(37, "Fájlok föl és le", [Egy fotó a repedt csőről. A leggyakoribb kérés, és a legtöbb veszéllyel jár.], c: borostyan)
#kodlap([A feltöltő rész.], [Az #kod("rx.upload") egy bekeretezett hely, ahová húzni is lehet a fájlt.], "ugyelet/ugyelet/lapok/bejelentes.py", false, ((0, (("k", "def "), ("f", "fenykep"), ("", "() -> rx.Component:"), )), (4, (("k", "    return "), ("", "rx.flex("), )), (8, (("", "        rx.upload("), )), (12, (("", "            rx.text("), ("s", "\"Húzz ide egy fényképet, vagy kattints a választáshoz.\""), ("", ", size="), ("s", "\"2\""), ("", "),"), )), (12, (("t", "            id"), ("", "="), ("s", "\"fenykep\""), ("", ","), )), (12, (("", "            accept={"), ("s", "\"image/jpeg\""), ("", ": ["), ("s", "\".jpg\""), ("", ", "), ("s", "\".jpeg\""), ("", "], "), ("s", "\"image/png\""), ("", ": ["), ("s", "\".png\""), ("", "], "), ("s", "\"image/webp\""), ("", ": ["), ("s", "\".webp\""), ("", "]},"), )), (12, (("", "            max_files="), ("n", "1"), ("", ","), )), (12, (("", "            multiple="), ("n", "False"), ("", ","), )), (12, (("", "            on_drop=Bejelentes."), ("", ""), ("", "fenykep("), ("", ""), ("", "rx."), ("", ""), ("", "upload_files("), ("", ""), ("", "upload_id="), ("s", "\"fenykep\""), ("", ")),"), )), (12, (("", "            border="), ("s", "\"1px dashed var(--gray-8)\""), ("", ","), )), (12, (("", "            border_radius="), ("s", "\"var(--radius-3)\""), ("", ","), )), (12, (("", "            padding="), ("s", "\"1.5em\""), ("", ","), )), (12, (("", "            width="), ("s", "\"100%\""), ("", ","), )), (8, (("", "        ),"), )), (8, (("", "        rx.cond(Bejelentes.kep, rx.image(src="), ("s", "\"/kep/\" "), ("", "+ Bejelentes.kep, alt="), ("s", "\"A feltöltött kép\""), ("", ", height="), ("s", "\"96px\""), ("", ", border_radius="), ("s", "\"var(--radius-3)\""), ("", ")),"), )), (8, (("", "        rx.cond(Bejelentes.hibak.contains("), ("s", "\"kep\""), ("", "), rx.text(Bejelentes.hibak["), ("s", "\"kep\""), ("", "], color_scheme="), ("s", "\"red\""), ("", ", size="), ("s", "\"2\""), ("", ", role="), ("s", "\"alert\""), ("", ")),"), )), (8, (("", "        spacing="), ("s", "\"3\""), ("", ","), )), (8, (("", "        direction="), ("s", "\"column\""), ("", ","), )), (4, (("", "    )"), )),), repl: true)

A fájl nem a WebSocketen jön. A böngésző külön kérésben küldi, a Reflex átveszi, és meghívja a kezelőt a fájlok listájával.

#kodlap([A fogadás.], [Az első dolga a méretet megnézni, a második átadni a képet egy külön szálnak.], "ugyelet/ugyelet/allapot/bejelentes.py", false, ((0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "async def "), ("f", "fenykep"), ("", "("), ("t", "self"), ("", ", files: "), ("t", "list"), ("", "[rx.UploadFile]):"), )), (4, (("k", "    for "), ("", "f "), ("k", "in "), ("", "files[:"), ("n", "1"), ("", "]:"), )), (8, (("k", "        try"), ("", ":"), )), (12, (("", "            adat = "), ("k", "await "), ("", "f.read(kepek.MAXBAJT + "), ("n", "1"), ("", ")"), )), (12, (("t", "            self"), ("", ".kep = "), ("k", "await "), ("", "asyncio.to_thread(kepek.eltesz, adat)"), )), (12, (("t", "            self"), ("", ".hibak.pop("), ("s", "\"kep\""), ("", ", "), ("n", "None"), ("", ")"), )), (8, (("k", "        except "), ("", "kepek.RosszKep "), ("k", "as "), ("", "h:"), )), (12, (("t", "            self"), ("", ".hibak["), ("s", "\"kep\""), ("", "] = "), ("t", "str"), ("", "(h)"), )), (4, (("k", "    return "), ("", "rx.clear_selected_files("), ("s", "\"fenykep\""), ("", ")"), )),), repl: true)

Az #kod("rx.", "upload_", "files") hívás #kod("upload_id") paramétere köti össze a kettőt: így tudja a Reflex, melyik mező fájljait küldje.

== Ne higgy a fájlnak

Amit a látogató küld, annak a neve, a kiterjesztése és a bejelentett típusa is csak állítás. Egy #kod("foto.png") lehet weblap, benne programmal. Ha visszaadod a saját címedről, a program a te lapod jogaival fut.

#kodlap([A kép megnyitása és újrarajzolása.], [Ami ebből kijön, az biztosan kép, és nincs benne se rejtett program, se helyadat.], "ugyelet/ugyelet/adat/kepek.py", false, ((0, (("k", "import "), ("", "io"), )), (0, (("k", "import "), ("", "secrets"), )), (0, (("k", "from "), ("", "pathlib "), ("k", "import "), ("", "Path"), )), (0, ()), (0, (("k", "from "), ("", "PIL "), ("k", "import "), ("", "Image, ImageOps, UnidentifiedImageError"), )), (0, ()), (0, (("", "MAPPA = Path("), ("s", "\"kepek\""), ("", ")"), )), (0, (("", "MAXBAJT = "), ("n", "8 "), ("", "* "), ("n", "2"), ("", "**"), ("n", "20"), )), (0, (("", "MAXKEPPONT = "), ("n", "40_000_000"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "RosszKep"), ("", "(ValueError):"), )), (4, (("c", "    \"\"\"A látogatónak is megmutatható hiba.\"\"\""), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "eltesz"), ("", "(adat: "), ("t", "bytes"), ("", ") -> "), ("t", "str"), ("", ":"), )), (4, (("c", "    \"\"\"Megnyitja, újrarajzolja és véletlen néven teszi el. A név a visszatérési érték.\"\"\""), )), (4, (("k", "    if "), ("t", "len"), ("", "(adat) > MAXBAJT:"), )), (8, (("k", "        raise "), ("", "RosszKep("), ("s", "\"A kép nagyobb 8 megabájtnál.\""), ("", ")"), )), (4, (("k", "    try"), ("", ":"), )), (8, (("k", "        with "), ("", "Image.open(io.BytesIO(adat), formats=["), ("s", "\"JPEG\""), ("", ", "), ("s", "\"PNG\""), ("", ", "), ("s", "\"WEBP\""), ("", "]) "), ("k", "as "), ("", "nyers:"), )), (12, (("k", "            if "), ("", "nyers.width * nyers.height > MAXKEPPONT:"), )), (16, (("k", "                raise "), ("", "RosszKep("), ("s", "\"Túl sok képpont.\""), ("", ")"), )), (12, (("", "            kep = ImageOps.exif_transpose(nyers).convert("), ("s", "\"RGB\""), ("", ")"), )), (4, (("k", "    except "), ("", "(UnidentifiedImageError, OSError) "), ("k", "as "), ("", "h:"), )), (8, (("k", "        raise "), ("", "RosszKep("), ("s", "\"Ez nem JPEG, PNG vagy WebP kép.\""), ("", ") "), ("k", "from "), ("", "h"), )), (4, (("", "    kep.thumbnail(("), ("n", "1600"), ("", ", "), ("n", "1600"), ("", "))"), )), (4, (("", "    MAPPA.mkdir(exist_ok="), ("n", "True"), ("", ")"), )), (4, (("", "    nev = secrets.token_hex("), ("n", "12"), ("", ") + "), ("s", "\".jpg\""), )), (4, (("", "    kep.save(MAPPA / nev, "), ("s", "\"JPEG\""), ("", ", quality="), ("n", "82"), ("", ")"), )), (4, (("k", "    return "), ("", "nev"), )),), repl: true)

Öt védelem van benne, sorban.

A #strong[méret]: a túl nagy fájlt el sem kezdjük olvasni.

A #strong[képpontszám]: egy apró fájl kicsomagolva gigabájtos képpé duzzadhat.

Az #strong[újrakódolás]: nem a kapott fájlt tesszük el, hanem a belőle kiolvasott képpontokat. A telefon által beírt GPS-koordináta is elvész, ami itt jó.

A #strong[név]: mi adjuk, véletlenül. A #kod("../../") kezdetű nevek így szóba se kerülnek.

A #strong[kiszolgálás]: rögzített típussal, #kod("nosniff") fejléccel, hogy a böngésző ne találgasson.

#kep("/02_ILLUSZTRACIOK/feltoltes.svg", 126.0mm, "37.1", [A fájl útja a látogató gépéről a mappáig. Minden kapunál megáll, ami nem illik.])

== A közös mappa

A Reflexnek van kész megoldása is: a feltöltési mappa, #kod("rx.", "get_", "upload_", "dir()"), és a cím hozzá, #kod("rx.", "get_", "upload_", "url(nev)"). Amit oda teszel, azt #emph[bárki] letöltheti, aki tudja a nevét. Nyilvános képekhez jó. Számlához, orvosi lelethez nem.

#doboz([Volt itt is lyuk], [A 0.9.0 előtt a feltöltött HTML-fájlt a kiszolgáló weblapként adta vissza a saját címéről.~#hiv(39) Aki feltölthetett, az a többi látogató böngészőjében programot futtathatott. Azóta a Reflex letöltésként adja. Az újrakódolás ettől függetlenül kell: a védelem több rétegben él.])

== Letöltés

#kodlap([Készítsd el a tartalmat a kezelőben, és add vissza.], [A böngésző fájlként menti.], "", false, ((0, (("k", "class "), ("t", "Ki"), ("", "(rx.State):"), )), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "lista"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("k", "        return "), ("", "rx.download(data="), ("s", "\"szám;cím"), ("n", "\\n"), ("s", "7;Megállt a lift"), ("n", "\\n"), ("s", "\""), ("", ", filename="), ("s", "\"esetek.csv\""), ("", ")"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Ki.lista)"), )), (0, (("v", "▸ böngészőnek: _download {\"url\": \"data:text/plain;base64,c3rDoW07Y8OtbQo3O01lZ8OhbGx0IGEgbGlmdAo=\", \"filename\": \"esetek.csv\"}"), )),), repl: true)

A tartalom a kapcsolaton utazik, base64 kódolással, harmadával hosszabban. Néhány megabájtig rendben van. Efölött készítsd el fájlként, és adj rá linket.

#place.flush()
#biz((("37.1", [A feltöltött fájl neve, típusa és kiterjesztése a látogató állítása.]), ("37.2", [A feltöltési mappa tartalma nyilvános.]), ("37.3", [Az #kod("rx.download") tartalma a kapcsolaton utazik.]),), (("37.4", [Képnél az újrakódolás a legerősebb egyszerű védelem.]),), (("37.5", [Kell-⁠e vírusellenőrzés? Ha a fájlt mások megnyitják a gépükön, igen.]),))

#place.flush()
#fejezet(38, "API a gépeknek", [A falra szerelt kijelző nem kattint. Csak kérdez.], c: borostyan)
Nem minden látogató ember. A lépcsőházi kijelző percenként lekéri, hány nyitott eset van. A felügyelőprogram megnézi, él-⁠e a rendszer. Nekik nem felület kell, hanem adat.

A Reflex kiszolgálója egy Starlette alkalmazás.~#hiv(38) Adhatsz mellé sajátot, és a kettő ugyanazon a kapun szolgál ki.

#kodlap([Két útvonal.], [Az egyik a feltöltött képeket adja, a másik a kijelzőnek számol.], "ugyelet/ugyelet/felulet.py", false, ((0, (("k", "import "), ("", "re"), )), (0, ()), (0, (("k", "from "), ("", "starlette.applications "), ("k", "import "), ("", "Starlette"), )), (0, (("k", "from "), ("", "starlette.requests "), ("k", "import "), ("", "Request"), )), (0, (("k", "from "), ("", "starlette.responses "), ("k", "import "), ("", "FileResponse, JSONResponse, Response"), )), (0, (("k", "from "), ("", "starlette.routing "), ("k", "import "), ("", "Route"), )), (0, ()), (0, (("k", "from "), ("", ".adat "), ("k", "import "), ("", "esetek, kepek"), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "kep"), ("", "(keres: Request) -> Response:"), )), (4, (("", "    nev = keres.path_params["), ("s", "\"nev\""), ("", "]"), )), (4, (("", "    ut = kepek.MAPPA / nev"), )), (4, (("k", "    if not "), ("", "re.fullmatch("), ("s", "r\"[0-9a-f]{24}\\.jpg\""), ("", ", nev) "), ("k", "or not "), ("", "ut.is_file():"), )), (8, (("k", "        return "), ("", "Response(status_code="), ("n", "404"), ("", ")"), )), (4, (("k", "    return "), ("", "FileResponse(ut, media_type="), ("s", "\"image/jpeg\""), ("", ", headers={"), ("s", "\"X-Content-Type-Options\""), ("", ": "), ("s", "\"nosniff\""), ("", ", "), ("s", "\"Cache-Control\""), ("", ": "), ("s", "\"public, max-age=31536000, immutable\""), ("", "})"), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "helyzet"), ("", "(_: Request) -> JSONResponse:"), )), (4, (("", "    nyitott = "), ("k", "await "), ("", "esetek.lista("), ("s", "\"nyitott\""), ("", ")"), )), (4, (("k", "    return "), ("", "JSONResponse({"), ("s", "\"nyitott\""), ("", ": nyitott.ossz, "), ("s", "\"varo_surgos\""), ("", ": "), ("k", "await "), ("", "esetek.regota_var("), ("n", "15"), ("", ")})"), )), (0, ()), (0, ()), (0, (("", "nyilvanos = Starlette(routes=[Route("), ("s", "\"/kep/{nev}\""), ("", ", kep), Route("), ("s", "\"/helyzet\""), ("", ", helyzet)])"), )),), repl: true)

Az #kod("rx.", "App(api_", "transformer=…)") veszi át. Amire a tiéd illik, azt a tiéd kapja, a többit a Reflex. FastAPI-t is adhatsz neki, ha a leírást és az ellenőrzést is készen akarod.

#kodlap([Kérés a futó Ügyelethez.], [A válasz JSON, a kijelzőnek ennyi elég.], "", true, ((0, (("k", "$ curl -s localhost:8000/helyzet"), )), (0, (("", "{\"nyitott\":28,\"varo_surgos\":6}"), )), (0, (("k", "$ curl -s -o /dev/null -w \"%{http_code}\\n\" localhost:8000/kep/..%2f..%2fugyelet.db"), )), (0, (("", "404"), )), (0, (("k", "$ curl -s localhost:8000/ping"), )), (0, (("", "\"pong\""), )),))

A második sor egy kíváncsi látogató. Az adatbázist szeretné képként letölteni. A kód csak betűkből, számokból és egy végződésből álló nevet fogad el, így nem jut a mappán kívülre.

#kep("/02_ILLUSZTRACIOK/api.svg", 126.0mm, "38.1", [Egy kapu, kétféle beszéd. A WebSocketen az emberek felülete él, mellette a sima kérések.])

== Más szabályok érvényesek

Ezeken az útvonalakon nincs fül, nincs állapot, nincs #kod("Belepes"). Aki ide ír, annak minden kérésben magának kell igazolnia, ki ő. A Reflex egyik védelme sem ér idáig.

#tabla([Melyik út mire való?], ([feladat], [út],), (([a lap egy gombja], [esemény],), ([másik program kérdez], [saját útvonal],), ([fájl, kép, export], [saját útvonal],), ([külső rendszer jelez (webhook)], [saját útvonal, aláírás-ellenőrzéssel],), ([két Reflex-lap egymásnak], [#kod("SharedState"), nem API],),), (58.87, 67.13,), egyben: true)

Ha a külső jelzés után a nyitott lapoknak is frissülniük kell, az útvonal kezelője az #kod("app.", "modify_", "state") segítségével írhat egy közös állapotba, és az értesíti a füleket.

== Hívni másokat

Kifelé a szokásos Python-könyvtárakat használod. A Reflexszel érkező #kod("httpx2") is megfelel. Két szabály elég: legyen határideje, és ne a lap várjon rá, hanem egy háttérkezelő.

#kodlap([Kérés kifelé, tíz másodperces türelemmel, háttérben.], none, "", false, ((0, (("a", "@rx"), ("", ".event(background="), ("n", "True"), ("", ")"), )), (0, (("k", "async def "), ("f", "idojaras"), ("", "("), ("t", "self"), ("", "):"), )), (4, (("k", "    async with "), ("", "httpx2.AsyncClient(timeout="), ("n", "10"), ("", ") "), ("k", "as "), ("", "h:"), )), (8, (("", "        valasz = "), ("k", "await "), ("", "h.get("), ("s", "\"https://api.example.org/most\""), ("", ")"), )), (4, (("k", "    async with "), ("t", "self"), ("", ":"), )), (8, (("t", "        self"), ("", ".fok = valasz.json()["), ("s", "\"fok\""), ("", "] "), ("k", "if "), ("", "valasz.is_success "), ("k", "else "), ("n", "None"), )),), repl: true)

#place.flush()
#biz((("38.1", [A saját Starlette vagy FastAPI alkalmazás az #kod("api_", "transformer") paraméterrel kerül a Reflex mellé.]), ("38.2", [Ezeken az útvonalakon nincs állapot, és a Reflex jogosultsági védelmei sem érvényesek.]),), (("38.3", [Kevés adathoz elég a Starlette, sok végponthoz a FastAPI kényelmesebb.]),), (("38.4", [Érdemes-⁠e a programod felületét és az API-ját ugyanabban a folyamatban tartani? Kis terhelésnél igen.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Hatodik rész], [A védekező reflex], 6, szilva, ((39, [Mit hívhat meg a böngésző?]), (40, [Belépés]), (41, [Munkamenet és titkos kulcs]), (42, [Hat biztonsági közlemény]),))

#fejezet(39, "Mit hívhat meg a böngésző?", [Minden eseménykezelő nyitott ajtó. A gomb csak az egyik, aki kopog rajta.], c: szilva)
A térdreflexnél az orvos kalapácsa ugyanazt az ideget éri el, amelyet a futás. A láb nem tudja, ki ütötte meg. Az eseménykezelő sem.

A 6. fejezetben láttad a dróton az üzenetet: egy név és néhány érték. Ezt nem csak a gombod tudja előállítani. Aki megnyitja a böngésző fejlesztői eszközét, bármelyik eseményt elküldheti, bármilyen értékkel, akkor is, ha a lapon ott sincs a gomb.

#kep("/03_KEPEK_RENDEREK/kesz/kozelkep.jpg", 112mm, "39.1", [A kalapács alatt minden billentyű egyforma. A láb nem tudja, ki ütötte meg, és a kezelő sem tudja, gomb hívta-⁠e vagy egy kézzel írt üzenet. Számítógépes jelenet.])

== A névsor

Azt, hogy mi hívható, bármikor megkérdezheted.

#kodlap([Két osztály ugyanazzal a kóddal.], [A dekorátor nélküli metódus az elsőben esemény, a másodikban nem.], "", false, ((0, (("k", "class "), ("t", "Laza"), ("", "(rx.State):"), )), (4, (("k", "    def "), ("f", "torol_mindent"), ("", "("), ("t", "self"), ("", "): ..."), )), (0, ()), (0, ()), (0, (("t", "print"), ("", "("), ("t", "sorted"), ("", "(Laza.event_handlers))"), )), (0, (("v", "▸ ['setvar', 'torol_mindent']"), )), (0, ()), (0, (("", "rx.config.get_config().state_explicit_event_handlers = "), ("n", "True"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Szigoru"), ("", "(rx.State):"), )), (4, (("k", "    def "), ("f", "torol_mindent"), ("", "("), ("t", "self"), ("", "): ..."), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "nyit"), ("", "("), ("t", "self"), ("", "): ..."), )), (0, ()), (0, ()), (0, (("t", "print"), ("", "("), ("t", "sorted"), ("", "(Szigoru.event_handlers))"), )), (0, (("", "rx.config.get_config().state_explicit_event_handlers = "), ("n", "False"), )), (0, (("v", "▸ ['nyit', 'setvar']"), )),), repl: true)

A #kod("setvar") mindkettőben ott van. Ez a Reflex beépített beállítója: a #kod("set_") kezdetű beállítókat hívja név szerint. Ha nincsenek ilyenek, nincs mit hívnia. Ezért ne adj segédmetódusnak #kod("set_") kezdetű nevet.

#doboz([A szabály], [Úgy írj minden kezelőt, mintha nyilvános internetcím volna. Mert az.])

== Három kérdés minden kezelőben

#strong[Ki kéri?] Nem a #kod("szerep") mezőt nézzük, hanem az adatbázist. Hogy miért, arról mindjárt.

#strong[Szabad-⁠e neki, ezzel?] Nem elég, hogy ügyeletes. Az ő eseteihez tartozik ez a szám? Ami címben vagy paraméterben jön, azt a látogató írta.

#strong[Értelmes-⁠e?] Lapszám, amely negatív. Szöveg, amely tíz megabájt. Állapot, amely nem létezik.

#kodlap([Három kezelő.], [Mindegyik megvágja, ami kívülről jön, mielőtt használná.], "ugyelet/ugyelet/allapot/tabla.py", false, ((0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "def "), ("f", "szur"), ("", "("), ("t", "self"), ("", ", mire: "), ("t", "str "), ("", "| "), ("t", "list"), ("", "["), ("t", "str"), ("", "]):"), )), (4, (("t", "    self"), ("", ".szuro, "), ("t", "self"), ("", ".lap = "), ("t", "str"), ("", "(mire), "), ("n", "1"), )), (4, (("k", "    return "), ("", "Tabla.frissit"), )), (0, ()), (0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "def "), ("f", "keress"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (4, (("t", "    self"), ("", ".keres, "), ("t", "self"), ("", ".lap = mit[:"), ("n", "60"), ("", "], "), ("n", "1"), )), (4, (("k", "    return "), ("", "Tabla.frissit"), )), (0, ()), (0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "def "), ("f", "lapoz"), ("", "("), ("t", "self"), ("", ", merre: "), ("t", "int"), ("", "):"), )), (4, (("t", "    self"), ("", ".lap = "), ("t", "min"), ("", "("), ("t", "max"), ("", "("), ("n", "1"), ("", ", "), ("t", "self"), ("", ".lap + ("), ("n", "1 "), ("k", "if "), ("", "merre > "), ("n", "0 "), ("k", "else "), ("", "-"), ("n", "1"), ("", ")), "), ("t", "self"), ("", ".oldal.lapok)"), )), (4, (("k", "    return "), ("", "Tabla.frissit"), )),), repl: true)

== Mit írhat át a látogató?

Az állapot a kiszolgálón van, ezért a legtöbb mezőt nem tudja közvetlenül átírni. Három dolgot viszont igen: a böngésző fiókjaiból érkező mezőket, a kezelők paramétereit, és mindent, amit egy kezelő ellenőrzés nélkül a paraméteréből ír.

#kodlap([A második osztály kezelője bármelyik mezőt átengedi.], [Ez egyetlen sorban teljes hozzáférés.], "", false, ((0, (("k", "class "), ("t", "Rossz"), ("", "(rx.State):"), )), (4, (("", "    szerep: "), ("t", "str "), ("", "= "), ("s", "\"lako\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "allit"), ("", "("), ("t", "self"), ("", ", mezo: "), ("t", "str"), ("", ", ertek: "), ("t", "str"), ("", "):"), )), (8, (("t", "        setattr"), ("", "("), ("t", "self"), ("", ", mezo, ertek)"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Rossz.allit("), ("s", "\"szerep\""), ("", ", "), ("s", "\"ugyeletes\""), ("", "))"), )), (0, (("v", "▸ delta: Rossz {\"szerep\": \"ugyeletes\"}"), )),), repl: true)

Régi leírásokban sok #kod("set_mezo") nevű eseményt látsz. Azokat a Reflex magától gyártotta minden mezőhöz. A mai kiadásokban ez ki van kapcsolva, és az 1.0-⁠ban a lehetőség is megszűnik. Jobb is így: egy ilyen beállító a #kod("szerep") mezőhöz ugyanezt tenné.

#kep("/02_ILLUSZTRACIOK/ajtok.svg", 126.0mm, "39.2", [Balra, amit a tervező lát: gombok. Jobbra, amit a kiszolgáló: egy névsor, amelyből bárki választhat.])

== Próbáld meg feltörni

A jogosultságot nem elég megírni. Minden védett kezelőhöz kell egy próba, amely jogosulatlanul hívja, és azt várja, hogy ne történjen semmi.

#kodlap([Janka lakó.], [A gombot nem látja, de az eseményt elküldi. Az eset marad, ahogy volt.], "ugyelet/proba/test_tabla.py", false, ((0, (("k", "def "), ("f", "test_lako_nem_vehet_at_esetet"), ("", "(ful):"), )), (4, (("k", "    from "), ("", "ugyelet.adat "), ("k", "import "), ("", "esetek"), )), (4, (("k", "    from "), ("", "ugyelet.allapot.tabla "), ("k", "import "), ("", "Tabla"), )), (0, ()), (4, (("", "    janka = ful("), ("s", "\"janka\""), ("", ")"), )), (4, (("", "    szam = asyncio.run(esetek.uj("), ("s", "\"Próba\""), ("", ", "), ("s", "\"Udvar\""), ("", ", "), ("s", "\"\""), ("", "))"), )), (4, (("", "    janka(Tabla.atvesz(szam))"), )), (4, (("k", "    assert "), ("", "asyncio.run(esetek.egy(szam)).allapot == "), ("s", "\"uj\""), )), (4, (("k", "    assert "), ("s", "\"error\" "), ("k", "in "), ("", "janka.parancsok[-"), ("n", "1"), ("", "].payload["), ("s", "\"function\""), ("", "]"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "test_a_hirdeto_nem_kurtolheto_a_bongeszobol"), ("", "():"), )), (4, (("k", "    from "), ("", "ugyelet.allapot.hirdeto "), ("k", "import "), ("", "Hirdeto"), )), (0, ()), (4, (("k", "    assert "), ("t", "set"), ("", "(Hirdeto.event_handlers) == {"), ("s", "\"csatlakozik\""), ("", ", "), ("s", "\"figyel\""), ("", ", "), ("s", "\"setvar\""), ("", "}"), )),), repl: true)

#tevhit(1, [„A gomb el van rejtve, tehát nem lehet megnyomni.”], [A gomb egy kép. Az esemény a névsorban van, és onnan bárki elküldheti.])

#place.flush()
#biz((("39.1", [Bármelyik bejegyzett eseménykezelő elküldhető a lapon lévő gombtól függetlenül, tetszőleges paraméterrel.]), ("39.2", [A #kod("state_", "explicit_", "event_", "handlers") csak a megjelölt metódusokat jegyzi be.]),), (("39.3", [A jogosultságot minden kezelő elején, egyforma mintával a legkönnyebb betartani.]),), (("39.4", [Érdemes-⁠e dekorátort írni rá? Tíz védett kezelő fölött igen.]),))

#place.flush()
#fejezet(40, "Belépés", [Ki vagy? És honnan tudjam holnap is?], c: szilva)
A Reflexben nincs beépített belépés. Van hozzá közösségi csomag, vannak külső szolgáltatók, és meg is lehet írni. Ez a fejezet az utóbbit mutatja, mert így látszik, mire kell figyelni akkor is, ha készet használsz.

== A jelszó

Jelszót soha nem tárolunk. A lenyomatát igen, és nem akármilyet. A gyors lenyomat, például az SHA-256, jelszóhoz #emph[rossz]: aki ellopja a táblát, másodpercenként milliárdnyit próbálhat végig. Szándékosan lassú és memóriaigényes kell.

#kodlap([A #kod("scrypt") a Python beépített könyvtárában van.], [A só miatt két egyforma jelszó lenyomata is különbözik.], "ugyelet/ugyelet/adat/emberek.py", false, ((0, (("k", "import "), ("", "asyncio"), )), (0, (("k", "import "), ("", "base64"), )), (0, (("k", "import "), ("", "hashlib"), )), (0, (("k", "import "), ("", "hmac"), )), (0, (("k", "import "), ("", "os"), )), (0, (("k", "import "), ("", "secrets"), )), (0, (("k", "from "), ("", "datetime "), ("k", "import "), ("", "timedelta"), )), (0, ()), (0, (("k", "from "), ("", "sqlalchemy "), ("k", "import "), ("", "delete, func, select"), )), (0, ()), (0, (("k", "from "), ("", ".kapcsolat "), ("k", "import "), ("", "Kapcsolat"), )), (0, (("k", "from "), ("", ".modellek "), ("k", "import "), ("", "Ember, Jegy, Kudarc, most"), )), (0, ()), (0, (("", "NAPOK = "), ("n", "14"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "zar"), ("", "(jelszo: "), ("t", "str"), ("", ") -> "), ("t", "str"), ("", ":"), )), (4, (("c", "    \"\"\"Sózott scrypt-lenyomat. Ugyanaz a jelszó kétszer kétféle szöveget ad.\"\"\""), )), (4, (("", "    so = os.urandom("), ("n", "16"), ("", ")"), )), (4, (("", "    k = hashlib.scrypt(jelszo.encode(), salt=so, n="), ("n", "2"), ("", "**"), ("n", "14"), ("", ", r="), ("n", "8"), ("", ", p="), ("n", "5"), ("", ", maxmem="), ("n", "64 "), ("", "* "), ("n", "2"), ("", "**"), ("n", "20"), ("", ")"), )), (4, (("k", "    return "), ("", "base64.b64encode(so + k).decode()"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "nyit"), ("", "(jelszo: "), ("t", "str"), ("", ", zart: "), ("t", "str"), ("", ") -> "), ("t", "bool"), ("", ":"), )), (4, (("", "    b = base64.b64decode(zart)"), )), (4, (("", "    k = hashlib.scrypt(jelszo.encode(), salt=b[:"), ("n", "16"), ("", "], n="), ("n", "2"), ("", "**"), ("n", "14"), ("", ", r="), ("n", "8"), ("", ", p="), ("n", "5"), ("", ", maxmem="), ("n", "64 "), ("", "* "), ("n", "2"), ("", "**"), ("n", "20"), ("", ")"), )), (4, (("k", "    return "), ("", "hmac.compare_digest(k, b["), ("n", "16"), ("", ":])"), )),), repl: true)

A #kod("compare_", "digest") nem áll meg az első eltérő betűnél, ezért az időből nem lehet kitalálni, meddig volt jó. A paraméterek az OWASP ajánlását követik.~#hiv(18) Ezen a gépen egy ellenőrzés nagyjából százötven ezredmásodperc.

== A jegy

Sikeres belépéskor a látogató véletlen szöveget kap, a tábla ennek a #emph[lenyomatát]. Aki az adatbázist ellopja, a lenyomattal nem tud belépni. Itt elég a gyors SHA-256, mert egy harminckét bájtos véletlent úgysem lehet végigpróbálni.

#kodlap([Belépés és azonosítás.], [A nem létező címnél is ugyanannyi munkát végez.], "ugyelet/ugyelet/adat/emberek.py", false, ((0, (("k", "async def "), ("f", "belep"), ("", "(email: "), ("t", "str"), ("", ", jelszo: "), ("t", "str"), ("", ", ip: "), ("t", "str "), ("", "= "), ("s", "\"\""), ("", ") -> "), ("t", "str "), ("", "| "), ("n", "None"), ("", ":"), )), (4, (("c", "    \"\"\"Új belépőjegy titka, vagy semmi, ha nem stimmel.\"\"\""), )), (4, (("", "    kulcs = lenyomat("), ("s", "f\"{"), ("", "email.strip().lower()"), ("s", "}|{"), ("", "ip"), ("s", "}\""), ("", ")"), )), (4, (("k", "    await "), ("", "_szamol(kulcs)"), )), (4, (("k", "    async with "), ("", "Kapcsolat() "), ("k", "as "), ("", "k:"), )), (8, (("", "        e = "), ("k", "await "), ("", "k.scalar(select(Ember).where(Ember.email == email.strip().lower()))"), )), (8, (("", "        jo = "), ("k", "await "), ("", "asyncio.to_thread(nyit, jelszo, e.jelszo "), ("k", "if "), ("", "e "), ("k", "else "), ("", "_SENKI)"), )), (8, (("k", "        if "), ("", "e "), ("k", "is "), ("n", "None "), ("k", "or not "), ("", "jo:"), )), (12, (("k", "            return "), ("n", "None"), )), (8, (("", "        titok = secrets.token_urlsafe("), ("n", "32"), ("", ")"), )), (8, (("k", "        await "), ("", "k.execute(delete(Jegy).where(Jegy.lejar < most()))"), )), (8, (("k", "        await "), ("", "k.execute(delete(Kudarc).where(Kudarc.kulcs == kulcs))"), )), (8, (("", "        k.add(Jegy(lenyomat=lenyomat(titok), ember_id=e.id, lejar=most() + timedelta(days=NAPOK)))"), )), (8, (("k", "        await "), ("", "k.commit()"), )), (8, (("k", "        return "), ("", "titok"), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "kie"), ("", "(titok: "), ("t", "str"), ("", ") -> Ember | "), ("n", "None"), ("", ":"), )), (4, (("c", "    \"\"\"Kié ez a jegy? A lejárt és az ismeretlen egyformán senkié.\"\"\""), )), (4, (("k", "    if not "), ("", "titok:"), )), (8, (("k", "        return "), ("n", "None"), )), (4, (("k", "    async with "), ("", "Kapcsolat() "), ("k", "as "), ("", "k:"), )), (8, (("k", "        return await "), ("", "k.scalar(select(Ember).join(Jegy, Jegy.ember_id == Ember.id).where(Jegy.lenyomat == lenyomat(titok), Jegy.lejar > most()))"), )),), repl: true)

Figyeld meg az #kod("else _SENKI") ágat. Ha a cím nem létezik, akkor is számolunk egyet, egy senkihez sem tartozó lenyomattal. Enélkül a gyors válasz elárulná, hogy nincs ilyen felhasználó. A hibaüzenet is ugyanaz mindkét esetben.

#kep("/02_ILLUSZTRACIOK/belepes.svg", 126.0mm, "40.1", [A belépés útja. A jelszó egyszer megy át, és nem marad meg sehol. Utána a jegy jár, amelynek a tábla csak a lenyomatát ismeri.])

== A próbálkozó

A jelszavak listája olcsó, a próbálkozás automatikus. Ezért számolunk.

#kodlap([A kísérlet előbb bekerül a táblába, csak aztán nézzük, mennyi van.], [Ha száz érkezik egyszerre, akkor is az ötödiknél áll meg.], "ugyelet/ugyelet/adat/emberek.py", false, ((0, (("k", "class "), ("t", "TulSok"), ("", "(Exception):"), )), (4, (("c", "    \"\"\"Ugyanarról a gépről, ugyanazzal a címmel túl sokszor.\"\"\""), )), (0, ()), (0, ()), (0, (("k", "async def "), ("f", "_szamol"), ("", "(kulcs: "), ("t", "str"), ("", ", hatar: "), ("t", "int "), ("", "= "), ("n", "5"), ("", ") -> "), ("n", "None"), ("", ":"), )), (4, (("c", "    \"\"\"Előbb fölírja a kísérletet, aztán számol. Így egyszerre érkezők sem csúsznak át.\"\"\""), )), (4, (("k", "    async with "), ("", "Kapcsolat() "), ("k", "as "), ("", "k:"), )), (8, (("k", "        await "), ("", "k.execute(delete(Kudarc).where(Kudarc.mikor < most() - timedelta(minutes="), ("n", "15"), ("", ")))"), )), (8, (("", "        k.add(Kudarc(kulcs))"), )), (8, (("k", "        await "), ("", "k.commit()"), )), (8, (("k", "        if "), ("", "("), ("k", "await "), ("", "k.scalar(select(func.count(Kudarc.id)).where(Kudarc.kulcs == kulcs)) "), ("k", "or "), ("n", "0"), ("", ") > hatar:"), )), (12, (("k", "            raise "), ("", "TulSok"), )),), repl: true)

A kulcs az e-mail-cím #emph[és] az IP-cím együtt. Ha csak az e-mail volna, bárki kizárhatna bárkit azzal, hogy ötször rosszul lép be a nevében. Ha csak az IP, egy társasház közös netje mögül mindenki kizárná egymást.

#kodlap([A hatodik kísérlet a helyes jelszóval sem jut be.], [Más ugyanarról a gépről igen.], "ugyelet/proba/test_tabla.py", false, ((0, (("k", "def "), ("f", "test_a_hatodik_kiserletet_mar_nem_nezi_meg"), ("", "(ful):"), )), (4, (("k", "    from "), ("", "ugyelet.adat.minta "), ("k", "import "), ("", "JELSZO"), )), (4, (("k", "    from "), ("", "ugyelet.allapot.belepes "), ("k", "import "), ("", "Belepes"), )), (0, ()), (4, (("", "    f = ful()"), )), (4, (("k", "    for "), ("", "jelszo "), ("k", "in "), ("", "["), ("s", "\"rossz\""), ("", "] * "), ("n", "5 "), ("", "+ [JELSZO]:"), )), (8, (("", "        f(Belepes.belep({"), ("s", "\"email\""), ("", ": "), ("s", "\"reka@ugyelet.example\""), ("", ", "), ("s", "\"jelszo\""), ("", ": jelszo}))"), )), (4, (("k", "    assert "), ("", "f.latja(Belepes.nev) == "), ("s", "\"\""), )), (4, (("k", "    assert "), ("s", "\"Túl sok\" "), ("k", "in "), ("", "f.latja(Belepes.hiba)"), )), (4, (("", "    f(Belepes.belep({"), ("s", "\"email\""), ("", ": "), ("s", "\"bence@ugyelet.example\""), ("", ", "), ("s", "\"jelszo\""), ("", ": JELSZO}))"), )), (4, (("k", "    assert "), ("", "f.latja(Belepes.nev)"), )),), repl: true)

== Ki kér éppen?

#kodlap([A belépés eseményei.], [A #kod("reset") kilépéskor mindent alaphelyzetbe tesz.], "ugyelet/ugyelet/allapot/belepes.py", false, ((0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "async def "), ("f", "belep"), ("", "("), ("t", "self"), ("", ", lap: BelepoLap):"), )), (4, (("t", "    self"), ("", ".hiba = "), ("s", "\"\""), )), (4, (("k", "    try"), ("", ":"), )), (8, (("", "        titok = "), ("k", "await "), ("", "emberek.belep(lap["), ("s", "\"email\""), ("", "], lap["), ("s", "\"jelszo\""), ("", "], "), ("t", "self"), ("", ".router.session.client_ip)"), )), (4, (("k", "    except "), ("", "emberek.TulSok:"), )), (8, (("t", "        self"), ("", ".hiba = "), ("s", "\"Túl sok próbálkozás. Várj egy negyedórát.\""), )), (8, (("k", "        return"), )), (4, (("k", "    if "), ("", "titok "), ("k", "is "), ("n", "None"), ("", ":"), )), (8, (("t", "        self"), ("", ".hiba = "), ("s", "\"Nem jó az e-mail vagy a jelszó.\""), )), (8, (("k", "        return"), )), (4, (("t", "    self"), ("", ".jegy = titok"), )), (4, (("k", "    yield "), ("", "Belepes.megnez"), )), (4, (("k", "    yield "), ("", "rx.redirect("), ("s", "\"/\""), ("", ")"), )), (0, ()), (0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "async def "), ("f", "kilep"), ("", "("), ("t", "self"), ("", "):"), )), (4, (("k", "    await "), ("", "emberek.kilep("), ("t", "self"), ("", ".jegy)"), )), (4, (("t", "    self"), ("", ".reset()"), )), (4, (("k", "    return "), ("", "rx.redirect("), ("s", "\"/belepes\""), ("", ")"), )), (0, ()), (0, (("a", "@rx"), ("", ".event"), )), (0, (("k", "async def "), ("f", "csak_belepve"), ("", "("), ("t", "self"), ("", "):"), )), (4, (("k", "    if await "), ("t", "self"), ("", "._ki() "), ("k", "is "), ("n", "None"), ("", ":"), )), (8, (("k", "        return "), ("", "rx.redirect("), ("s", "\"/belepes\""), ("", ")"), )),), repl: true)

Az állapotban van egy #kod("nev") és egy #kod("szerep") mező. Ezek #emph[a képernyőnek] szólnak: melyik gomb látsszon. A védett kezelők a #kod("_ki()") függvényt hívják, amely minden alkalommal az adatbázist kérdezi. Ha a szerepet közben elvették valakitől, a következő kattintása már nem sikerül. Az állapotból kiolvasott szerep ott állna egész nap.

#tabla([Saját vagy kész?], ([helyzet], [megoldás],), (([öt ember egy házban], [saját, ahogy itt],), ([vállalat, van központi címtár], [a címtár, OpenID Connect úton],), ([bárki regisztrálhat], [kész szolgáltató vagy bevált csomag],), ([kétlépcsős kell, jelszó-visszaállítás kell], [kész, hacsak nem ez a szakmád],),), (67.13, 58.87,), egyben: true)

#place.flush()
#biz((("40.1", [A Reflex munkamenete a fület azonosítja, nem az embert.]), ("40.2", [A jelszóhoz lassú, sózott lenyomat kell, a véletlen jegyhez elég a gyors.]),), (("40.3", [A szerepet minden védett kezelőben az adatbázisból érdemes kérdezni.]),), (("40.4", [Meddig maradjon ez saját kód? Amíg nincs szükség jelszó-visszaállításra.]),))

#place.flush()
#fejezet(41, "Munkamenet és titkos kulcs", [Honnan tudja a kiszolgáló, hogy ez a fül az a fül?], c: szilva)
A 0.12 előtt a fület egyetlen véletlen azonosító jelölte, amelyet a böngésző tárolt. Aki megszerezte, az állapotot is megkapta. A 0.12 óta két dolog kell hozzá.~#hiv(6)

A #emph[fülazonosító] a fülé, és a programod is látja. A #emph[munkamenet-süti] a böngészőé, alá van írva, és #kod("HttpOnly"), vagyis JavaScriptből nem olvasható. A kiszolgáló csak akkor adja oda az állapotot, ha a kettő összetartozik.

#kep("/02_ILLUSZTRACIOK/munkamenet.svg", 126.0mm, "41.1", [A fül azonosítója önmagában nem elég. Az aláírt süti bizonyítja, hogy ugyanaz a böngésző kéri vissza az állapotot.])

#kodlap([Munkamenetet kérünk, ahogy a böngésző teszi az első csatlakozás előtt.], [A süti aláírt, és a JavaScript elől elzárt.], "", true, ((0, (("k", "$ curl -si --json \"{}\" -H \"Origin: http://localhost:8000\" localhost:8000/_reflex/session | grep -io \"^HTTP.*\\|HttpOnly\\|SameSite=[a-z]*\\|Max-Age=[0-9]*\""), )), (0, (("", "HTTP/1.1 200 OK"), )), (0, (("", "Max-Age=604800"), )), (0, (("", "HttpOnly"), )), (0, (("", "SameSite=None"), )), (0, (("", "Max-Age=604800"), )), (0, (("", "HttpOnly"), )), (0, (("", "SameSite=Lax"), )), (0, (("k", "$ curl -s -o /dev/null -w \"%{http_code}\\n\" -d \"a=1\" -H \"Origin: https://mas.example\" localhost:8000/_reflex/session"), )), (0, (("", "403"), )),))

Két süti jött, mert ez titkosítatlan kapcsolat: a böngésző azt tartja meg, amelyiket itt elfogadja. Élesben, titkosítva csak az első érkezik, #kod("__Host-") kezdetű névvel. Az ilyet a böngésző kizárólag a pontos címnek adja vissza, aldomainnek nem.

A második kérés olyan űrlap, amilyet egy idegen lap is el tudna küldeni a látogató nevében. Elutasítást kap. JSON-kérés előtt pedig a böngésző engedélyt kér, amelyet idegen lap nem kap meg. Az események kapcsolatánál a kiszolgáló a lap címét is ellenőrzi.

== A kulcs

Az aláíráshoz titkos kulcs kell. Ha nem adsz, a Reflex indításkor készít egy ideigleneset, és figyelmeztet. Fejlesztéshez jó. Élesben ez azt jelenti, hogy minden újraindítás minden látogató állapotát eldobja, és több kiszolgáló egymás sütijeit utasítja vissza.

#kodlap([Kulcs készítése.], [Harminckét bájt, hatvannégy jel.], "", false, ((0, (("", "$ python -c "), ("s", "\"import secrets; print(secrets.token_hex(32))\""), )),), repl: true)

Helye a környezeti változók között van, #kod("REFLEX_", "SECRET_", "KEY") néven. Nem az #kod("rxconfig.py") fájlban, nem a verziókezelőben. Ha mégis bekerült egyszer, a kulcs elveszett: újat kell csinálni, a törlés nem segít, mert a régi változatokban ott marad.

== Kulcscsere

A változó több kulcsot is elfogad, vesszővel. Az elsővel aláír, a többit elfogadja. Ezért a csere három lépés, hogy közben senki ne essen ki.

#kep("/02_ILLUSZTRACIOK/kulcscsere.svg", 126.0mm, "41.2", [A csere három lépése. Minden lépést minden kiszolgálón be kell fejezni, mielőtt a következő jön.])

#lepesek([Csere kiesés nélkül], ([Add az új kulcsot a régi után: #kod("régi,új"). Indítsd újra mindegyik kiszolgálót.], [Cseréld meg a sorrendet: #kod("új,régi"). Újra újraindítás.], [Várj hét napot, ennyi a munkamenet leghosszabb élete. Aztán vedd ki a régit.],), tol: 1)

Ha a kulcs kiszivárgott, ne várj. Tedd be csak az újat, és indíts újra mindent egyszerre. Mindenki elveszti a félkész munkáját, és ez így van rendjén.

Ha egyetlen kiszolgálód van, az első lépés kihagyható.

== Más állapotába írni

A tulajdonjog a kiszolgáló oldalán is él. Ha egy külső jelzés egy másik fül vagy egy közös példány állapotát írja, jelezni kell, hogy ezt a rendszer kéri, nem egy látogató.

#kodlap([A #kod("SYSTEM") jelzés nélkül #kod("Session", "Authorization", "Error") jön.], [Ez nem akadály, hanem emlékeztető.], "", false, ((0, (("k", "from "), ("", "reflex_base.session "), ("k", "import "), ("", "SessionToken"), )), (0, ()), (0, (("", "jel = Hirdeto.shared_state_token("), ("s", "\"tabla\""), ("", ")"), )), (0, (("k", "async with "), ("", "app.modify_state(jel, session_token=SessionToken.SYSTEM) "), ("k", "as "), ("", "gyoker:"), )), (4, (("", "    ("), ("k", "await "), ("", "gyoker.get_state(Hirdeto)).szol()"), )),), repl: true)

A munkamenet leghosszabb élete alapból hét nap, akkor is, ha a lap végig nyitva van. A falra szerelt kijelző ezért hetente egyszer új állapottal indul. Ha ez baj, a #kod("session_", "token_", "max_", "age") beállítással nyújtható.

#doboz([Munkamenet nem egyenlő belépéssel], [Az aláírt süti azt bizonyítja, hogy #emph[ugyanaz a böngésző]. Hogy #emph[ki] ül előtte, arról semmit nem tud. Arra a 40. fejezet jegye való.])

#place.flush()
#biz((("41.1", [A 0.12 óta az állapothoz a fülazonosító mellett aláírt, #kod("HttpOnly") süti is kell.]), ("41.2", [A #kod("REFLEX_", "SECRET_", "KEY") első kulcsa aláír, a többi csak ellenőriz.]), ("41.3", [Kulcs nélkül minden újraindítás új munkamenetet jelent.]),), (("41.4", [A kulcsot évente egyszer akkor is érdemes cserélni, ha nincs rá ok: így biztosan tudod a menetét.]),), (("41.5", [Szükséged van-⁠e a #kod("warn") módra frissítéskor? Csak átmenetileg.]),))

#place.flush()
#fejezet(42, "Hat biztonsági közlemény", [Ami egyszer elromlott, abból lehet a legtöbbet tanulni.], c: szilva)
A Reflex hat biztonsági közleményt adott ki 2026 végéig.~#hiv(32) Ez nem sok, és nem is kevés: a projekt keresi és kimondja a hibáit. Sorra vesszük őket, mert mindegyik olyan hiba, amelyet a #emph[saját] programodban is el lehet követni.

#tabla([A hat közlemény], ([mikor], [mi volt a baj], [javítva],), (([2025\. május], [a böngésző háttérmezőt is átírhatott], [0\.7.11],), ([2025\. október], [ellenőrizetlen átirányítás egy fejlesztői lapon], [0\.8.15],), ([2026\. november], [a feltöltött HTML weblapként jött vissza], [0\.9.0],), ([2026\. november], [idegen lap is kérhetett a látogató nevében], [0\.11.0],), ([2026\. november], [a beépített kezelőfelület jelszó nélkül], [0\.11.0],), ([2026\. november], [hamisítható látogatói IP-cím], [0\.10.1],),), (31.51, 75.36, 19.13,), egyben: true)

== 1\. A böngésző átírta, amit nem láthatott

A böngésző fiókjaiból érkező értékeket egy belső esemény írta az állapotba. Azt viszont nem nézte meg, hogy a kapott név tényleg fiókmező-⁠e. Aki kitalálta egy háttérmező nevét, átírhatta, például a szerepét.~#hiv(21)

#strong[A tanulság:] ha név szerint írsz mezőt, engedélylista kell. A 39. fejezet #kod("setattr") példája ugyanez a hiba, kicsiben. A másik védelem, hogy az Ügyelet a szerepet nem az állapotból, hanem az adatbázisból kérdezi: ott a trükk akkor sem ért volna semmit.

== 2\. Átirányítás bárhová

Egy fejlesztői segédlap a címében kapott helyre küldte a látogatót, ellenőrzés nélkül. Csak bizonyos környezetben volt bekapcsolva, de egy környezeti változó élesben is életre kelthette.~#hiv(16)

#strong[A tanulság:] a megbízható címedről induló link megbízhatónak látszik. Belépés utáni visszaküldésnél csak saját, #kod("/") jellel kezdődő útvonalat fogadj el. A #kod("//") kezdetűt ne: az már másik gép.

#kodlap([Öt cím, amelyből csak az első a miénk.], [A böngésző a #kod("\\") jelet #kod("/") jelnek veszi, a tabulátort és a sortörést pedig szó nélkül kihagyja.], "", false, ((0, (("k", "def "), ("f", "sajat"), ("", "(ut: "), ("t", "str"), ("", ") -> "), ("t", "bool"), ("", ":"), )), (4, (("", "    jo_eleje = ut.startswith("), ("s", "\"/\""), ("", ") "), ("k", "and not "), ("", "ut.startswith("), ("s", "\"//\""), ("", ")"), )), (4, (("k", "    return "), ("", "jo_eleje "), ("k", "and "), ("s", "\""), ("n", "\\\\"), ("s", "\" "), ("k", "not in "), ("", "ut "), ("k", "and "), ("", "ut.isprintable()"), )), (0, ()), (0, ()), (0, (("", "idegen = ["), ("s", "\"//gonosz.example\""), ("", ", "), ("s", "\"https://gonosz.example\""), ("", ", "), ("s", "\"/"), ("n", "\\\\"), ("s", "gonosz.example\""), ("", ", "), ("s", "\"/"), ("n", "\\t"), ("s", "/gonosz.example\""), ("", "]"), )), (0, (("", "[sajat(ut) "), ("k", "for "), ("", "ut "), ("k", "in "), ("", "["), ("s", "\"/eset/7\""), ("", ", *idegen]]"), )), (0, (("v", "▸ [True, False, False, False, False]"), )),), repl: true)

Az utolsó cím a legalattomosabb. A Python szerint egyetlen perjellel kezdődik, a böngésző viszont kiveszi belőle a tabulátort, és ami marad, az #kod("//", "gonosz.", "example"). Az #kod("isprintable") minden ilyen láthatatlan jelet kizár.

== 3\. A feltöltött weblap

A 37. fejezetben már szerepelt. A feltöltött fájl ugyanarról a címről jött vissza, mint a program, és ha HTML volt, a böngésző lefuttatta.~#hiv(39)

#strong[A tanulság:] amit a látogató küld, azt vagy átalakítod, vagy letöltésként adod vissza, vagy egy másik címről szolgálod ki.

== 4\. Mindenki kérhet

Az alapbeállítás bármely webhelynek megengedte, hogy a látogató sütijeivel kérést küldjön, és a választ el is olvassa.~#hiv(8) A 0.11 óta élesben csak a saját cím és a #kod("deploy_url") a megengedett.

#strong[A tanulság:] a #kod("cors_", "allowed_", "origins") listájába csak azt írd, akit név szerint ismersz. A #kod("\"*\"") sosem az.

== 5\. A nyitott kezelőfelület

Aki bekapcsolta a beépített adatkezelő felületet, jelszó nélkül tette ki az internetre.~#hiv(1) A leírás nem figyelmeztetett rá.

#strong[A tanulság:] belső felületet belső hálózatra. Ha nem lehet, az első dolog a belépés, nem az utolsó.

== 6\. Hazudott IP-cím

A látogató IP-címét a Reflex egy fejlécből olvasta, amelyet bárki beleírhatott a kérésébe.~#hiv(7) Ha erre épült a próbálkozások számolása, a támadó minden kérésben új címet hazudott.

#strong[A tanulság:] az #kod("X-", "Forwarded-", "For") fejlécet csak a saját, előtted álló kiszolgálódtól fogadd el. A #kod("trusted_", "proxy_", "hops") mondja meg, hány ilyen van. Az Ügyelet nginx-beállítása pedig #emph[fölülírja] a fejlécet, nem hozzáfűz.

#kep("/02_ILLUSZTRACIOK/kozlemenyek.svg", 126.0mm, "42.1", [A hat hiba egy térképen: hol lépett be az idegen adat, és hol hiányzott a kapu.])

== A saját JavaScripted

Egy hetedik, amelyhez nem kell a Reflex hibája. Az #kod("rx.html") és az #kod("rx.markdown") a 0.12 óta kiszűri a veszélyes részeket. Az #kod("rx.script"), az #kod("rx.", "call_", "script") és a nyers #kod("rx.Var") nem. Ha ezekbe a látogató szövegét fűzöd, az ő programja fut a többi látogatónál.

#kodlap([Balról jobbra: ami szövegnek indult, abból program lesz.], [A Reflex változóként adva idézőjelben tartja.], "", false, ((0, (("", "nev = "), ("s", "'\"); alert(1); (\"'"), )), (0, ()), (0, (("t", "print"), ("", "(rx.Var("), ("s", "f'udvozol(\"{"), ("", "nev"), ("s", "}\")'"), ("", "))"), )), (0, (("t", "print"), ("", "(rx.Var("), ("s", "f\"udvozol({"), ("", "rx.Var.create(nev)"), ("s", "!s})\""), ("", "))"), )), (0, (("v", "▸ udvozol(\"\"); alert(1); (\"\")"), )), (0, (("v", "▸ udvozol(\"\\\"); alert(1); (\\\"\")"), )),), repl: true)

== Hogyan értesülsz róla?

#lepesek([Tíz perc, egyszer], ([Iratkozz föl a Reflex GitHub-tárának kiadásaira és biztonsági közleményeire.], [Rögzítsd a verziókat a #kod("requirements.", "txt") fájlban.], [Futtasd hetente a #kod("pip-audit") parancsot, akár magától, időzítve.], [Tartsd kipróbálva a frissítés menetét, hogy sürgős esetben ne akkor tanuld.],), tol: 1)

#place.flush()
#biz((("42.1", [A hat közlemény közül három súlyos besorolású volt.]), ("42.2", [Mindegyikre van javított kiadás, és a 0.11.0 már mindegyiket tartalmazza.]), ("42.3", [Az #kod("rx.", "call_", "script") és a nyers #kod("rx.Var") tartalmát a Reflex nem szűri.]),), (("42.4", [A legtöbb kárt az okozza, ha a frissítés hónapokig marad el.]),), (("42.5", [Hány hiba van még benne? Ezt senki nem tudja, egyik programról sem.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Hetedik rész], [A mozgás], 7, moha, ((43, [Próbák]), (44, [Élesítés]), (45, [Több folyamat]), (46, [Naplózás és mérés]),))

#fejezet(43, "Próbák", [Olyan kattintás, amelyet a gép végez, minden mentés után.], c: moha)
Egy Reflex-programot három szinten lehet kipróbálni. Alul a sima függvények, középen az események, fent a böngésző. Fölfelé haladva egyre lassabb és egyre többet lát.

#kep("/02_ILLUSZTRACIOK/piramis.svg", 126.0mm, "43.1", [A három szint. Alul sok és gyors, fent kevés és lassú. A számok az Ügyelet próbái.])

== Alul: függvények

Az adatréteg nem tud a Reflexről, ezért a próbája sem.

#kodlap([Húszan nyúlnak ugyanazért az esetért.], [Pontosan egy kapja meg.], "ugyelet/proba/test_esetek.py", false, ((0, (("k", "import "), ("", "asyncio"), )), (0, ()), (0, (("k", "import "), ("", "pytest"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "test_huszan_nyulnak_erte_egyikuke_lesz"), ("", "(haz):"), )), (4, (("k", "    from "), ("", "ugyelet.adat "), ("k", "import "), ("", "esetek"), )), (0, ()), (4, (("k", "    async def "), ("f", "huszan"), ("", "():"), )), (8, (("", "        szam = "), ("k", "await "), ("", "esetek.uj("), ("s", "\"Próba\""), ("", ", "), ("s", "\"Udvar\""), ("", ", "), ("s", "\"\""), ("", ")"), )), (8, (("k", "        return await "), ("", "asyncio.gather(*[esetek.atvesz(szam, "), ("n", "1 "), ("", "+ i % "), ("n", "5"), ("", ", "), ("s", "f\"{"), ("", "i"), ("s", "}. kéz\""), ("", ") "), ("k", "for "), ("", "i "), ("k", "in "), ("t", "range"), ("", "("), ("n", "20"), ("", ")])"), )), (0, ()), (4, (("k", "    assert "), ("t", "sum"), ("", "(asyncio.run(huszan())) == "), ("n", "1"), )),), repl: true)

#kodlap([Egy sor, amely megfogja, ha valaki kivenné az #kod("Ido") típust.], none, "ugyelet/proba/test_esetek.py", false, ((0, (("k", "def "), ("f", "test_az_idoben_benne_van_az_idozona"), ("", "(haz):"), )), (4, (("k", "    from "), ("", "ugyelet.adat "), ("k", "import "), ("", "esetek"), )), (0, ()), (4, (("k", "    assert "), ("", "asyncio.run(esetek.lista()).sorok["), ("n", "0"), ("", "].mikor.endswith("), ("s", "\"+00:00\""), ("", ")"), )),), repl: true)

== Középen: események

A kezelőt közvetlenül is meghívhatnád, #kod("Tabla().", "szur(\"uj\")") alakban. De akkor kimaradna minden, ami a Reflexben érdekes: a zár, a delta, a lánc, a számított változók. Ezért van a #kod("probapad"). Valódi eseményt küld a Reflex valódi feldolgozójába, csak böngésző nincs a végén.

#kodlap([Két fül, két ember.], [Amit Ákos tesz, az Emese képernyőjén jelenik meg.], "ugyelet/proba/test_tabla.py", false, ((0, (("k", "def "), ("f", "test_ami_az_egyik_fulon_tortenik_a_masikon_is_latszik"), ("", "(ful):"), )), (4, (("k", "    from "), ("", "ugyelet.allapot.hirdeto "), ("k", "import "), ("", "Hirdeto"), )), (4, (("k", "    from "), ("", "ugyelet.allapot.tabla "), ("k", "import "), ("", "Tabla"), )), (0, ()), (4, (("", "    akos, emese = ful("), ("s", "\"akos\""), ("", "), ful("), ("s", "\"emese\""), ("", ")"), )), (4, (("", "    akos(Hirdeto.csatlakozik)"), )), (4, (("", "    emese(Hirdeto.csatlakozik)"), )), (4, (("", "    elotte = emese.latja(Hirdeto.valtozat)"), )), (4, (("", "    akos(Tabla.frissit)"), )), (4, (("", "    uj = "), ("t", "next"), ("", "(s "), ("k", "for "), ("", "s "), ("k", "in "), ("", "akos.latja(Tabla.oldal)["), ("s", "\"sorok\""), ("", "] "), ("k", "if "), ("", "s["), ("s", "\"allapot\""), ("", "] == "), ("s", "\"uj\""), ("", ")"), )), (0, ()), (4, (("", "    akos(Tabla.atvesz(uj["), ("s", "\"id\""), ("", "]))"), )), (0, ()), (4, (("k", "    assert "), ("", "emese.latja(Hirdeto.valtozat) == elotte + "), ("n", "1"), )), (4, (("k", "    assert "), ("", "{"), ("s", "\"Balla Ákos\""), ("", ", "), ("s", "\"Nyári Emese\""), ("", "} <= "), ("t", "set"), ("", "(emese.latja(Hirdeto.nezok))"), )),), repl: true)

A #kod("ful.", "latja(Tabla.", "lap)") nem az állapotot nézi, hanem azt, amit a fül a delták alapján tud. Így az is kiderül, ha egy érték jó a kiszolgálón, de sosem megy el.

#kodlap([A könyv példái is ezen futnak.], [Kétszáz sornál rövidebb, nyugodtan vidd magaddal.], "", false, ((0, (("k", "from "), ("", "probapad "), ("k", "import "), ("", "Ful"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Szamlalo"), ("", "(rx.State):"), )), (4, (("", "    n: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "novel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".n += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Szamlalo.novel, Szamlalo.novel)"), )), (0, (("t", "print"), ("", "(ful.latja(Szamlalo.n))"), )), (0, (("v", "▸ delta: Szamlalo {\"n\": 1}"), )), (0, (("v", "▸ delta: Szamlalo {\"n\": 2}"), )), (0, (("v", "▸ 2"), )),), repl: true)

== Fent: a böngésző

Van, amit csak ott lehet meglátni. Az Ügyelet élő frissítése a próbapadon zöld volt, a böngészőben nem működött: a 16. fejezet #kod("key") trükkje a React oldalán bukott el. Egyetlen próba elég, amely végigmegy a legfontosabb úton: belép, átvesz, látja a változást.

A legelterjedtebb eszköz a Playwright.~#hiv(20) Bármelyiket használod, két szabály sokat segít. Várj #emph[eredményre], ne időre: „amíg meg nem jelenik a szöveg”, nem „három másodpercig”. És keress felirat vagy szerep szerint, ne belső osztálynév szerint, mert azt a Reflex a következő kiadásban átnevezheti.

#doboz([A háttérben lévő fül nem csatlakozik], [A Reflex csak akkor építi fel a kapcsolatot, ha a lap látható. Ha az automata böngésződben több fül nyitva van, és a tiéd hátul maradt, a lap örökké tölt. Ez a könyv méréseit is megakasztotta egyszer.])

#kodlap([A próbák egy friss másolaton.], [Mindegyik saját, ideiglenes adatbázist kap. Két csomag kell hozzá, a #kod("pytest") és a #kod("pytest-", "asyncio").], "", true, ((0, (("k", "$ python -m pytest 2>/dev/null | tail -1 | sed 's/ in .*//'"), )), (0, (("", "20 passed"), )),))

== Mit érdemes?

A jogosultságot mindig. Az élő frissítést mindig. Azt, ami egyszer már elromlott, mindig. Azt, hogy a gomb kék, soha.

#place.flush()
#biz((("43.1", [A kezelő közvetlen hívása kihagyja a zárat, a deltát és a láncot.]), ("43.2", [A lap csak látható fülön kapcsolódik.]),), (("43.3", [Egy jó böngészős próba többet ér, mint húsz törékeny.]),), (("43.4", [Ad-⁠e a Reflex hivatalos próbapadot? A sajátjai a forrásban vannak, de a leírásban nem.]),))

#place.flush()
#fejezet(44, "Élesítés", [Egy parancs, egy kapu, és elé egy portás.], c: moha)
#kodlap([A program szolgáltatásként.], [A gép indulásakor elindul, összeomlás után újraindul, és csak a saját mappájába írhat.], "ugyelet/uzem/ugyelet.service", false, ((0, (("k", "[Unit]"), )), (0, (("k", "Description"), ("", "="), ("s", "Az Ügyelet"), )), (0, (("k", "After"), ("", "="), ("s", "network-online.target postgresql.service"), )), (0, (("k", "Wants"), ("", "="), ("s", "network-online.target"), )), (0, ()), (0, (("k", "[Service]"), )), (0, (("k", "User"), ("", "="), ("s", "ugyelet"), )), (0, (("k", "WorkingDirectory"), ("", "="), ("s", "/srv/ugyelet"), )), (0, (("k", "EnvironmentFile"), ("", "="), ("s", "/etc/ugyelet.env"), )), (0, (("k", "ExecStartPre"), ("", "="), ("s", "/srv/ugyelet/venv/bin/reflex db migrate"), )), (0, (("k", "ExecStart"), ("", "="), ("s", "/srv/ugyelet/venv/bin/reflex run --env prod --backend-host 127.0.0.1 --loglevel info"), )), (0, (("k", "Restart"), ("", "="), ("s", "always"), )), (0, (("k", "RestartSec"), ("", "="), ("s", "3"), )), (0, (("k", "NoNewPrivileges"), ("", "="), ("s", "yes"), )), (0, (("k", "PrivateTmp"), ("", "="), ("s", "yes"), )), (0, (("k", "ProtectSystem"), ("", "="), ("s", "strict"), )), (0, (("k", "ProtectHome"), ("", "="), ("s", "yes"), )), (0, (("k", "ReadWritePaths"), ("", "="), ("s", "/srv/ugyelet"), )), (0, ()), (0, (("k", "[Install]"), )), (0, (("", "WantedBy=multi-user.target"), )),))

A #kod("reflex run --", "env prod") lefordítja a felületet, tömöríti, és egyetlen kapun szolgál ki mindent. A fejlesztői módtól három dologban tér el: nincs automatikus újratöltés, a hibaüzenet nem árul el részleteket, és az idegen eredetű kapcsolatot visszautasítja.

#kodlap([A környezet.], [Ami titok vagy gépenként más, az itt van, nem a forrásban.], "ugyelet/uzem/ugyelet.env.minta", false, ((0, (("c", "# legalább 32 bájt: openssl rand -hex 32"), )), (0, (("l", "REFLEX_SECRET_KEY"), ("", "="), )), (0, (("l", "REFLEX_DB_URL"), ("", "=postgresql+psycopg://ugyelet@/ugyelet"), )), (0, (("l", "REFLEX_ASYNC_DB_URL"), ("", "=postgresql+asyncpg://ugyelet@/ugyelet"), )), (0, (("l", "REFLEX_TRUSTED_PROXY_HOPS"), ("", "="), ("n", "1"), )), (0, (("l", "REFLEX_LOG_JSON"), ("", "=true"), )),))

Az #kod("rxconfig.py") bármelyik beállítása felülírható #kod("REFLEX_") előtagú változóval. A fejlesztői és az éles gép között így egyetlen fájl a különbség.

== A portás

A Reflex saját kiszolgálója a gépen belül figyel. Kifelé egy webkiszolgáló áll, itt nginx. Ő végzi a titkosítást, a lassítást és a gyorstárazást.

#kodlap([A teljes beállítás.], [Helyi tanúsítvánnyal, valódi forgalommal is kipróbálva.], "ugyelet/uzem/nginx.conf", false, ((0, (("k", "map "), ("l", "$http_upgrade $kapcsolat "), ("", "{ "), ("k", "default "), ("s", "upgrade"), ("", "; "), ("k", "\"\" "), ("s", "\"\""), ("", "; }"), )), (0, (("k", "map "), ("s", "\""), ("l", "$sent_http_content_type $uri\" $tarolas "), ("", "{"), )), (4, (("k", "    default       "), ("s", "\"\""), ("", ";"), )), (4, (("k", "    \"~^text/html\" "), ("s", "\"no-cache\""), ("", ";"), )), (4, (("k", "    \"~ "), ("s", "/assets/\"  \"public, max-age=31536000, immutable\""), ("", ";"), )), (0, (("", "}"), )), (0, (("k", "limit_req_zone "), ("l", "$binary_remote_addr "), ("s", "zone=uj_ful:10m rate=30r/m"), ("", ";"), )), (0, (("k", "limit_conn_zone "), ("l", "$binary_remote_addr "), ("s", "zone=nyitott:10m"), ("", ";"), )), (0, ()), (0, (("k", "server "), ("", "{"), )), (4, (("k", "    listen "), ("n", "443 "), ("s", "ssl"), ("", ";"), )), (4, (("k", "    http2 "), ("", "on;"), )), (4, (("k", "    server_name "), ("s", "ugyelet.example"), ("", ";"), )), (4, (("k", "    ssl_certificate     "), ("s", "/etc/letsencrypt/live/ugyelet.example/fullchain.pem"), ("", ";"), )), (4, (("k", "    ssl_certificate_key "), ("s", "/etc/letsencrypt/live/ugyelet.example/privkey.pem"), ("", ";"), )), (0, ()), (4, (("k", "    client_max_body_size "), ("n", "9m"), ("", ";"), )), (4, (("k", "    add_header "), ("s", "Strict-Transport-Security \"max-age=31536000\" always"), ("", ";"), )), (4, (("k", "    add_header "), ("s", "X-Content-Type-Options nosniff always"), ("", ";"), )), (4, (("k", "    add_header "), ("s", "X-Frame-Options DENY always"), ("", ";"), )), (4, (("k", "    add_header "), ("s", "Referrer-Policy same-origin always"), ("", ";"), )), (4, (("k", "    add_header "), ("s", "Cache-Control "), ("l", "$tarolas"), ("", ";"), )), (0, ()), (4, (("k", "    proxy_http_version "), ("n", "1"), ("s", ".1"), ("", ";"), )), (4, (("k", "    proxy_set_header "), ("s", "Host "), ("l", "$http_host"), ("", ";"), )), (4, (("k", "    proxy_set_header "), ("s", "Upgrade "), ("l", "$http_upgrade"), ("", ";"), )), (4, (("k", "    proxy_set_header "), ("s", "Connection "), ("l", "$kapcsolat"), ("", ";"), )), (4, (("k", "    proxy_set_header "), ("s", "X-Forwarded-For "), ("l", "$remote_addr"), ("", ";"), )), (4, (("k", "    proxy_set_header "), ("s", "X-Forwarded-Proto "), ("l", "$scheme"), ("", ";"), )), (0, ()), (4, (("k", "    location "), ("s", "/ "), ("", "{ "), ("k", "proxy_pass "), ("s", "http://127.0.0.1:3000"), ("", "; }"), )), (0, ()), (4, (("k", "    location "), ("s", "/_event "), ("", "{"), )), (8, (("k", "        limit_conn "), ("s", "nyitott "), ("n", "40"), ("", ";"), )), (8, (("k", "        proxy_read_timeout "), ("s", "1h"), ("", ";"), )), (8, (("k", "        proxy_pass "), ("s", "http://127.0.0.1:3000"), ("", ";"), )), (4, (("", "    }"), )), (0, ()), (4, (("k", "    location "), ("", "= "), ("s", "/_reflex/session "), ("", "{"), )), (8, (("k", "        limit_req "), ("s", "zone=uj_ful burst=20 nodelay"), ("", ";"), )), (8, (("k", "        proxy_pass "), ("s", "http://127.0.0.1:3000"), ("", ";"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

#kep("/02_ILLUSZTRACIOK/portas.svg", 126.0mm, "44.1", [A látogató az nginxszel beszél, az nginx a Reflexszel. A titkosítás, a lassító és a méretkorlát a portásnál van.])

Öt sor, amelyen sok élesítés elcsúszik:

#kod("Upgrade") és #kod("Connection"): nélkülük a WebSocket nem jut át. A lap megjelenik, de semmi nem kattintható.

#kod("Host $http_", "host"): a Reflex a cím alapján dönti el, saját lapról jön-⁠e a kapcsolat. Ha az nginx átírja, mindenkit elutasít. A naplóban ilyenkor hosszú, pontos figyelmeztetés áll.

#kod("proxy_", "read_", "timeout 1h"): a Reflex félpercenként ad életjelet, de egy elszunnyadt telefonnál az nginx egy perc csend után bontana.

#kod("limit_req") a munkamenet-kérésen: minden új fül egy ilyennel indul, tehát itt lehet a tömeges nyitást megfogni. A próbán húsz fölött már elutasított.

#kod("Cache-Control"): a következő rész erről szól.

== A régi lap

Élesítés után néhány látogató furcsaságokat lát, aztán magától megjavul. Az ok: a Reflex kiszolgálója nem mondja meg, meddig érvényes a HTML. A böngésző ilyenkor becsül, és a régit veszi elő. A régi lap régi programot tölt, és az új kiszolgálóval nem érti egymást. A Reflex ezt észreveszi, és újratölti a lapot, de a látogató addigra már kattintott.

Két szabály oldja meg. A HTML legyen #kod("no-cache"): el szabad tenni, de minden alkalommal meg kell kérdezni, változott-⁠e. Az #kod("assets") mappa fájljainak a nevében ott a tartalmuk lenyomata, azok örökre eltehetők.

== Hová?

#tabla([Lehetőségek], ([hely], [mikor],), (([egy kis virtuális gép, ahogy itt], [egy ház, egy csapat, néhány ezer látogató],), ([konténer], [ha a cégnél már minden abban fut],), ([a Reflex saját felhője, #kod("reflex deploy")], [ha nem akarsz kiszolgálóval foglalkozni],), ([statikus tárhely], [csak ha nincs benne állapot, lásd #kod("reflex export")],),), (57.59, 68.41,), egyben: true)

#lepesek([Első élesítés], ([Rögzítsd a verziókat, és futtasd a próbákat.], [Készíts titkos kulcsot és adatbázist.], [Tedd ki a programot, futtasd a #kod("reflex db migrate") parancsot.], [Indítsd el, és nézd meg telefonról, mobilneten: #emph[kattints is valamit].], [Állítsd le a gépet, és indítsd újra. Magától föláll?], [Állíts vissza egy mentést egy másik gépre.],), tol: 1)

#place.flush()
#biz((("44.1", [A #kod("--env prod") egyetlen kapun szolgál ki mindent.]), ("44.2", [A WebSockethez a proxynak át kell adnia az #kod("Upgrade"), a #kod("Connection") és a #kod("Host") fejlécet.]), ("44.3", [A kiszolgáló nem küld #kod("Cache-Control") fejlécet a HTML-hez, a 0.12.1 kiadásban így mértük.]),), (("44.4", [Egyetlen kis gép a legtöbb belső programnak bőven elég.]),), (("44.5", [Megéri-⁠e a saját felhő az árát? Az idődtől függ, nem a programtól.]),))

#place.flush()
#fejezet(45, "Több folyamat", [Egy idő után egy gerincvelő kevés.], c: moha)
A Python egy folyamata egyszerre egy processzormagot használ ki. Ha a program számolással tölti az idejét, második folyamat kell. Két folyamat viszont két külön memória, és a látogató következő kattintása bármelyikhez kerülhet. Az állapotnak tehát közös helyen kell lennie.

#tabla([Hol lakjon az állapot?], ([beállítás], [hol], [mikor],), (([#kod("memory")], [a folyamat memóriájában], [próbához; újraindításkor elvész],), ([#kod("disk")], [memóriában, és a #kod(".states") mappában], [egy folyamat, ez az alap],), ([#kod("redis")], [külön kiszolgálón], [több folyamat vagy több gép],),), (21.05, 53.65, 51.29,), egyben: true)

A Redisre a #kod("REFLEX_", "REDIS_", "URL") változó kapcsol át. A Reflex ilyenkor magától több folyamatot is indít: a magok számának kétszeresét és egyet, de legfeljebb nyolcat.~#hiv(33)

== Gyorsabb lesz tőle?

Nem feltétlenül. Megmértük, másodpercenként hány eseményt bír a legegyszerűbb számláló, 1, 50 és 300 nyitott füllel.

#kep("/02_ILLUSZTRACIOK/terheles.svg", 126.0mm, "45.1", [Másodpercenként feldolgozott események, Apple M2, nyolc mag, nyolc gigabájt memória. A terhelő program ugyanezen a gépen futott.])

#tabla([Esemény másodpercenként], ([hol van az állapot], [1 fül], [50 fül], [300 fül],), (([memória, egy folyamat], [4838], [9363], [8561],), ([lemez, egy folyamat], [4742], [9175], [8295],), ([Redis, egy folyamat], [1562], [3116], [2513],), ([Redis, több folyamat], [1588], [5576], [6372],),), (56.85, 20.32, 23.07, 25.77,), egyben: true)

A Redis harmadára lassította az egyfolyamatos programot, mert minden eseménynél oda és vissza kell vinni az állapotot. Több folyamattal is csak a kétharmadát érte el annak, amit egyetlen folyamat memóriából tud, miközben három-négyszer annyi memóriát foglalt.

Ez nem a Redis hibája. Ez a kérdés, amelyet előbb kell feltenni: #emph[mi a szűk keresztmetszet?] A mérésben a kezelő semmit sem csinált. Ha nálad egy esemény tíz ezredmásodpercig számol, egy folyamat százat bír, és a második folyamat valóban kettőt ér.

#kep("/02_ILLUSZTRACIOK/tobbfolyamat.svg", 126.0mm, "45.2", [Balra egy folyamat, az állapot a memóriában. Jobbra három, közös Redisszel. A látogató eseménye bármelyikhez kerülhet.])

== Mielőtt második folyamatot indítasz

#strong[Nézd meg, nem vársz-⁠e fölöslegesen.] Egy #kod("time.sleep") vagy egy szinkron adatbázishívás minden látogatót megállít. Ezt a második folyamat elrejti, nem megoldja.

#strong[Kicsinyítsd az állapotot.] Redis mellett minden bájt oda-vissza utazik.

#strong[Ellenőrizd a modulszintű változókat.] Egy listából mostantól annyi van, ahány folyamat, és mind más.

#strong[Legyen közös a titkos kulcs.] Különben a folyamatok elutasítják egymás sütijeit.

== Több gép

Ugyanaz, egy teherelosztóval. A Redis itt kötelező, a feltöltött képeknek közös tárhely kell, és a gépek órájának egyeznie kell. Élesítéskor pedig, ha a kiadás a tárolt állapot formáját is megváltoztatja, minden gépet egyszerre kell cserélni: a 0.9 és a 0.10 kiadás például nem oszthat meg állapottárolót.

#place.flush()
#biz((("45.1", [Redis nélkül egyetlen folyamat szolgálhat ki.]), ("45.2", [Ezen a gépen, üres kezelővel a Redis harmadára csökkentette az egy folyamat áteresztését.]),), (("45.3", [A legtöbb belső programnak egy folyamat elég, lemezes állapottal.]),), (("45.4", [Hol a határ nálad? Csak a saját kezelőiddel mérve derül ki.]),))

#place.flush()
#fejezet(46, "Naplózás és mérés", [Honnan tudod meg, hogy baj van? Lehetőleg ne a látogatótól.], c: moha)
== A napló

#tabla([Szintek], ([kapcsoló], [mit látsz],), (([#kod("--", "loglevel warning")], [csak a gondok, élesben ez az ésszerű],), ([#kod("--", "loglevel info")], [indulás, folyamatok],), ([#kod("--", "loglevel debug")], [minden részlet, hibakereséshez],),), (48.76, 77.24,), egyben: true)

Ha a naplót gép olvassa, a #kod("REFLEX_", "LOG_", "JSON=", "true") soronként egy JSON-t ad, idővel, szinttel, hellyel. Az Ügyelet hibajele így egyetlen kereséssel megvan.

A saját soraidhoz a Python #kod("logging") könyvtára való, ahogy a 32. fejezet hibakezelőjében. A #kod("print") élesben elvész vagy összekeveredik.

Amit #emph[ne] írj bele: jelszót, jegyet, titkos kulcsot, és azt a személyes adatot sem, amely nélkül a hiba megtalálható.

== Él-⁠e?

#kodlap([Két kérdés, két válasz.], [Az első csak azt mondja, fut a program, a második azt is, eléri-⁠e, amire szüksége van.], "", true, ((0, (("k", "$ curl -s localhost:8000/ping"), )), (0, (("", "\"pong\""), )), (0, (("k", "$ curl -s localhost:8000/_health"), )), (0, (("", "{\"status\":true,\"db\":true}"), )),))

A felügyelőprogramnak a másodikat add. A #kod("/_health") az adatbázist és a Redist is megnézi, ha be van állítva.

#kep("/03_KEPEK_RENDEREK/fotok/vezerlo.jpg", 126mm, "46.1", [Az almásfüzitői timföldgyár elhagyott vezérlőterme. A műszerek még a falon vannak, csak nem nézi őket senki. A legtöbb felügyelet így végzi, ha senkinek sem küld jelzést.], vag: 81.0mm)

== Mi lassú?

A lassúságnak négy helye lehet, és mindegyikhez más eszköz kell.

#kep("/02_ILLUSZTRACIOK/lassu.svg", 126.0mm, "46.2", [Egy kattintás ideje négy részre bontva. A mérés dönti el, melyiken érdemes dolgozni.])

#strong[A hálózat.] A böngésző fejlesztői eszközében, a WebSocket üzeneteinél. Ha az esemény és a delta között kicsi az idő, de a kattintás mégis lassú, az út hosszú, és a 28. fejezet segít.

#strong[A várakozás a zárra.] Ha ugyanaz a fül épp egy hosszú eseményt futtat, az új sorban áll. Háttérkezelő kell.

#strong[A kezelő.] Fejlesztéskor a Reflex figyelmeztet, ha valami kétszáz ezredmásodpercnél tovább fogja a hurkot. A leggyakoribb ok a sok kis lekérdezés.

#strong[A rajzolás.] Nagy lista, kulcs nélkül, vagy egyetlen óriási mező, amelynek minden változása mindent újrarajzol.

== Nyomkövetés

Ha több szolgáltatás beszél egymással, a naplósorokat nehéz összepárosítani. Az OpenTelemetry nevű szabvány erre való: egy kattintásnak azonosítót ad, és minden lépés ideje hozzá kötődik.~#hiv(15) A Reflexhez a #kod("reflex-otel") csomag tudja, két sorral bekapcsolható.

== Magadról mit küldesz?

A #kod("reflex") parancs névtelenített használati adatokat küld a fejlesztőinek: verziókat, a gép típusát, a használt elemek számát. A leírás szerint a kódodat és a látogatóid adatait nem.~#hiv(40) Ha nem kéred, a #kod("telemetry_", "enabled=", "False") sor kikapcsolja az #kod("rxconfig.py") fájlban, az Ügyeletben ez az alap.

#lepesek([Hetente öt perc], ([Nézd meg a hibák számát. Nőtt?], [Nézd meg a leglassabb kezelőt.], [Nézd meg a lemez és a memória foglaltságát.], [Próbáld ki, megérkezik-e a riasztás.],), tol: 1)

#place.flush()
#biz((("46.1", [A #kod("/_health") végpont a függőségeket is ellenőrzi, a #kod("/ping") nem.]), ("46.2", [A #kod("REFLEX_", "LOG_", "JSON") gépnek olvasható naplót ad.]), ("46.3", [A használati adatok küldése kikapcsolható.]),), (("46.4", [A legtöbb lassúság mögött lekérdezés vagy hálózati út van, ritkán a Python sebessége.]),), (("46.5", [Mennyi naplót őrizz meg? Amennyi a hibakereséshez kell, és nem többet: a napló is személyes adat lehet.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Nyolcadik rész], [A mérleg], 8, acel, ((47, [Mérések]), (48, [Honnan jött?]), (49, [Frissítés]), (50, [Mikor ne válaszd?]),))

#fejezet(47, "Mérések", [Számok, a hozzájuk tartozó gépekkel és kikötésekkel együtt.], c: acel)
Aki keretrendszert választ, sebességet kérdez. A tisztességes válasz mindig így kezdődik: #emph[melyik?] Az indulásé, a letöltésé, a kattintásé vagy a kiszolgálóé.

== Ahogy mértünk

Ugyanaz a számláló négy Python-keretrendszerben: egy szám és egy gomb. Apple M2, nyolc gigabájt memória, LibreWolf böngésző, minden szám több futás középértéke. A kattintás a gombnyomástól a szám megváltozásáig tart, egyszer hálózati késés nélkül, egyszer egy közbeiktatott programmal, amely száz ezredmásodpercet tesz az oda-vissza útra. A Reflex éles módban futott, a többi a maga ajánlott módján. A mérőprogram a #kod("06_", "PELDAK/", "meres") mappában van.

#tabla([Négy számláló], ([], [Reflex 0.12.1], [Streamlit 1.69], [NiceGUI 4.2], [Dash 4.5],), (([indulás, másodperc], [1,95], [0,38], [0,39], [0,24],), ([letöltés, kilobájt], [352], [2877], [521], [1158],), ([kattintás, ms], [6,6], [47,2], [7,6], [20,5],), ([kattintás száz ms úton], [112], [158], [111], [125],), ([memória, megabájt], [115], [88], [96], [55],),), (36.03, 24.67, 26.02, 21.88, 17.39,), egyben: true)

#kep("/02_ILLUSZTRACIOK/meresek.svg", 126.0mm, "47.1", [Ugyanaz a számláló négyféleképpen. Rövidebb sáv a jobb. A négy grafikonnak külön tengelye van.])

== Mit látunk?

#strong[Letöltésben a Reflex a legkisebb.] Lefordított program, csak az van benne, ami kell.

#strong[Kattintásban a Reflex és a NiceGUI egyforma.] Mindkettő kapcsolatot tart nyitva, és csak a változást küldi. A Streamlit minden kattintásra újrafuttatja az egész programot: itt ez negyven ezredmásodperc, nagyobb programnál több.

#strong[Lassú úton elmosódik a különbség.] Száz ezredmásodperces útnál mind a négy fölötte van. A hálózat a legnagyobb tétel, és azon egyik kiszolgálóoldali megoldás sem segít.

#strong[Indulásban a Reflex a leglassabb,] és itt a kész fordításról beszélünk. Az első fordítás ezen a gépen egy perc volt.

== Mit nem látunk?

Ez egy #emph[számláló]. Nem mutatja, milyen gyors egy ezersoros táblázat, egy grafikon vagy egy lassú lekérdezés. Nem mutatja a gép melegedését, a virtuális gépek zaját, a mobiltelefon lassú processzorát.

A Reflex készítői is közölnek méréseket.~#hiv(19) Egy sportadatokat mutató lapjuk lassú mobilhálózaton 2,1 másodperc alatt mutatta meg az első sorokat, a Streamlit-változat 15,6 alatt, viszont a Reflex tétlenül is majdnem kétszer annyi memóriát foglalt. A saját terméküket mérik, tehát érdemes elolvasni a feltételeket, amelyeket tisztességesen le is írnak. Ez a fejezetre is igaz: aki a Reflexről ír könyvet, nem semleges.

#doboz([Mérd a tiédet], [A legrosszabb mérés, amelyik a tiéd, többet mond, mint a legszebb, amelyik másé. Vedd elő a leglassabb lapodat, a leggyakoribb kattintást, és egy valódi telefont.])

== A saját méréseink helye

#tabla([Amit még mértünk ebben a könyvben], ([mi], [hol],), (([a hálózat hatása a reakcióidőre], [28\. fejezet],), ([mekkora a delta tíz, száz és ezer sornál], [23\. fejezet],), ([hány eseményt bír egy és több folyamat], [45\. fejezet],), ([melyik fejléc hiányzik élesben], [44\. fejezet],),), (90.34, 35.66,), egyben: true)

#place.flush()
#biz((("47.1", [A táblázat számai erről a gépről, ezekkel a kiadásokkal, 2026 decemberéből valók, és a mellékelt programmal megismételhetők.]),), (("47.2", [A sorrend más gépen is hasonló lesz, a számok nem.]),), (("47.3", [Mennyit számít az indulás ideje? Kiszolgálónál semmit, percenként ki-be kapcsolt gépnél sokat.]),))

#place.flush()
#fejezet(48, "Honnan jött?", [Négy év, két név, három alapozás.], c: acel)
2022 decemberében két fiatal mérnök, Nikhil Rao és Alek Petuskey a Hacker News oldalán mutatta meg, min dolgoznak: #emph[Pynecone, webalkalmazások tiszta Pythonban].~#hiv(25) Kétszáz fölötti pontszám, közel száz hozzászólás. Márciusban a Y Combinator indulói között tértek vissza, ötszázötven ponttal, és ekkor már a kritika is megfogalmazódott.~#hiv(11) Egy számlálónak minek WebSocket? Mi lesz, ha a látogató messze van? Miért kell mégis a Node.js?

Ezek a kérdések ma is jók. A könyv 28. fejezete az elsőről és a másodikról szól.

Voltak, akiket első látásra megnyert. A spanyol Brais Moure tizenöt évnyi webes és mobilos munka után a 2024-⁠es spanyol Python-konferencián mesélte el, hogyan írja azóta minden webhelyét Reflexben.~#hiv(12) Az ismertető első mondata szerint az előadás az első látásra jött szerelemről szól.

#kep("/02_ILLUSZTRACIOK/idovonal.svg", 126.0mm, "48.1", [A projekt négy éve. A nagy ugrások a felület alapjának cseréi.])

== A név

A Pynecone egyetlen betűre volt a Pinecone nevű adatbázistól. 2023 júniusában Reflex lett belőle.~#hiv(22) A név egy tulajdonságot emel ki: a felület #emph[reagál] az állapotra. A régi csomag utolsó kiadása ugyanazon a héten jelent meg, mint az új első próbája.~#hiv(23)

== Az alap

#tabla([Nagyobb kiadások], ([mikor], [kiadás], [mi változott],), (([2023\. június], [0\.1.34], [az első Reflex néven],), ([2024\. február], [0\.4], [a Chakra elemek helyett Radix],), ([2024\. szeptember], [0\.6], [új változórendszer],), ([2025\. február], [0\.7], [a számított változók megjegyzik az értéküket],), ([2025\. július], [0\.8], [Next.js helyett React Router és Vite],), ([2026\. április], [0\.9], [az események sora a kiszolgálóra kerül, az adatbázis külön kérhető],), ([2026\. október], [0\.10], [szigorúbb háttérmezők],), ([2026\. november], [0\.11], [saját eredet ellenőrzése, böngészőoldali állapot],), ([2026\. december], [0\.12], [aláírt munkamenet],),), (32.02, 14.82, 79.30,), egyben: true)

A felület alatti rész háromszor cserélődött: előbb az elemkészlet, aztán a fordító, végül a kiszolgáló. A te Python-kódod nagyrészt túlélte. Ez a módszer egyik legjobb érve: ami a fordító mögött van, kicserélhető.

A másik oldal is igaz. Négy év alatt több mint négyszáz kiadás jött ki,~#hiv(29) és szinte mindegyik nagyobb igényelt némi átírást. Aki gyorsan mozgó alapra épít, annak karbantartásra is terveznie kell.

#kep("/03_KEPEK_RENDEREK/kesz/hn.jpg", 112mm, "48.2", [A bemutatkozás a Hacker News oldalán, 2022. december 9. A cím alatt a pontszám, lejjebb az első hozzászólás, amely három sorban elmondja, hogyan működik. Az alapötlet azóta sem változott.])

== A pénz

2023 augusztusában ötmillió dollárt kaptak, a Lux Capital vezetésével.~#hiv(27) 2026 őszén újabb tizennégyet, a Standard Capital vezetésével.~#hiv(34) A cég a nyílt forrású keretrendszer mellett tárhelyet, vállalati bővítményeket és egy fejlesztőeszközt árul, amely leírásból készít programot.

Ez neked két dolgot jelent. A fejlesztés mögött teljes állású csapat van, ami jó. A cég viszont a fizetős részekből él, tehát ami ott van, az nem kerül be a szabadba, és a leírás időnként arrafelé terel.

A keretrendszer maga Apache 2.0 engedélyű: ha a cég holnap eltűnne, a kód megmaradna, és bárki folytathatná.

#place.flush()
#biz((("48.1", [Az első nyilvános bemutatás 2022. december 9-⁠én volt, a névváltás 2023 júniusában.]), ("48.2", [A felület alapja 2024-⁠ben és 2025-⁠ben cserélődött.]), ("48.3", [A legfrissebb kiadás a könyv zárásakor a 0.12.1.]),), (("48.4", [Az 1.0 közel van: több elavult rész eltávolítását már arra ígérik.]),), (("48.5", [Mikor jön az 1.0? Dátumot nem találtunk rá.]),))

#place.flush()
#fejezet(49, "Frissítés", [Kicsiket lépj, gyakran, és mindig próbával.], c: acel)
A 0.12 előtti Reflexben nincs ígéret a változatlanságra. A #kod("0.") kezdetű kiadásszám azt mondja: a középső szám változásakor eltörhet valami. És el is törik.

== A menet

#lepesek([Egy lépés egyik kiadásról a másikra], ([Olvasd el a kiadás frissítési útmutatóját. A 0.10 óta minden nagyobbhoz van.], [Futtasd a próbáidat a #emph[régi] kiadással. Ha már az is piros, ne kezdj bele.], [Emeld meg a verziót a #kod("requirements.", "txt") fájlban, egyetlen középső számmal.], [Fordítsd le, és olvasd végig a figyelmeztetéseket. Az elavult dolgok itt szólnak először.], [Futtasd a próbákat, aztán kattints végig a fő úton böngészőben.], [Élesben állítsd le az összes folyamatot, és együtt indítsd az újat.],), tol: 1)

A négyes lépés figyelmeztetései a legolcsóbbak. Ami ma #emph[deprecated], az az 1.0-⁠ban eltűnik. Ha azonnal kijavítod, sosem gyűlik össze.

== Ami a legtöbb programot érinti

#tabla([Kiadásonként a leggyakoribb javítanivaló], ([kiadás], [mi törik el], [mit tégy],), (([0\.9], [#kod("App(theme=…)")], [#kod("Radix", "Themes", "Plugin(theme=…)") az #kod("rxconfig.py") fájlban],), ([0\.9], [#kod("rx.Model"), #kod("rx.session") elavult], [sima SQLAlchemy, 33. fejezet],), ([0\.10], [mező írása az osztályon], [#kod("ClassVar"), vagy a mező alapértéke],), ([0\.11], [idegen eredetű kapcsolat], [#kod("deploy_url"), ha a felület más címen van],), ([0\.12], [minden látogató állapota elvész újraindításkor], [#kod("REFLEX_", "SECRET_", "KEY")],), ([0\.12], [az űrlapmezők #kod("id") alapján], [adj nekik #kod("name") értéket],), ([0\.12], [#kod("import httpx") nem található], [vedd föl a #kod("requirements.", "txt") fájlba],), ([0\.12], [háttérmező a felületen], [számított változó],),), (14.82, 53.53, 57.66,), egyben: true)

A teljes átállási lista az E függelékben van.

== A csendes változások

A hangos törés jó: hiba, sor, javítás. A csendes a rossz. A 0.12 például a #kod("%") műveletet és a listák összehasonlítását a Python szabályaihoz igazította. A program lefordult, csak más számot mutatott. Ezt a figyelmeztetések nem jelzik, csak a próbák, ha konkrét értéket várnak.

A könyv példái ezért minden kiadásnál újrafuttathatók. A 0.12.1 alatt íródtak, és a mellékletben lévő ellenőrző összeveti a válaszokat a nyomtatottakkal.

#kep("/02_ILLUSZTRACIOK/frissites.svg", 126.0mm, "49.1", [Két út a 0.9-⁠ről a 0.12-⁠re. Három kis lépésnél minden törésről tudod, honnan jött. Egy nagy ugrásnál mind egyszerre jön.])

== Mikor ne frissíts?

Pénteken délután. Akkor sem, ha a kiadás kétnapos: a 0.12 első két hetében két javítás jött ki utána. Biztonsági közleménynél viszont azonnal, ahogy a 42. fejezetben írtuk.

#tevhit(1, [„Ha működik, ne nyúlj hozzá.”], [Egy éve nem frissített programnál az első sürgős biztonsági javítás egyben négy nagy kiadásnyi átírás is. A kis lépés olcsóbb.])

#place.flush()
#biz((("49.1", [A 0.x kiadások középső számának változásakor lehetnek nem visszafelé illeszkedő változások.]), ("49.2", [A 0.10 óta minden ilyenhez külön frissítési útmutató készül.]),), (("49.3", [Negyedévente egy lépés elég, a biztonsági javításokat leszámítva.]),), (("49.4", [Milyen hosszú támogatást kap az 1.0? Erről még nincs közlemény.]),))

#place.flush()
#fejezet(50, "Mikor ne válaszd?", [A jó eszköz ismerete azzal ér véget, hogy tudod, mire nem való.], c: acel)
A Reflexszel sokféle dolgot meg lehet csinálni, és van, amit nem érdemes. Ezt jobb az elején tudni, mint a felénél.

== Ne, ha

#strong[A látogatók többsége messze van, és minden mozdulat számít.] Rajzolóprogram, játék, térkép. Meg lehet írni, de a végén több lesz benne a JavaScript, mint a Python.

#strong[Nagy forgalmú, tartalmas lap kell.] Hírlap, webáruház, blog. Minden nyitott fül kapcsolatot és memóriát foglal. Egy statikus laphoz ez pazarlás, a keresőknek pedig a kész HTML a jó.

#strong[Kapcsolat nélkül is működnie kell.] A Reflex-lap a kiszolgáló nélkül kép. A hegyi menedékházban, a repülőn, a pincében nem segít.

#strong[A csapat jól tud Reactban.] Akkor a Reflex réteg, amely közéd és a szerszámod közé áll.

#strong[Tízéves nyugalom kell.] Az 1.0 még nincs kint, a kiadások sűrűk. Hatósági vagy orvosi rendszerhez öregebb alapot válassz.

== Igen, ha

#strong[Belső eszköz kell, gyorsan.] Kezelőfelület, jóváhagyás, nyilvántartás, kimutatás. Tíz-kétszáz ember, ismert hálózat.

#strong[Az adat és a számolás Pythonban van.] Modell, elemzés, mérés. A Reflex a hiányzó utolsó méter.

#strong[Élő frissítés kell.] A kapcsolat úgyis ott van, a 31. fejezet néhány sora elég hozzá.

#strong[Kevesen vagytok.] Egy nyelv, egy tár, egy próbakészlet.

#kep("/02_ILLUSZTRACIOK/merleg.svg", 126.0mm, "50.1", [A döntés négy kérdésben. Nincs pontszám: egyetlen nem is elég lehet.])

== A többiek

#tabla([Rokonok és mások], ([név], [mikor inkább az],), (([Streamlit], [egy délután alatt kell kimutatás, és a lap szerkezete mindegy],), ([Dash], [grafikonok köré épül minden, és a cég már használja],), ([NiceGUI], [kis felület egy géphez, műszerhez, kevés oldallal],), ([Django, HTMX], [hagyományos webhely, sok tartalommal, kevés mozgással],), ([React vagy Vue, mögötte FastAPI], [nagy csapat, nagy forgalom, kényes felület],),), (47.95, 78.05,), egyben: true)

A kritikusok gyakori érve, hogy az ilyen keretrendszer elrejti a webet, és amikor elromlik valami, mégis érteni kell hozzá.~#hiv(3) Igazuk van. Ez a könyv ezért mutatta meg minden fejezetben, #emph[mi lett belőle]. A Reflex nem azt ígéri, hogy sosem kell a mélybe nézned. Azt ígéri, hogy ritkábban.

== Végül

Az elején ott volt a kalapács. Ráütnek, és a láb mozdul, mielőtt észrevennéd. A gerincvelő elintézi.

De az utána következő gondolat, hogy #emph[mit jelent ez, és mit tegyek vele], az már nem reflex. A keretrendszer elviszi a kattintást a függvényedig és vissza. Hogy a függvényben mi legyen, az a te dolgod marad. Így van jól.

#place.flush()
#biz((("50.1", [A Reflex-lap a kiszolgáló nélkül nem működik, és minden nyitott fül kapcsolatot tart fönn.]), ("50.2", [A kiadásszám 1.0 alatt van.]),), (("50.3", [Belső eszközökre, Python-csapatnak ma az egyik legjobb választás.]),), (("50.4", [Milyen lesz öt év múlva? Ezt egyik keretrendszerről sem tudja senki.]),))

#place.flush()
#set text(size: 10pt)
#set par(first-line-indent: 0mm, spacing: 0.8em)
#nagycim("Puskalap", [Amit naponta keresel. A 0.12.1 kiadás szerint.], jel: "A", ide: "fug-A")
#tabla([Állapot], ([mit akarsz?], [ezt írd],), (([látható mező], [#kod("nev: str = \"\"")],), ([rejtett mező], [#kod("_titok: str = \"\"")],), ([állandó, nem megy a böngészőbe], [#kod("HATAR: Class", "Var[int] = 5")],), ([következő érték], [#kod("@rx.var") és #kod("def ossz(self) -> int:")],), ([mindig újraszámolt], [#kod("@rx.", "var(cache=", "False)")],), ([másik osztály], [#kod("await self.", "get_", "state(Masik)")],), ([egyetlen értéke], [#kod("await self.", "get_", "var_", "value(Masik.", "nev)")],), ([mindent alaphelyzetbe], [#kod("self.reset()")],), ([soronkénti állapot], [#kod("sorok: dict[int, bool] = {}")],), ([mindenkinek közös], [#kod("class Fal(rx.", "Shared", "State)"), #kod("await self.", "_link_", "to(\"nev\")")],),), (48.70, 77.30,), egyben: true)

#tabla([Események], ([mit akarsz?], [ezt írd],), (([kezelő], [#kod("@rx.event")],), ([saját paraméterrel], [#kod("on_", "click=", "Lap.", "nyit(7)")],), ([közben mutasd], [#kod("yield")],), ([utána ezt is], [#kod("return Lap.", "frissit")],), ([háttérben], [#kod("@rx.", "event(background=", "True)"), #kod("async with self:")],), ([az új váltsa le a régit], [#kod("@rx.", "event(supersedes=", "True)")],), ([legfeljebb ennyit], [#kod("Lap.", "ment.", "throttle(500)")],), ([csend után], [#kod("Lap.", "keres.", "debounce(300)")],), ([más ne lássa], [#kod("Lap.", "nyit(7).", "stop_", "propagation")],),), (47.60, 78.40,), egyben: true)

#tabla([A böngészőnek szóló parancsok], ([mit akarsz?], [ezt írd],), (([másik oldal], [#kod("rx.", "redirect(\"/", "lap\")")],), ([üzenet], [#kod("rx.", "toast.", "success(\"Kész\")")],), ([letöltés], [#kod("rx.", "download(data=…, filename=\"a.", "csv\")")],), ([mező értéke], [#kod("rx.", "set_", "value(\"azonosito\", \"\")")],), ([saját JavaScript], [#kod("rx.", "call_", "script(\"…\", callback=", "Lap.", "kapott)")],),), (41.02, 84.98,), egyben: true)

#tabla([Felület], ([mit akarsz?], [ezt írd],), (([ha igen, ha nem], [#kod("rx.", "cond(Lap.", "van, a, b)")],), ([több ág], [#kod("rx.", "match(Lap.", "x, (\"a\", …), (\"b\", …), …)")],), ([lista], [#kod("rx.", "foreach(Lap.", "sorok, sor)")],), ([és, vagy, nem], [#kod("(a) & (b)"), #kod("(a) | (b)"), #kod("~a")],), ([benne van-⁠e], [#kod("Lap.", "lista.", "contains(\"x\")")],), ([hossz], [#kod("Lap.", "lista.", "length()")],), ([telefonon más], [#kod("width=[\"100%\", \"50%\"]")],), ([sötétben más], [#kod("rx.", "color_", "mode_", "cond(vilagos, sotet)")],), ([csak itt, a böngészőben], [#kod("nyitva = rx.", "client_", "state(False)")],), ([közös darab], [#kod("@rx.memo"), #kod("rx.Var[str]") paraméterekkel],),), (50.61, 75.39,), egyben: true)

#tabla([Oldalak], ([mit akarsz?], [ezt írd],), (([oldal], [#kod("app.", "add_", "page(lap, route=\"/\", title=\"…\")")],), ([nyitáskor], [#kod("on_", "load=", "Lap.", "betolt")],), ([változó a címben], [#kod("route=\"/", "eset/[szam]\"")],), ([a teljes cím], [#kod("self.", "router.", "url")],), ([nincs ilyen oldal], [#kod("app.", "add_", "page(nincs, route=\"404\")")],),), (43.68, 82.32,), egyben: true)

#tabla([Parancssor], ([mit akarsz?], [ezt írd],), (([új program], [#kod("reflex init")],), ([fejlesztés], [#kod("reflex run")],), ([éles futás], [#kod("reflex run --", "env prod")],), ([csak a kiszolgáló], [#kod("reflex run --", "backend-", "only")],), ([statikus felület], [#kod("reflex export --", "frontend-", "only")],), ([séma változása], [#kod("reflex db makemigrations"), #kod("reflex db migrate")],), ([név cseréje], [#kod("reflex rename ujnev")],),), (42.70, 83.30,), egyben: true)

#nagycim("Beállítások", [Az #kod("rxconfig.py") és a hozzá tartozó környezeti változók.], jel: "B", ide: "fug-B")
Bármelyik beállítás felülírható környezeti változóval: a név nagybetűvel, elé #kod("REFLEX_"). A #kod("redis_url") párja tehát #kod("REFLEX_", "REDIS_", "URL").

#tabla([Címek és kapuk], ([név], [alapból], [mire való],), (([#kod("frontend_port")], [3000], [a felület kapuja],), ([#kod("backend_port")], [8000], [a kiszolgáló kapuja, éles módban ugyanaz, mint a felületé],), ([#kod("backend_host")], [#kod("0.0.0.0")], [melyik hálózaton figyel. Proxy mögött #kod("127.0.0.1").],), ([#kod("api_url")], [#kod("http://", "localhost:", "8000")], [hol keresi a böngésző a kiszolgálót],), ([#kod("deploy_url")], [nincs], [a felület nyilvános címe, ha más, mint a kiszolgálóé],), ([#kod("trusted_", "proxy_", "hops")], [0], [hány saját proxy áll előtte],), ([#kod("cors_", "allowed_", "origins")], [fejlesztéskor bárki], [kik kérhetnek más címről],),), (31.37, 32.39, 62.25,), egyben: true)

#tabla([Állapot és munkamenet], ([név], [alapból], [mire való],), (([#kod("state_", "manager_", "mode")], [#kod("disk")], [hol lakjon az állapot; Redisnél magától vált],), ([#kod("redis_url")], [nincs], [több folyamathoz],), ([#kod("redis_", "token_", "expiration")], [3600], [ennyi másodperc után felejt],), ([#kod("session_", "token_", "max_", "age")], [604800], [a munkamenet leghosszabb élete],), ([#kod("state_", "explicit_", "event_", "handlers")], [nem], [csak a megjelölt metódus legyen esemény. Kapcsold be.],), ([#kod("REFLEX_", "SECRET_", "KEY")], [ideiglenes], [az aláíró kulcs. Csak környezetben.],), ([#kod("REFLEX_", "STATE_", "SIZE_", "LIMIT")], [1000], [ekkora állapot fölött figyelmeztet, kilobájtban],),), (42.79, 21.70, 61.53,), egyben: true)

#tabla([Felület és fordítás], ([név], [alapból], [mire való],), (([#kod("default_", "color_", "mode")], [#kod("system")], [világos, sötét vagy a gépé],), ([#kod("show_", "built_", "with_", "reflex")], [nincs megadva], [a sarokban lévő felirat],), ([#kod("plugins")], [üres], [téma, Tailwind, oldaltérkép],), ([#kod("frontend_path"), #kod("backend_path")], [üres], [ha nem a cím gyökerében él],), ([#kod("react_", "strict_", "mode")], [igen], [fejlesztéskor kétszer futtat, hogy a hibák kijöjjenek],),), (39.18, 23.15, 63.67,), egyben: true)

#tabla([Működés], ([név], [alapból], [mire való],), (([#kod("db_url"), #kod("async_db_url")], [nincs], [az adatbázis címe],), ([#kod("telemetry_", "enabled")], [igen], [használati adatok küldése],), ([#kod("event_", "loop_", "blocking_", "threshold")], [0,2], [ennyi másodperc megakadásnál szól fejlesztéskor],), ([#kod("transport")], [#kod("websocket")], [másik lehetőség: #kod("polling")],), ([#kod("REFLEX_", "LOG_", "JSON")], [nem], [gépnek olvasható napló],), ([#kod("GRANIAN_", "WORKERS")], [gépfüggő], [a folyamatok száma Redis mellett],),), (45.72, 19.98, 60.30,), egyben: true)

#nagycim("Hibaüzenetek", [A leggyakoribbak, a valódi szövegükkel. Mindegyik elő van idézve.], jel: "C", ide: "fug-C")
A #kod("06_", "PELDAK/", "hibak/", "hibak.", "py") mindet kiváltja. Az üzenetekben a változó neve hosszabb, mint itt.

#tabla([Fordításkor], ([az üzenet], [mit jelent], [mit tégy],), (([#kod("Var", "Type", "Error: Cannot convert Var … to bool")], [#kod("if"), #kod("and"), #kod("or") vagy #kod("not") egy változón], [#kod("rx.cond"), illetve #kod("&"), #kod("|"), #kod("~")],), ([#kod("Var", "Type", "Error: Cannot iterate over Var")], [#kod("for") egy változón], [#kod("rx.foreach")],), ([#kod("Type", "Error: object of type 'Array", "Casted", "Var' has no len()")], [#kod("len()") egy változón], [#kod(".length()")],), ([#kod("Untyped", "Var", "Error: Cannot foreach on untyped var")], [#kod("list"), típus nélkül], [#kod("list[str]"), #kod("list[Sor]")],), ([#kod("Var", "Attribute", "Error: … has no attribute 'upper'")], [a típus nem ismeri a műveletet], [nézd meg a mező típusát],), ([#kod("Type", "Error: Invalid var passed for prop Button.", "loading")], [rossz típusú tulajdonság], [az üzenet megmondja, mit vár],), ([#kod("Value", "Error: The Button does not take in an 'on_", "klikk' event trigger")], [elírt esemény], [az üzenet felsorolja a jókat],), ([#kod("Event", "Handler", "Arg", "Type", "Mismatch", "Error")], [a kezelő mást vár, mint amit az esemény hoz], [a paraméter típusa],), ([#kod("Event", "Handler", "Value", "Error: Form field mismatch")], [az űrlap mezői és a #kod("TypedDict") eltérnek], [a #kod("name") értékek],), ([#kod("Backend", "Var", "Format", "Error: Backend var … exists only on the server")], [aláhúzásos mező a felületen], [számított változó],), ([#kod("Match", "Type", "Error: Match cases should have the same return types")], [az egyik ág elem, a másik szöveg], [egyforma ágak],), ([#kod("Untyped", "Computed", "Var", "Error: Computed var 'x' must have a type annotation")], [hiányzik a #kod("-> int")], [írd oda],), ([#kod("Mixin", "Var", "Name", "Conflict", "Error")], [két mixin ugyanazt a nevet hozza], [nevezd át az egyiket],),), (57.36, 39.58, 29.06,), egyben: true)

#tabla([Futás közben], ([az üzenet], [mit jelent], [mit tégy],), (([#kod("Immutable", "State", "Error: … is read-", "only outside of the event that holds its lock")], [háttérkezelő a blokkon kívül ír], [#kod("async with self:")],), ([#kod("Set", "Undefined", "State", "Var", "Error: The state variable 'x' has not been defined")], [nem létező mezőbe írsz], [vedd föl a mezők közé],), ([#kod("Type", "Error: 'nev' is a state var of H; assigning it on the class")], [osztályon keresztül írsz], [a kezelőben #kod("self.nev")],), ([#kod("Session", "Authorization", "Error")], [más fül állapotát írod engedély nélkül], [41\. fejezet],), ([#kod("Rejected an event websocket from origin")], [a proxy elveszti a #kod("Host") fejlécet, vagy más a cím], [44\. fejezet],), ([#kod("Expected field … to receive type")], [rossz típusú érték került a mezőbe], [alakítsd át előtte],),), (60.47, 42.24, 23.29,), egyben: true)

#tabla([Hibaüzenet nélkül], ([a jelenség], [az ok], [mit tégy],), (([a gomb semmit nem csinál, a naplóban fordításkor megjelent valami], [#kod("on_", "click=", "fuggveny()"), sima függvénnyel], [#kod("on_", "click=", "Lap.", "kezelo")],), ([kérdőjel ikon a helyén], [elírt ikonnév], [a fordítás kiírja a hasonlókat],), ([a tulajdonságnak nincs hatása], [stílusnak vette, mert nem ismeri], [nézd meg a nevét],), ([a szám egyet késik], [közönséges objektum belsejét írtad], [adatosztály],),), (55.62, 38.50, 31.88,), egyben: true)

#nagycim("Szójegyzék", [A könyv szavai, és mellettük az angol, mert a leírásokban azt fogod látni.], jel: "D", ide: "fug-D")
#kell(52mm)
#tabla([Szójegyzék], ([magyarul], [angolul], [röviden],), (([adatosztály], [dataclass], [mezők egy csokorban, kevés kóddal],), ([alállapot], [substate], [másik állapotból származó állapot],), ([állapot], [state], [amit a program egy fülről tud],), ([állapotkezelő], [state manager], [ahol az állapotok laknak],), ([böngészőfül], [tab], [egy megnyitott lap],), ([bővítmény], [plugin], [beállításban bekapcsolható kiegészítés],), ([burkoló], [wrapper], [React-darab Python-osztályban],), ([címke], [tag], [a HTML egy eleme],), ([delta], [delta], [csak az, ami megváltozott],), ([elem], [component], [a felület egy darabja],), ([esemény], [event], [üzenet arról, hogy történt valami],), ([eseménykezelő], [event handler], [a függvény, amely fogadja],), ([fék], [throttle, debounce], [ritkítja az eseményeket],), ([felület], [frontend], [ami a böngészőben fut],), ([fordítás], [compile], [a Pythonból készülő JavaScript],), ([fülazonosító], [client token], [a fül neve a kiszolgálón],), ([háttérkezelő], [background event], [nem tartja a zárat],), ([háttérmező], [backend var], [nem megy a böngészőbe],), ([horog], [hook], [a React belső eseményeihez kapcsol],), ([kapu], [port], [szám, amelyen egy program figyel],), ([képernyőméret], [breakpoint], [ahol a lap elrendezést vált],), ([kiszolgáló], [backend, server], [ahol a Python fut],), ([közös állapot], [shared state], [több fül látja],), ([kulcs], [key], [a listasor állandó azonosítója],), ([lenyomat], [hash], [egyirányú rövid kivonat],), ([memó], [memo], [egyszer leírt, sokszor használt darab],), ([mixin], [mixin], [közös mezők külön példányokkal],), ([munkamenet], [session], [a böngésző és a kiszolgáló kapcsolata],), ([próba], [test], [gép által végzett ellenőrzés],), ([próbapad], [test bench], [böngésző nélküli futtató],), ([proxy], [reverse proxy], [a program előtt álló kiszolgáló],), ([számított változó], [computed var], [a többi mezőből következik],), ([süti], [cookie], [a böngésző által visszaküldött adat],), ([szín szerepe], [design token], [név, amely mögött téma szerinti szín van],), ([tulajdonság], [prop], [az elem beállítása],), ([útvonal], [route], [az oldal címe],), ([vándorlás], [migration], [a séma egy lépése],), ([változó], [var], [az állapot egy mezője a felületen],), ([zár], [lock], [egyszerre egy esemény írhat],),), (32.36, 33.72, 59.92,))

#nagycim("Átállás", [Régi leírásból mai program. Ami a neten talált példákon a leggyakrabban törik.], jel: "E", ide: "fug-E")
A Reflexről szóló cikkek nagy része a 0.4 és a 0.8 közötti kiadásokhoz készült. Ezzel a táblázattal a legtöbbjük lefordítható.

#tabla([Régi alak, mai alak], ([régen], [ma],), (([#kod("import pynecone as pc")], [#kod("import reflex as rx")],), ([#kod("class App(rx.", "Base)")], [adatosztály, vagy pydantic modell],), ([#kod("rx.", "chakra.", "button")], [#kod("rx.button"), Radix elem],), ([#kod("State.set_nev"), magától készült], [saját #kod("@rx.event") kezelő],), ([#kod("rx.background")], [#kod("@rx.", "event(background=", "True)")],), ([#kod("rx.cached_var")], [#kod("@rx.var"), alapból megjegyzi],), ([#kod("app.", "api.", "add_", "api_", "route(…)")], [#kod("rx.", "App(api_", "transformer=…)")],), ([#kod("self.", "router.", "page.", "params")], [#kod("self.", "router.", "url.", "query_", "parameters")],), ([#kod("rx.", "App(theme=", "rx.", "theme(…))")], [#kod("Radix", "Themes", "Plugin(theme=…)")],), ([#kod("rx.Model"), #kod("rx.session()")], [SQLAlchemy, 33. fejezet],), ([#kod("rx.", "_x.", "client_", "state")], [#kod("rx.", "client_", "state")],), ([#kod("id=\"email\"") az űrlapban], [#kod("name=\"email\"")],),), (58.87, 67.13,), egyben: true)

#tabla([0\.9 és 0.10 között], ([változás], [teendő],), (([az állapottároló formája más], [minden kiszolgálót egyszerre cserélj],), ([az osztályon írt mező kivétel], [#kod("ClassVar"), vagy alapérték a leírásban],), ([a változtatható alapérték másolódik], [aki megosztott listára számított, tegye modulszintre],),), (54.08, 71.92,), egyben: true)

#tabla([0\.10 és 0.11 között], ([változás], [teendő],), (([élesben csak a saját cím csatlakozhat], [#kod("deploy_url"), ha a felület máshol van],), ([a #kod("cors_", "allowed_", "origins") alapja szűkült], [sorold föl, akit engedsz],), ([a kezelő értéket is adhat vissza a böngészőnek], [a véletlen #kod("return") értéket vedd ki],),), (69.18, 56.82,), egyben: true)

#tabla([0\.11 és 0.12 között], ([változás], [teendő],), (([aláírt munkamenet], [#kod("REFLEX_", "SECRET_", "KEY"), és a proxyn a #kod("/_reflex/") út],), ([más fül állapotának írása], [#kod("session_", "token=", "Session", "Token.", "SYSTEM")],), ([háttérmező a felületen kivétel], [számított változó],), ([az űrlap csak a #kod("name") értéket nézi], [adj nevet minden mezőnek],), ([a jelölőnégyzet #kod("\"on\"") értéket küld], [ne #kod("True") értékkel hasonlítsd],), ([#kod("httpx") helyett #kod("httpx2") jön vele], [vedd föl külön, vagy válts],), ([a #kod("%") és a lista-összehasonlítás a Pythont követi], [nézd át, hol számítottál a régire],), ([az #kod("rx.html") és az #kod("rx.markdown") szűr], [ha saját programot tettél bele, máshogy kell],),), (63.00, 63.00,), egyben: true)

#nagycim("Feladatok", [Tizenhat feladat a fejezetek sorrendjében. A megoldások alattuk állnak, és mindegyik lefutott. A tiéd lehet más és ugyanolyan jó.], jel: "F", ide: "fug-F")
#strong[1\.] #emph[(3)] Írj számlálót, amely nullánál lejjebb nem megy.

#strong[2\.] #emph[(5)] Miért rossz ez: #kod("rx.", "text(\"Sok\" if Lap.", "n > 10 else \"Kevés\")")? Javítsd ki.

#strong[3\.] #emph[(12)] Mutasd meg egy eset állapotát három külön színű jelvénnyel, és egy negyedikkel arra, amit nem ismersz.

#strong[4\.] #emph[(13)] Rajzolj sorszámozott listát, egytől kezdve, és írj a végére annyit: #emph[összesen ennyi].

#strong[5\.] #emph[(15)] Írj űrlapot, amely nem fogad el háromnál rövidebb nevet, és megmondja, miért.

#strong[6\.] #emph[(19)] Írd ki tizedesvesszővel egy ár bruttó összegét, kiszolgáló nélkül.

#strong[7\.] #emph[(20)] Egy kosárban név szerint vannak a darabszámok. Számold ki az összes darabot úgy, hogy sehol ne kelljen külön frissíteni.

#strong[8\.] #emph[(21)] Lapozz ötszáz sort tízesével úgy, hogy a böngészőbe egyszerre csak tíz jusson.

#strong[9\.] #emph[(23)] Egy eseménykezelő ezer sorból egynek a nevét írja át. Csökkentsd a delta méretét.

#strong[10\.] #emph[(26)] Írj mentést, amely azonnal kiírja: #emph[mentem], és a végén: #emph[kész].

#strong[11\.] #emph[(27)] Írj visszaszámlálót tíztől nulláig, amelyet közben meg lehet állítani.

#strong[12\.] #emph[(28)] Írj #emph[mutasd a jelszót] gombot, amelyről a kiszolgáló nem értesül.

#strong[13\.] #emph[(31)] Két fül közösen szavaz. Mindkettőn azonnal látsszon az állás.

#strong[14\.] #emph[(39)] Van egy kezelőd, amely töröl egy bejegyzést a száma alapján. Mit kell megnéznie, mielőtt töröl?

#strong[15\.] #emph[(42)] Belépés után a program a #kod("tovabb") paraméterben kapott címre küld. Írd meg az ellenőrzést.

#strong[16\.] #emph[(43)] Írj próbát az első feladathoz.

== Megoldások

#kodlap([1\. és 16.], [A számláló és a próbája. A gomb letiltása is jó, de a kezelő akkor is ellenőrizzen.], "", false, ((0, (("k", "class "), ("t", "Szam"), ("", "(rx.State):"), )), (4, (("", "    n: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "le"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".n = "), ("t", "max"), ("", "("), ("n", "0"), ("", ", "), ("t", "self"), ("", ".n - "), ("n", "1"), ("", ")"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "fel"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".n += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("k", "def "), ("f", "test_nem_megy_nulla_ala"), ("", "():"), )), (4, (("", "    ful = Ful(csendes="), ("n", "True"), ("", ")"), )), (4, (("", "    ful(Szam.fel, Szam.le, Szam.le)"), )), (4, (("k", "    assert "), ("", "ful.latja(Szam.n) == "), ("n", "0"), )), (0, ()), (0, ()), (0, (("", "test_nem_megy_nulla_ala()"), )),), repl: true)

#kodlap([2\.], [Az #kod("if") fordításkor fut, a változónak akkor még nincs értéke. A döntést a böngészőnek kell átadni.], "", false, ((0, (("", "rx.text(rx.cond(Szam.n > "), ("n", "10"), ("", ", "), ("s", "\"Sok\""), ("", ", "), ("s", "\"Kevés\""), ("", "))"), )), (0, (("v", "▸ jsx(RadixThemesText,{as:\"p\"},((Szam.n > 10) ? \"Sok\" : \"Kevés\"))"), )),), repl: true)

#kodlap([3\.], [Az utolsó tag az, amit nem ismerünk. A felirat is ott van, a szín csak segít.], "", false, ((0, (("k", "class "), ("t", "Eset"), ("", "(rx.State):"), )), (4, (("", "    allapot: "), ("t", "str "), ("", "= "), ("s", "\"uj\""), )), (4, (("", "    nevek: "), ("t", "list"), ("", "["), ("t", "str"), ("", "] = []"), )), (0, ()), (0, ()), (0, (("", "rx.match("), )), (4, (("", "    Eset.allapot,"), )), (4, (("", "    ("), ("s", "\"uj\""), ("", ", rx.badge("), ("s", "\"Új\""), ("", ", color_scheme="), ("s", "\"ruby\""), ("", ")),"), )), (4, (("", "    ("), ("s", "\"folyamatban\""), ("", ", rx.badge("), ("s", "\"Folyamatban\""), ("", ", color_scheme="), ("s", "\"amber\""), ("", ")),"), )), (4, (("", "    ("), ("s", "\"kesz\""), ("", ", rx.badge("), ("s", "\"Kész\""), ("", ", color_scheme="), ("s", "\"grass\""), ("", ")),"), )), (4, (("", "    rx.badge(Eset.allapot, color_scheme="), ("s", "\"gray\""), ("", "),"), )), (0, (("", ")"), )), (0, (("v", "▸ jsx(Fragment,{},(() => {"), )), (0, (("v", "▸   switch (JSON.stringify(Eset.allapot)) {"), )), (0, (("v", "▸     case JSON.stringify(\"uj\"):"), )), (0, (("v", "▸       return jsx(RadixThemesBadge,{color:\"ruby\"},\"Új\");"), )), (0, (("v", "▸       break;"), )), (0, (("v", "▸     case JSON.stringify(\"folyamatban\"):"), )), (0, (("v", "▸       return jsx(RadixThemesBadge,{color:\"amber\"},\"Folyamatban\");"), )), (0, (("v", "▸       break;"), )), (0, (("v", "▸     case JSON.stringify(\"kesz\"):"), )), (0, (("v", "▸       return jsx(RadixThemesBadge,{color:\"grass\"},\"Kész\");"), )), (0, (("v", "▸       break;"), )), (0, (("v", "▸     default:"), )), (0, (("v", "▸       return jsx(RadixThemesBadge,{color:\"gray\"},Eset.allapot);"), )), (0, (("v", "▸       break;"), )), (0, (("v", "▸   }"), )), (0, (("v", "▸ })())"), )),), repl: true)

#kodlap([4\.], [A sorszám nullától indul, ezért kell a plusz egy.], "", false, ((0, (("", "rx.vstack("), )), (4, (("", "    rx.foreach(Eset.nevek, "), ("k", "lambda "), ("", "n, i: rx.text(i + "), ("n", "1"), ("", ", "), ("s", "\". \""), ("", ", n)),"), )), (4, (("", "    rx.text("), ("s", "\"összesen \""), ("", ", Eset.nevek.length()),"), )), (0, (("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"column\","), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "Array."), ("v", ""), ("v", "prototype."), ("v", ""), ("v", "map."), ("v", ""), ("v", "call("), ("v", ""), ("v", "Eset."), ("v", ""), ("v", "nevek ?? [],"), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "n,"), ("v", ""), ("v", "i)=>("), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\","), ("v", ""), ("v", "key:i},"), ("v", ""), ("v", "("), ("v", ""), ("v", "i + 1),"), ("v", ""), ("v", "\". \","), ("v", ""), ("v", "n)))),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesText,"), ("v", ""), ("v", "{as:\"p\"},"), ("v", ""), ("v", "\"összesen \","), ("v", ""), ("v", "Eset."), ("v", ""), ("v", "nevek."), ("v", ""), ("v", "length))"), )),), repl: true)

#kodlap([5\.], [A hibát mező őrzi. A böngésző #kod("min_length") ellenőrzése mellé ez akkor is kell.], "", false, ((0, (("k", "class "), ("t", "Nev"), ("", "(rx.State):"), )), (4, (("", "    hiba: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "kuld"), ("", "("), ("t", "self"), ("", ", lap: "), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "str"), ("", "]):"), )), (8, (("", "        rovid = "), ("t", "len"), ("", "(lap.get("), ("s", "\"nev\""), ("", ", "), ("s", "\"\""), ("", ").strip()) < "), ("n", "3"), )), (8, (("t", "        self"), ("", ".hiba = "), ("s", "\"Legalább három betű kell.\" "), ("k", "if "), ("", "rovid "), ("k", "else "), ("s", "\"\""), )), (0, ()), (0, ()), (0, (("", "Ful()(Nev.kuld({"), ("s", "\"nev\""), ("", ": "), ("s", "\" B \""), ("", "}))"), )), (0, (("v", "▸ delta: Nev {\"hiba\": \"Legalább három betű kell.\"}"), )),), repl: true)

#kodlap([6\.], [A böngésző saját formázója tudja a magyar írásmódot.], "", false, ((0, (("k", "class "), ("t", "Ar"), ("", "(rx.State):"), )), (4, (("", "    netto: "), ("t", "int "), ("", "= "), ("n", "1500"), )), (0, ()), (0, ()), (0, (("", "rx.Var("), ("s", "f\"new Intl.NumberFormat('hu-HU', "), ("n", "{{"), ("s", "maximumFractionDigits: 1"), ("n", "}}"), ("s", ").format({"), ("", "Ar.netto * "), ("n", "1.27"), ("s", "!s})\""), ("", ").to("), ("t", "str"), ("", ")"), )), (0, (("v", "▸ new Intl.NumberFormat('hu-HU', {maximumFractionDigits: 1}).format((Ar.netto * 1.27))"), )),), repl: true)

#kodlap([7\.], [Számított változó. A Reflex tudja, hogy a #kod("kosar") mezőtől függ.], "", false, ((0, (("k", "class "), ("t", "Kosar"), ("", "(rx.State):"), )), (4, (("", "    kosar: "), ("t", "dict"), ("", "["), ("t", "str"), ("", ", "), ("t", "int"), ("", "] = {}"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "ossz"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "int"), ("", ":"), )), (8, (("k", "        return "), ("t", "sum"), ("", "("), ("t", "self"), ("", ".kosar.values())"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "tesz"), ("", "("), ("t", "self"), ("", ", mit: "), ("t", "str"), ("", "):"), )), (8, (("t", "        self"), ("", ".kosar[mit] = "), ("t", "self"), ("", ".kosar.get(mit, "), ("n", "0"), ("", ") + "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Kosar.tesz("), ("s", "\"izzó\""), ("", "), Kosar.tesz("), ("s", "\"izzó\""), ("", "), Kosar.tesz("), ("s", "\"zár\""), ("", "))"), )), (0, (("v", "▸ delta: Kosar {\"kosar\": {\"izzó\": 1}, \"ossz\": 1}"), )), (0, (("v", "▸ delta: Kosar {\"kosar\": {\"izzó\": 2}, \"ossz\": 2}"), )), (0, (("v", "▸ delta: Kosar {\"kosar\": {\"izzó\": 2, \"zár\": 1}, \"ossz\": 3}"), )),), repl: true)

#kodlap([8\.], [A teljes lista aláhúzás mögött, a szelet számított változóban.], "", false, ((0, (("k", "class "), ("t", "Lapok"), ("", "(rx.State):"), )), (4, (("", "    _mind: "), ("t", "list"), ("", "["), ("t", "int"), ("", "] = "), ("t", "list"), ("", "("), ("t", "range"), ("", "("), ("n", "500"), ("", "))"), )), (4, (("", "    lap: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".var"), )), (4, (("k", "    def "), ("f", "latszik"), ("", "("), ("t", "self"), ("", ") -> "), ("t", "list"), ("", "["), ("t", "int"), ("", "]:"), )), (8, (("k", "        return "), ("t", "self"), ("", "._mind["), ("t", "self"), ("", ".lap * "), ("n", "10 "), ("", ": "), ("t", "self"), ("", ".lap * "), ("n", "10 "), ("", "+ "), ("n", "10"), ("", "]"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "tovabb"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".lap = "), ("t", "min"), ("", "("), ("t", "self"), ("", ".lap + "), ("n", "1"), ("", ", ("), ("t", "len"), ("", "("), ("t", "self"), ("", "._mind) - "), ("n", "1"), ("", ") // "), ("n", "10"), ("", ")"), )), (0, ()), (0, ()), (0, (("", "Ful()(Lapok.tovabb)"), )), (0, (("v", "▸ delta: Lapok {\"lap\": 1, \"latszik\": [10, 11, 12, 13, 14, 15, 16, 17, 18, 19]}"), )),), repl: true)

#strong[9\.] Három jó út van: a nevek külön szótárba, lapozás, vagy a teljes lista rejtett mezőbe. Az első akkor jó, ha minden sornak látszania kell.

#kodlap([10\.], [A #kod("yield") a kezelő közepén küld.], "", false, ((0, (("k", "class "), ("t", "Ment"), ("", "(rx.State):"), )), (4, (("", "    uzenet: "), ("t", "str "), ("", "= "), ("s", "\"\""), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "ment"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".uzenet = "), ("s", "\"mentem\""), )), (8, (("k", "        yield"), )), (8, (("t", "        self"), ("", ".uzenet = "), ("s", "\"kész\""), )), (0, ()), (0, ()), (0, (("", "Ful()(Ment.ment)"), )), (0, (("v", "▸ delta: Ment {\"uzenet\": \"mentem\"}"), )), (0, (("v", "▸ delta: Ment {\"uzenet\": \"kész\"}"), )),), repl: true)

#kodlap([11\.], [Minden körben friss állapotot nézünk, ezért a megállítás a következő másodpercben hat.], "", false, ((0, (("k", "import "), ("", "asyncio"), )), (0, ()), (0, ()), (0, (("k", "class "), ("t", "Ora"), ("", "(rx.State):"), )), (4, (("", "    n: "), ("t", "int "), ("", "= "), ("n", "0"), )), (4, (("", "    megy: "), ("t", "bool "), ("", "= "), ("n", "False"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event(background="), ("n", "True"), ("", ")"), )), (4, (("k", "    async def "), ("f", "indul"), ("", "("), ("t", "self"), ("", ", mp: "), ("t", "float "), ("", "= "), ("n", "1.0"), ("", "):"), )), (8, (("k", "        async with "), ("t", "self"), ("", ":"), )), (12, (("k", "            if "), ("t", "self"), ("", ".megy:"), )), (16, (("k", "                return"), )), (12, (("t", "            self"), ("", ".n, "), ("t", "self"), ("", ".megy = "), ("n", "10"), ("", ", "), ("n", "True"), )), (8, (("k", "        while "), ("n", "True"), ("", ":"), )), (12, (("k", "            await "), ("", "asyncio.sleep(mp)"), )), (12, (("k", "            async with "), ("t", "self"), ("", ":"), )), (16, (("k", "                if "), ("t", "self"), ("", ".megy:"), )), (20, (("t", "                    self"), ("", ".n -= "), ("n", "1"), )), (20, (("t", "                    self"), ("", ".megy = "), ("t", "self"), ("", ".n > "), ("n", "0"), )), (16, (("k", "                if not "), ("t", "self"), ("", ".megy:"), )), (20, (("k", "                    return"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    def "), ("f", "allj"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("t", "        self"), ("", ".megy = "), ("n", "False"), )), (0, ()), (0, ()), (0, (("", "ful = Ful()"), )), (0, (("", "ful(Ora.indul("), ("n", "0.04"), ("", "))"), )), (0, (("", "ful.varj("), ("n", "0.1"), ("", ")"), )), (0, (("", "ful(Ora.allj)"), )), (0, (("", "ful.varj("), ("n", "0.1"), ("", ")"), )), (0, (("v", "▸ delta: Ora {\"n\": 10, \"megy\": true}"), )), (0, (("v", "▸ delta: Ora {\"n\": 9, \"megy\": true}"), )), (0, (("v", "▸ delta: Ora {\"n\": 8, \"megy\": true}"), )), (0, (("v", "▸ delta: Ora {\"megy\": false}"), )),), repl: true)

#kodlap([12\.], [Böngészőoldali állapot. A kattintásból nem lesz esemény.], "", false, ((0, (("", "latszik = rx.client_state("), ("n", "False"), ("", ")"), )), (0, ()), (0, (("", "rx.hstack("), )), (4, (("", "    rx.input(name="), ("s", "\"jelszo\""), ("", ", "), ("t", "type"), ("", "=rx.cond(latszik.value, "), ("s", "\"text\""), ("", ", "), ("s", "\"password\""), ("", ")),"), )), (4, (("", "    rx.button("), ("s", "\"Mutasd\""), ("", ", "), ("t", "type"), ("", "="), ("s", "\"button\""), ("", ", on_click=latszik.set("), ("k", "lambda "), ("", "x: ~x)),"), )), (0, (("", ")"), )), (0, (("v", "▸ jsx("), ("v", ""), ("v", "RadixThemesFlex,"), ("v", ""), ("v", "{align:\"start\","), ("v", ""), ("v", "className:\"rx-Stack\","), ("v", ""), ("v", "direction:\"row\","), ("v", ""), ("v", "gap:\"3\"},"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesTextField."), ("v", ""), ("v", "Root,"), ("v", ""), ("v", "{css:("), ("v", ""), ("v", "{ [\"&:where("), ("v", ""), ("v", ":has("), ("v", ""), ("v", "> input:is("), ("v", ""), ("v", "[hidden], [type=hidden i])))\"] : ("), ("v", ""), ("v", "{ [\"display\"] : \"none\" }) }),"), ("v", ""), ("v", "name:\"jelszo\","), ("v", ""), ("v", "type:("), ("v", ""), ("v", "cs$0RxClientState ? \"text\" : \"password\")},"), ("v", ""), ("v", "),"), ("v", ""), ("v", "jsx("), ("v", ""), ("v", "RadixThemesButton,"), ("v", ""), ("v", "{onClick:("), ("v", ""), ("v", "(_e) => ("), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "."), ("v", ""), ("v", "."), ("v", ""), ("v", "."), ("v", ""), ("v", "args) => ("), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", ") => ("), ("v", ""), ("v", "cs$0RxClientStateSet("), ("v", ""), ("v", "("), ("v", ""), ("v", "("), ("v", ""), ("v", "prev0RxClientStateArg) => !("), ("v", ""), ("v", "prev0RxClientStateArg)))))("), ("v", ""), ("v", "("), ("v", ""), ("v", "{ [\"button\"] : _e?."), ("v", ""), ("v", "[\"button\"], [\"buttons\"] : _e?."), ("v", ""), ("v", "[\"buttons\"], [\"client_x\"] : _e?."), ("v", ""), ("v", "[\"clientX\"], [\"client_y\"] : _e?."), ("v", ""), ("v", "[\"clientY\"], [\"alt_key\"] : _e?."), ("v", ""), ("v", "[\"altKey\"], [\"ctrl_key\"] : _e?."), ("v", ""), ("v", "[\"ctrlKey\"], [\"meta_key\"] : _e?."), ("v", ""), ("v", "[\"metaKey\"], [\"shift_key\"] : _e?."), ("v", ""), ("v", "[\"shiftKey\"], [\"detail\"] : _e?."), ("v", ""), ("v", "[\"detail\"] }), ."), ("v", ""), ("v", "."), ("v", ""), ("v", "."), ("v", ""), ("v", "args)))(_e))),"), ("v", ""), ("v", "type:\"button\"},"), ("v", ""), ("v", "\"Mutasd\"))"), )),), repl: true)

#kodlap([13\.], [Közös állapot. A #kod("_link_to") után a fül minden szavazatról értesül.], "", false, ((0, (("k", "class "), ("t", "Szavazas"), ("", "(rx.SharedState):"), )), (4, (("", "    igen: "), ("t", "int "), ("", "= "), ("n", "0"), )), (0, ()), (4, (("a", "    @rx"), ("", ".event"), )), (4, (("k", "    async def "), ("f", "szavaz"), ("", "("), ("t", "self"), ("", "):"), )), (8, (("", "        kozos = "), ("t", "self "), ("k", "if "), ("t", "self"), ("", "._linked_to "), ("k", "else await "), ("t", "self"), ("", "._link_to("), ("s", "\"lift\""), ("", ")"), )), (8, (("", "        kozos.igen += "), ("n", "1"), )), (0, ()), (0, ()), (0, (("", "egyik, masik = Ful(nev="), ("s", "\"egyik\""), ("", "), Ful(nev="), ("s", "\"másik\""), ("", ")"), )), (0, (("", "egyik(Szavazas.szavaz)"), )), (0, (("", "masik(Szavazas.szavaz)"), )), (0, (("v", "▸ [egyik] delta: Szavazas {\"igen\": 1}"), )), (0, (("v", "▸ [másik] delta: Szavazas {\"igen\": 2}"), )), (0, (("v", "▸ [egyik] delta: Szavazas {\"igen\": 2}"), )),), repl: true)

#strong[14\.] Három dolgot. Be van-⁠e lépve, az adatbázis szerint. Az övé-⁠e a bejegyzés, vagy van-⁠e joga máséhoz. Létezik-⁠e még. Ha az első kettő közül bármelyik nem, ugyanazt a választ adja, mint amikor nem létezik, így a számokat sem lehet végigpróbálgatni.

#kodlap([15\.], [Csak saját útvonal jó, rejtett jelek nélkül. Minden más helyett a kezdőlap.], "", false, ((0, (("k", "def "), ("f", "hova"), ("", "(tovabb: "), ("t", "str"), ("", ") -> "), ("t", "str"), ("", ":"), )), (4, (("", "    jo_eleje = tovabb.startswith("), ("s", "\"/\""), ("", ") "), ("k", "and not "), ("", "tovabb.startswith("), ("s", "\"//\""), ("", ")"), )), (4, (("", "    tiszta = "), ("s", "\""), ("n", "\\\\"), ("s", "\" "), ("k", "not in "), ("", "tovabb "), ("k", "and "), ("", "tovabb.isprintable()"), )), (4, (("k", "    return "), ("", "tovabb "), ("k", "if "), ("", "jo_eleje "), ("k", "and "), ("", "tiszta "), ("k", "else "), ("s", "\"/\""), )), (0, ()), (0, ()), (0, (("", "[hova(t) "), ("k", "for "), ("", "t "), ("k", "in "), ("", "("), ("s", "\"/eset/7\""), ("", ", "), ("s", "\"//mas.example\""), ("", ", "), ("s", "\"/"), ("n", "\\t"), ("s", "/mas.example\""), ("", ", "), ("s", "\"javascript:alert(1)\""), ("", ")]"), )), (0, (("v", "▸ ['/eset/7', '/', '/', '/']"), )),), repl: true)

#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "G", ide: "fug-G")
#block(above: 7mm, below: 3mm, sticky: true, fill: ideg, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Biztos])
#regi([1.1], [A Reflex a felületet leíró Python-függvényekből React-kódot készít, az eseménykezelőket Pythonban, a kiszolgálón futtatja.], ide: "tet-1")
#regi([1.2], [Minden böngészőfülnek saját állapota van.], ide: "tet-1")
#regi([1.3], [A kiszolgáló a megváltozott változókat küldi vissza.], ide: "tet-1")
#regi([2.1], [Python 3.11 kell hozzá, Node.js nem.], ide: "tet-2")
#regi([2.2], [Az első indítás perceket vesz igénybe és több mint száz megabájtot tölt le.], ide: "tet-2")
#regi([2.3], [Alapbeállítással a kiszolgáló minden hálózati csatolón figyel.], ide: "tet-2")
#regi([3.1], [Az állapot osztály, a mezői típussal és alapértékkel állnak, a metódusai eseménykezelők.], ide: "tet-3")
#regi([3.2], [A választó és a beviteli mező szöveget küld.], ide: "tet-3")
#regi([3.3], [Az oldal újratöltése nem törli az állapotot.], ide: "tet-3")
#regi([4.1], [Az oldalfüggvényekből JavaScript készül, az eseménykezelők törzse a kiszolgálón marad.], ide: "tet-4")
#regi([4.2], [A látható mezők kezdőértéke a letöltött csomagban van.], ide: "tet-4")
#regi([4.3], [A kiszolgáló címe és kapuja fordításkor kerül a csomagba.], ide: "tet-4")
#regi([5.1], [Az oldalfüggvény fordításkor fut, egyszer.], ide: "tet-5")
#regi([5.2], [Az eseménykezelő futáskor, minden eseménynél.], ide: "tet-5")
#regi([5.3], [Az állapot változóján nem működik az #kod("if"), a #kod("not"), a #kod("len"), az #kod("in") és a #kod("for"), a Reflex ezekre hibát ad.], ide: "tet-5")
#regi([6.1], [Egy kattintás egy üzenet oda és legalább egy vissza.], ide: "tet-6")
#regi([6.2], [A vissza irányban csak a megváltozott mezők mennek, HTML soha.], ide: "tet-6")
#regi([6.3], [Egy fül eseményeit a kiszolgáló sorban dolgozza föl.], ide: "tet-6")
#regi([6.4], [A nem látható fül nem nyit kapcsolatot.], ide: "tet-6")
#regi([7.1], [Az Ügyelet adatrétege nem hivatkozik a Reflexre, csak a kapcsolat címét kéri tőle.], ide: "tet-7")
#regi([7.2], [A program próbákkal és böngészőben is ki van próbálva.], ide: "tet-7")
#regi([8.1], [A gyerekek névtelen, a tulajdonságok névvel adott paraméterek.], ide: "tet-8")
#regi([8.2], [Amit az elem nem ismer, abból stílus lesz, figyelmeztetés nélkül.], ide: "tet-8")
#regi([8.3], [A rossz értékre hibát ad.], ide: "tet-8")
#regi([9.1], [A #kod("spacing") fokozatot vár, a #kod("gap"), a #kod("margin") és a #kod("padding") CSS-értéket.], ide: "tet-9")
#regi([9.2], [A Radix rövid margónevei (#kod("mb"), #kod("mt")) a Reflexben hatástalanok, hibaüzenet nélkül.], ide: "tet-9")
#regi([10.1], [A stílus névvel adott paraméter, szótár, alkalmazásszintű szótár vagy CSS-fájl lehet.], ide: "tet-10")
#regi([10.2], [Az elemen megadott erősebb a közösnél.], ide: "tet-10")
#regi([10.3], [Az #kod("rx.color") a sötét módot is követi.], ide: "tet-10")
#regi([11.1], [A témát a #kod("Radix", "Themes", "Plugin") kapja, az #kod("rx.", "App(theme=…)") a 0.9 óta elavult.], ide: "tet-11")
#regi([11.2], [A mód alapból a rendszert követi, és a választás a böngészőben marad.], ide: "tet-11")
#regi([12.1], [A #kod("cond") és a #kod("match") a böngészőben dönt, és minden ágat elküld.], ide: "tet-12")
#regi([12.2], [Az üres szöveg, a nulla és az üres lista hamis, mint a Pythonban.], ide: "tet-12")
#regi([12.3], [A logikai jelek #kod("&"), #kod("|"), #kod("~"), zárójellel.], ide: "tet-12")
#regi([13.1], [Az #kod("rx.foreach") függvénye fordításkor egyszer fut, az eleme változó.], ide: "tet-13")
#regi([13.2], [A listának pontos típus kell.], ide: "tet-13")
#regi([13.3], [A #kod("key") tartja össze a sort és a benne lévő félkész bevitelt.], ide: "tet-13")
#regi([14.1], [A stíluslista öt töréspontot ismer, 0, 30, 48, 62 és 80 em szélességnél.], ide: "tet-14")
#regi([14.2], [A rejtett elem is letöltődik.], ide: "tet-14")
#regi([15.1], [A #kod("name") tulajdonsággal ellátott mezők a küldéskor egy szótárban érkeznek.], ide: "tet-15")
#regi([15.2], [A #kod("TypedDict") és az űrlap eltérése fordítási hiba.], ide: "tet-15")
#regi([15.3], [Az értékhez kötött szövegmező magától késleltetve küld.], ide: "tet-15")
#regi([16.1], [A csomagoláshoz egy osztály kell #kod("library") és #kod("tag") mezővel.], ide: "tet-16")
#regi([16.2], [A böngészőre támaszkodó darab őse a #kod("No", "SSRComponent").], ide: "tet-16")
#regi([16.3], [Az #kod("on_mount") a burkoló komponens horga, a belső elem kulcsa nem indítja újra.], ide: "tet-16")
#regi([17.1], [Az elem függvény, ezért a sajátod is az lehet.], ide: "tet-17")
#regi([17.2], [Az #kod("rx.memo") egyszer kerül a letöltött programba, és csak a paraméterei változásakor rajzolódik újra.], ide: "tet-17")
#regi([17.3], [A paraméterei változók.], ide: "tet-17")
#regi([18.1], [Az állapot böngészőfülenként külön példány.], ide: "tet-18")
#regi([18.2], [A változtatható alapértéket minden fül saját másolatban kapja.], ide: "tet-18")
#regi([18.3], [A rossz típusú értékadás figyelmeztetés, nem hiba.], ide: "tet-18")
#regi([18.4], [A #kod("ClassVar") nem jut a böngészőbe.], ide: "tet-18")
#regi([19.1], [A változókon végzett műveletből JavaScript lesz, és a böngésző számolja ki.], ide: "tet-19")
#regi([19.2], [A 0.12 óta az osztás, a maradék és az összehasonlítás a Python szabályait követi.], ide: "tet-19")
#regi([19.3], [A típushibák egy része fordításkor kiderül.], ide: "tet-19")
#regi([20.1], [A számított változó a függőségei változásakor számolódik újra, és a deltával megy.], ide: "tet-20")
#regi([20.2], [A függőségeket a Reflex a bájtkódból olvassa ki.], ide: "tet-20")
#regi([20.3], [Külső adat változását nem veszi észre, a #kod("cache=False") minden eseménynél futtat.], ide: "tet-20")
#regi([21.1], [Az aláhúzással kezdődő mező tartalma nem jut a böngészőbe.], ide: "tet-21")
#regi([21.2], [A látható mező kezdőértéke és minden változása igen, akkor is, ha egyik oldal sem mutatja.], ide: "tet-21")
#regi([21.3], [A háttérmezőt a felületen használni fordítási hiba.], ide: "tet-21")
#regi([22.1], [A #kod("get_state") ugyanannak a fülnek a másik állapotát adja, és amit azon írsz, az is elküldődik.], ide: "tet-22")
#regi([22.2], [Az öröklés közös mezőt jelent, a mixin külön példányt.], ide: "tet-22")
#regi([23.1], [A megváltozott mező egészben megy át, egy ezer soros lista egyetlen betű miatt is.], ide: "tet-23")
#regi([23.2], [A listák, szótárak, adatosztályok belső változását a Reflex követi, a közönséges osztályokét nem.], ide: "tet-23")
#regi([23.3], [Az azonos értékű írás is küldéssel jár.], ide: "tet-23")
#regi([24.1], [A #kod("Component", "State") minden #kod("create") hívásnál külön állapotosztályt készít, fordításkor.], ide: "tet-24")
#regi([24.2], [Változó hosszúságú listában minden sor ugyanazt az állapotot kapja.], ide: "tet-24")
#regi([25.1], [Az eseményhez a kezelő neve és a paraméterei tartoznak.], ide: "tet-25")
#regi([25.2], [A saját paraméterek elöl, az esemény adata utánuk.], ide: "tet-25")
#regi([25.3], [A típuseltérést a Reflex fordításkor jelzi.], ide: "tet-25")
#regi([25.4], [Alapból minden nyilvános metódus hívható a böngészőből.], ide: "tet-25")
#regi([26.1], [A #kod("yield") a kezelő közben küldi el a változásokat.], ide: "tet-26")
#regi([26.2], [A visszaadott esemény külön sorszámot kap a sorban, a közvetlenül hívott metódus a jelenlegi esemény része.], ide: "tet-26")
#regi([26.3], [Aszinkron generátorból nem lehet értéket visszaadni.], ide: "tet-26")
#regi([27.1], [A háttérkezelő futása közben a fül más eseményei is lefutnak.], ide: "tet-27")
#regi([27.2], [Írni csak az #kod("async with self") blokkban lehet, ott az állapot friss.], ide: "tet-27")
#regi([27.3], [A processzort terhelő munka az #kod("async") függvényben is megállít mindenkit.], ide: "tet-27")
#regi([28.1], [A kiszolgálón át vezető kattintás ideje a hálózat oda-vissza idejével nő.], ide: "tet-28")
#regi([28.2], [A #kod("client_state") változásából nem lesz üzenet.], ide: "tet-28")
#regi([28.3], [A név nélküli az oldalé vagy a memóé, a névvel ellátott az egész alkalmazásé.], ide: "tet-28")
#regi([29.1], [A #kod("throttle") az elsőt küldi és utána szünetet tart, a #kod("debounce") csend után az utolsót küldi.], ide: "tet-29")
#regi([29.2], [A #kod("temporal") kapcsolat nélkül eldobja az eseményt.], ide: "tet-29")
#regi([29.3], [Mind a böngészőben működik.], ide: "tet-29")
#regi([30.1], [A címben a szögletes zárójel változó, amely szövegként érkezik az állapotba.], ide: "tet-30")
#regi([30.2], [A belső link nem tölti újra a lapot, az #kod("on_load") viszont minden megnyitáskor lefut.], ide: "tet-30")
#regi([31.1], [A #kod("SharedState") változása minden kapcsolt fülhöz eljut.], ide: "tet-31")
#regi([31.2], [Kapcsolt fülnél a közös mezőt olvasó számított változók minden eseménykor újrafutnak, a 0.12.1 kiadásban így mértük.], ide: "tet-31")
#regi([31.3], [A közös példány az újraindítást is túléli.], ide: "tet-31")
#regi([32.1], [A kivétel a naplóba kerül, a látogató felugró üzenetet kap.], ide: "tet-32")
#regi([32.2], [A kezelőben addig módosított mezők megmaradnak, és el is mennek a böngészőbe.], ide: "tet-32")
#regi([33.1], [Az #kod("rx.Model") 0.9.2 óta elavult, helyette sima SQLAlchemy való.], ide: "tet-33")
#regi([33.2], [Az SQLite nem őrzi meg az időzónát, és alapból nem ellenőrzi a hivatkozásokat.], ide: "tet-33")
#regi([34.1], [A SQLAlchemy a kívülről jövő értékeket külön küldi, nem fűzi a lekérdezésbe.], ide: "tet-34")
#regi([34.2], [A feltételes #kod("UPDATE") egyetlen lépés, ezért két kérés közül csak egy nyerhet.], ide: "tet-34")
#regi([34.3], [Aszinkron munkamenetben a később betöltött kapcsolat kivételt dob.], ide: "tet-34")
#regi([35.1], [A #kod("makemigrations") az átnevezést törlésnek és létrehozásnak látja, az adat elvész vele.], ide: "tet-35")
#regi([35.2], [A #kod("create_all") meglévő táblához nem nyúl.], ide: "tet-35")
#regi([36.1], [A #kod("Cookie"), a #kod("LocalStorage") és a #kod("Session", "Storage") állapotmező, amelynek a tartalma a látogató gépén van.], ide: "tet-36")
#regi([36.2], [Megnyitáskor érkezik meg, és a látogató átírhatja.], ide: "tet-36")
#regi([36.3], [A Reflex-mezőként írt sütit a JavaScript is olvassa.], ide: "tet-36")
#regi([37.1], [A feltöltött fájl neve, típusa és kiterjesztése a látogató állítása.], ide: "tet-37")
#regi([37.2], [A feltöltési mappa tartalma nyilvános.], ide: "tet-37")
#regi([37.3], [Az #kod("rx.download") tartalma a kapcsolaton utazik.], ide: "tet-37")
#regi([38.1], [A saját Starlette vagy FastAPI alkalmazás az #kod("api_", "transformer") paraméterrel kerül a Reflex mellé.], ide: "tet-38")
#regi([38.2], [Ezeken az útvonalakon nincs állapot, és a Reflex jogosultsági védelmei sem érvényesek.], ide: "tet-38")
#regi([39.1], [Bármelyik bejegyzett eseménykezelő elküldhető a lapon lévő gombtól függetlenül, tetszőleges paraméterrel.], ide: "tet-39")
#regi([39.2], [A #kod("state_", "explicit_", "event_", "handlers") csak a megjelölt metódusokat jegyzi be.], ide: "tet-39")
#regi([40.1], [A Reflex munkamenete a fület azonosítja, nem az embert.], ide: "tet-40")
#regi([40.2], [A jelszóhoz lassú, sózott lenyomat kell, a véletlen jegyhez elég a gyors.], ide: "tet-40")
#regi([41.1], [A 0.12 óta az állapothoz a fülazonosító mellett aláírt, #kod("HttpOnly") süti is kell.], ide: "tet-41")
#regi([41.2], [A #kod("REFLEX_", "SECRET_", "KEY") első kulcsa aláír, a többi csak ellenőriz.], ide: "tet-41")
#regi([41.3], [Kulcs nélkül minden újraindítás új munkamenetet jelent.], ide: "tet-41")
#regi([42.1], [A hat közlemény közül három súlyos besorolású volt.], ide: "tet-42")
#regi([42.2], [Mindegyikre van javított kiadás, és a 0.11.0 már mindegyiket tartalmazza.], ide: "tet-42")
#regi([42.3], [Az #kod("rx.", "call_", "script") és a nyers #kod("rx.Var") tartalmát a Reflex nem szűri.], ide: "tet-42")
#regi([43.1], [A kezelő közvetlen hívása kihagyja a zárat, a deltát és a láncot.], ide: "tet-43")
#regi([43.2], [A lap csak látható fülön kapcsolódik.], ide: "tet-43")
#regi([44.1], [A #kod("--env prod") egyetlen kapun szolgál ki mindent.], ide: "tet-44")
#regi([44.2], [A WebSockethez a proxynak át kell adnia az #kod("Upgrade"), a #kod("Connection") és a #kod("Host") fejlécet.], ide: "tet-44")
#regi([44.3], [A kiszolgáló nem küld #kod("Cache-Control") fejlécet a HTML-hez, a 0.12.1 kiadásban így mértük.], ide: "tet-44")
#regi([45.1], [Redis nélkül egyetlen folyamat szolgálhat ki.], ide: "tet-45")
#regi([45.2], [Ezen a gépen, üres kezelővel a Redis harmadára csökkentette az egy folyamat áteresztését.], ide: "tet-45")
#regi([46.1], [A #kod("/_health") végpont a függőségeket is ellenőrzi, a #kod("/ping") nem.], ide: "tet-46")
#regi([46.2], [A #kod("REFLEX_", "LOG_", "JSON") gépnek olvasható naplót ad.], ide: "tet-46")
#regi([46.3], [A használati adatok küldése kikapcsolható.], ide: "tet-46")
#regi([47.1], [A táblázat számai erről a gépről, ezekkel a kiadásokkal, 2026 decemberéből valók, és a mellékelt programmal megismételhetők.], ide: "tet-47")
#regi([48.1], [Az első nyilvános bemutatás 2022. december 9-⁠én volt, a névváltás 2023 júniusában.], ide: "tet-48")
#regi([48.2], [A felület alapja 2024-⁠ben és 2025-⁠ben cserélődött.], ide: "tet-48")
#regi([48.3], [A legfrissebb kiadás a könyv zárásakor a 0.12.1.], ide: "tet-48")
#regi([49.1], [A 0.x kiadások középső számának változásakor lehetnek nem visszafelé illeszkedő változások.], ide: "tet-49")
#regi([49.2], [A 0.10 óta minden ilyenhez külön frissítési útmutató készül.], ide: "tet-49")
#regi([50.1], [A Reflex-lap a kiszolgáló nélkül nem működik, és minden nyitott fül kapcsolatot tart fönn.], ide: "tet-50")
#regi([50.2], [A kiadásszám 1.0 alatt van.], ide: "tet-50")
#block(above: 7mm, below: 3mm, sticky: true, fill: borostyan, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Valószínű])
#regi([1.4], [Belső eszközökhöz, műszerfalakhoz, közepes méretű alkalmazásokhoz jó választás, ha a csapat Pythonban gondolkodik.], ide: "tet-1")
#regi([2.4], [Lassú hálózaton az első fordítás elhasalhat időtúllépéssel, másodszorra sikerül.], ide: "tet-2")
#regi([3.4], [A felületet érdemes kis függvényekre bontani, már az elején.], ide: "tet-3")
#regi([4.4], [A keletkezett kód olvasása ritkán kell, de hibakereséskor sokat segít.], ide: "tet-4")
#regi([5.4], [A legtöbb kezdő hiba ebből a két időből ered.], ide: "tet-5")
#regi([6.5], [A néhány száz bájtos forgalom a legtöbb programnál elhanyagolható a képek mellett.], ide: "tet-6")
#regi([7.3], [Ez a hármas tagolás a legtöbb Reflex-programnak jót tesz, ha túlnő egy fájlon.], ide: "tet-7")
#regi([8.4], [A kész elemekkel hamarabb jutsz használható felülethez, a nyersekkel pontosabbhoz.], ide: "tet-8")
#regi([9.3], [A legtöbb felülethez elég a #kod("flex"), a #kod("grid") és a #kod("container").], ide: "tet-9")
#regi([10.4], [Színfokozatokkal egységesebb a felület, mint egyedi színkódokkal.], ide: "tet-10")
#regi([11.3], [A kék és lila hangsúlyszín a legtöbb szemnek jól elválik a hibát jelző pirostól.], ide: "tet-11")
#regi([12.4], [Háromnál több ágnál a #kod("match") olvashatóbb.], ide: "tet-12")
#regi([13.4], [Néhány száz sor fölött jobb lapozni, mint mindent kirajzolni.], ide: "tet-13")
#regi([14.3], [A törés és a rács gyakran fölöslegessé teszi a töréspontokat.], ide: "tet-14")
#regi([15.4], [Kötött mező csak ott kell, ahol gépelés közben változik valami a lapon.], ide: "tet-15")
#regi([16.4], [A rögzített verziójú csomag kevesebb meglepetést okoz.], ide: "tet-16")
#regi([17.4], [Kezdésnek mindig a sima függvény a jó.], ide: "tet-17")
#regi([18.5], [Az állapotban tartott adat legyen kevés és könnyen újraépíthető.], ide: "tet-18")
#regi([19.4], [A rövid műveletnek a felületen, a hosszúnak a számított változóban a helye.], ide: "tet-19")
#regi([20.4], [Néhány ezer elemig a szűrés így gyors.], ide: "tet-20")
#regi([21.4], [Ha kétséges, kezdd aláhúzással, és csak akkor tedd láthatóvá, ha kell.], ide: "tet-21")
#regi([22.3], [Lapos szerkezettel a kisebb események gyorsabbak, mert kevesebb állapotot kell betölteni.], ide: "tet-22")
#regi([23.4], [Száz sor alatt nem érdemes ezzel foglalkozni.], ide: "tet-23")
#regi([24.3], [Ötnél több példánynál a szótár vagy a böngészőoldali állapot kényelmesebb.], ide: "tet-24")
#regi([25.5], [A #kod("state_", "explicit_", "event_", "handlers") bekapcsolása minden új projektben megéri.], ide: "tet-25")
#regi([26.4], [A #kod("loading") és egy #kod("yield") a legolcsóbb javítás, amitől egy lap gyorsnak érződik.], ide: "tet-26")
#regi([27.4], [A folyamatjelző és a háttérkezelő együtt jobb, mint egy gyorsabb, de néma munka.], ide: "tet-27")
#regi([28.4], [Ötven ezredmásodperc alatti úton a legtöbb gomb a kiszolgálóval is azonnalinak érződik.], ide: "tet-28")
#regi([29.4], [A gépelés és a csúszka szinte mindig kiváró féket kér.], ide: "tet-29")
#regi([30.3], [Ami megosztható, tedd a címbe; ami személyes, hagyd az állapotban.], ide: "tet-30")
#regi([31.4], [Közös állapotba jelzés való, nem adat.], ide: "tet-31")
#regi([32.3], [A várt eseteket jobb válaszként kezelni, nem kivételként.], ide: "tet-32")
#regi([33.3], [A felület és az adatréteg szétválasztása már kis programnál is megtérül.], ide: "tet-33")
#regi([34.4], [A lassú lap mögött gyakrabban áll sok kis kérdés, mint egy nagy.], ide: "tet-34")
#regi([35.3], [A megírt lépést mindig érdemes elolvasni és egy másolaton kipróbálni.], ide: "tet-35")
#regi([36.4], [Belépéshez bármelyik jó, ha csak véletlen azonosító van benne.], ide: "tet-36")
#regi([37.4], [Képnél az újrakódolás a legerősebb egyszerű védelem.], ide: "tet-37")
#regi([38.3], [Kevés adathoz elég a Starlette, sok végponthoz a FastAPI kényelmesebb.], ide: "tet-38")
#regi([39.3], [A jogosultságot minden kezelő elején, egyforma mintával a legkönnyebb betartani.], ide: "tet-39")
#regi([40.3], [A szerepet minden védett kezelőben az adatbázisból érdemes kérdezni.], ide: "tet-40")
#regi([41.4], [A kulcsot évente egyszer akkor is érdemes cserélni, ha nincs rá ok: így biztosan tudod a menetét.], ide: "tet-41")
#regi([42.4], [A legtöbb kárt az okozza, ha a frissítés hónapokig marad el.], ide: "tet-42")
#regi([43.3], [Egy jó böngészős próba többet ér, mint húsz törékeny.], ide: "tet-43")
#regi([44.4], [Egyetlen kis gép a legtöbb belső programnak bőven elég.], ide: "tet-44")
#regi([45.3], [A legtöbb belső programnak egy folyamat elég, lemezes állapottal.], ide: "tet-45")
#regi([46.4], [A legtöbb lassúság mögött lekérdezés vagy hálózati út van, ritkán a Python sebessége.], ide: "tet-46")
#regi([47.2], [A sorrend más gépen is hasonló lesz, a számok nem.], ide: "tet-47")
#regi([48.4], [Az 1.0 közel van: több elavult rész eltávolítását már arra ígérik.], ide: "tet-48")
#regi([49.3], [Negyedévente egy lépés elég, a biztonsági javításokat leszámítva.], ide: "tet-49")
#regi([50.3], [Belső eszközökre, Python-csapatnak ma az egyik legjobb választás.], ide: "tet-50")
#block(above: 7mm, below: 3mm, sticky: true, fill: piros, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Nyitott])
#regi([1.5], [Mikor jön ki az 1.0, és mennyire marad majd változatlan?], ide: "tet-1")
#regi([2.5], [Kell-⁠e a #kod(".web") mappát a folyamatos ellenőrzés gyorsítótárába tenni?], ide: "tet-2")
#regi([3.5], [Meddig marad meg egy elhagyott fül állapota a kiszolgálón? A tárolótól függ, lásd a 45. fejezetet.], ide: "tet-3")
#regi([4.5], [Meddig marad a belső név ilyen formájú? Semmi sem ígéri, ezért ne építs rá.], ide: "tet-4")
#regi([5.5], [Lesz-⁠e egyszer a Pythonban olyan mód, amely az #kod("if") szót is lefordíthatóvá teszi?], ide: "tet-5")
#regi([6.6], [Jobb volna-⁠e nagy listáknál csak a változott elemet küldeni? A 23. fejezet megméri, mibe kerül.], ide: "tet-6")
#regi([7.4], [Kell-⁠e a lap és az állapot közé még egy réteg? Ekkora programnál nincs rá ok.], ide: "tet-7")
#regi([8.5], [Szóljon-⁠e a Reflex az ismeretlen tulajdonságnévre? Ma nem teszi.], ide: "tet-8")
#regi([9.4], [Mikor kerülnek be a rövid nevek a Reflexbe is?], ide: "tet-9")
#regi([10.5], [Tailwind vagy szótár? A csapat szokása dönt, nem a Reflex.], ide: "tet-10")
#regi([11.4], [Mennyit számít a sötét mód a szem fáradásában? A kutatások nem egyeznek.], ide: "tet-11")
#regi([12.5], [Érdemes-⁠e a ritkán látott, nagy ágakat külön oldalra tenni a letöltés mérete miatt?], ide: "tet-12")
#regi([13.5], [Mikor érdemes a böngészőbe tenni a szűrést, ha az egész lista úgyis ott van?], ide: "tet-13")
#regi([14.4], [Mennyire érdemes a falra szerelt, nagyon nagy kijelzőre külön tervezni?], ide: "tet-14")
#regi([15.5], [Háromszáz ezredmásodperc a jó várakozás? Lassan gépelőnek hosszabb volna kényelmes.], ide: "tet-15")
#regi([16.5], [Megmarad-⁠e a burkolás mai rendje a következő kiadásokban?], ide: "tet-16")
#regi([17.5], [Hol az a listahossz, ahonnan a memó már mérhetően számít? Gépfüggő, a saját listádon mérd.], ide: "tet-17")
#regi([18.6], [Egy óra a jó élettartam? Műszakban dolgozóknak rövid, nyilvános gépen hosszú.], ide: "tet-18")
#regi([19.5], [Bekerül-⁠e a Reflexbe a nyelvfüggő számformázás?], ide: "tet-19")
#regi([20.5], [Mennyire megbízható a függőségek kiolvasása bonyolult, egymást hívó függvényeknél? Kétes esetben a #kod("deps") paraméterrel te is megadhatod.], ide: "tet-20")
#regi([21.5], [Mekkora állapot fér el fülenként? A Reflex ezer kilobájtnál figyelmeztet, de az ésszerű határ jóval lejjebb van.], ide: "tet-21")
#regi([22.4], [Hány osztály fölött válik nehézzé a követés? Ízlés és elnevezés dolga.], ide: "tet-22")
#regi([23.5], [Lesz-⁠e a Reflexben elemenkénti delta? Más keretrendszerekben van, itt egyelőre nincs.], ide: "tet-23")
#regi([24.4], [Kell-⁠e egyáltalán kiszolgálói állapot egy lenyíló dobozhoz? A 28. fejezet szerint szinte sosem.], ide: "tet-24")
#regi([25.6], [Alapértelmezett lesz-⁠e a szigorúbb mód az 1.0-⁠ban?], ide: "tet-25")
#regi([26.5], [Mennyi idő után kell a látogatónak visszajelzés? A szokásos mérce szerint egytized másodpercig azonnalinak hat.], ide: "tet-26")
#regi([27.5], [Mikor érdemes külön munkásprogramot bevezetni? Amikor egy félbeszakadt feladat pénzbe kerül.], ide: "tet-27")
#regi([28.5], [Hol a határ a kényelmes és a zavaró között? Emberenként és feladatonként más.], ide: "tet-28")
#regi([29.5], [Kap-⁠e a Reflex beépített korlátot a kiszolgáló oldalán is?], ide: "tet-29")
#regi([30.4], [Mennyire találják meg a keresők azt, ami csak a kapcsolat felépülése után jelenik meg? Az előre elkészített HTML-ben a kezdőértékek vannak.], ide: "tet-30")
#regi([31.5], [Változik-⁠e a fölösleges újraszámolás a későbbi kiadásokban? A forrás szerint most szándékos.], ide: "tet-31")
#regi([32.4], [Mennyit mondjunk a látogatónak? Eleget, hogy tovább tudjon lépni.], ide: "tet-32")
#regi([33.4], [Mikor kell PostgreSQL? Ha egyszerre többen írnak, vagy több gépen fut a program.], ide: "tet-33")
#regi([34.5], [Hány sornál kell már index a keresett oszlopra? Az adatbázis #kod("EXPLAIN") parancsa megmondja.], ide: "tet-34")
#regi([35.4], [Kell-⁠e visszafelé vezető lépés is? Éles rendszernél a mentés többnyire biztosabb.], ide: "tet-35")
#regi([36.5], [Mennyi ideig éljen a belépőjegy? A két hét az Ügyelet választása, nem szabály.], ide: "tet-36")
#regi([37.5], [Kell-⁠e vírusellenőrzés? Ha a fájlt mások megnyitják a gépükön, igen.], ide: "tet-37")
#regi([38.4], [Érdemes-⁠e a programod felületét és az API-ját ugyanabban a folyamatban tartani? Kis terhelésnél igen.], ide: "tet-38")
#regi([39.4], [Érdemes-⁠e dekorátort írni rá? Tíz védett kezelő fölött igen.], ide: "tet-39")
#regi([40.4], [Meddig maradjon ez saját kód? Amíg nincs szükség jelszó-visszaállításra.], ide: "tet-40")
#regi([41.5], [Szükséged van-⁠e a #kod("warn") módra frissítéskor? Csak átmenetileg.], ide: "tet-41")
#regi([42.5], [Hány hiba van még benne? Ezt senki nem tudja, egyik programról sem.], ide: "tet-42")
#regi([43.4], [Ad-⁠e a Reflex hivatalos próbapadot? A sajátjai a forrásban vannak, de a leírásban nem.], ide: "tet-43")
#regi([44.5], [Megéri-⁠e a saját felhő az árát? Az idődtől függ, nem a programtól.], ide: "tet-44")
#regi([45.4], [Hol a határ nálad? Csak a saját kezelőiddel mérve derül ki.], ide: "tet-45")
#regi([46.5], [Mennyi naplót őrizz meg? Amennyi a hibakereséshez kell, és nem többet: a napló is személyes adat lehet.], ide: "tet-46")
#regi([47.3], [Mennyit számít az indulás ideje? Kiszolgálónál semmit, percenként ki-be kapcsolt gépnél sokat.], ide: "tet-47")
#regi([48.5], [Mikor jön az 1.0? Dátumot nem találtunk rá.], ide: "tet-48")
#regi([49.4], [Milyen hosszú támogatást kap az 1.0? Erről még nincs közlemény.], ide: "tet-49")
#regi([50.4], [Milyen lesz öt év múlva? Ezt egyik keretrendszerről sem tudja senki.], ide: "tet-50")
#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "H", ide: "fug-H")
#regi([1], [#emph[Admin Dashboard Missing Authentication.] 2026. november 12. #link("https://github.com/reflex-dev/reflex/security/advisories/GHSA-549h-3pvq-qmrm")[https:\/​\/​github.com\/​reflex-dev\/​reflex\/​security\/​advisories\/​GHSA-549h-3pvq-qmrm]], cimke: "f1")
#regi([2], [#emph[Alembic. Auto Generating Migrations.] #link("https://alembic.sqlalchemy.org/en/latest/autogenerate.html")[https:\/​\/​alembic.sqlalchemy.org\/​en\/​latest\/​autogenerate.html]], cimke: "f2")
#regi([3], [#emph[Are Full Stack Web Frameworks Worth It?] AugmentedMind, 2025. január 5. #link("https://www.augmentedmind.de/2025/01/05/caveats-full-stack-web-frameworks/")[https:\/​\/​www.augmentedmind.de\/​2025\/​01\/​05\/​caveats-full-stack-web-frameworks\/]], cimke: "f3")
#regi([4], [#emph[Az Európai Parlament és a Tanács 2002\/58\/EK irányelve] az elektronikus hírközlési adatvédelemről, egységes szerkezetben, 5. cikk (3) bekezdés. #link("https://eur-lex.europa.eu/legal-content/HU/TXT/?uri=CELEX:02002L0058-20091219")[https:\/​\/​eur-lex.europa.eu\/​legal-content\/​HU\/​TXT\/​?uri=CELEX:02002L0058-20091219]], cimke: "f4")
#regi([5], [Betts, J. G. és mtsai: #emph[Anatomy and Physiology 2e.] OpenStax, 2022. A 14. és a 15. fejezet a reflexívről. #link("https://openstax.org/details/books/anatomy-and-physiology-2e")[https:\/​\/​openstax.org\/​details\/​books\/​anatomy-and-physiology-2e]], cimke: "f5")
#regi([6], [#emph[Browser Sessions.] #link("https://reflex.dev/docs/api-routes/sessions/")[https:\/​\/​reflex.dev\/​docs\/​api-routes\/​sessions\/]], cimke: "f6")
#regi([7], [#emph[Client IP Can Be Spoofed via Untrusted X-Forwarded-For Header.] 2026. november 12. #link("https://github.com/reflex-dev/reflex/security/advisories/GHSA-v6q6-⁠pm4m-v2r3")[https:\/​\/​github.com\/​reflex-dev\/​reflex\/​security\/​advisories\/​GHSA-v6q6-⁠pm4m-v2r3]], cimke: "f7")
#regi([8], [#emph[CORS Default Configuration with Wildcard Origin and Credentials.] 2026. november 12. #link("https://github.com/reflex-dev/reflex/security/advisories/GHSA-3q4p-3964-⁠vxq8")[https:\/​\/​github.com\/​reflex-dev\/​reflex\/​security\/​advisories\/​GHSA-3q4p-3964-⁠vxq8]], cimke: "f8")
#regi([9], [#emph[CSS Flexible Box Layout.] MDN. #link("https://developer.mozilla.org/en-US/docs/Web/CSS/CSS_flexible_box_layout")[https:\/​\/​developer.mozilla.org\/​en-US\/​docs\/​Web\/​CSS\/​CSS\_flexible\_box\_layout]], cimke: "f9")
#regi([10], [#emph[Designing a Pure Python Web Framework.] Reflex blog, 2024. március 21. #link("https://reflex.dev/blog/")[https:\/​\/​reflex.dev\/​blog\/] Spanyolul: #link("https://hackernoon.com/lang/es/designing-a-pure-python-web-framework")[https:\/​\/​hackernoon.com\/​lang\/​es\/​designing-a-pure-python-web-framework]], cimke: "f10")
#regi([11], [#emph[Launch HN. Pynecone (YC W23), Web Apps in Pure Python.] Hacker News, 2023. március 13. #link("https://news.ycombinator.com/item?id=35136827")[https:\/​\/​news.ycombinator.com\/​item?id=35136827]], cimke: "f11")
#regi([12], [Moure, B.: #emph[El día en el que comencé a desarrollar todas mis Webs con Python] (spanyolul). PyConES, 2024. október 5. #link("https://pretalx.com/pycones-2024/talk/UNHTSH/")[https:\/​\/​pretalx.com\/​pycones-2024\/​talk\/​UNHTSH\/]], cimke: "f12")
#regi([13], [National Eye Institute: #emph[Color Blindness.] #link("https://www.nei.nih.gov/learn-about-eye-health/eye-conditions-and-diseases/color-blindness")[https:\/​\/​www.nei.nih.gov\/​learn-about-eye-health\/​eye-conditions-and-diseases\/​color-blindness]], cimke: "f13")
#regi([14], [#emph[Navigating.] React Router leírás. #link("https://reactrouter.com/start/framework/navigating")[https:\/​\/​reactrouter.com\/​start\/​framework\/​navigating]], cimke: "f14")
#regi([15], [#emph[Observability (OpenTelemetry).] #link("https://reflex.dev/docs/api-reference/observability/")[https:\/​\/​reflex.dev\/​docs\/​api-reference\/​observability\/]], cimke: "f15")
#regi([16], [#emph[Open Redirect in GitHub Codespaces Environments.] CVE-2025-62379, 2025. október 14. #link("https://github.com/reflex-dev/reflex/security/advisories/GHSA-rfh5-⁠c9h5-⁠q8jm")[https:\/​\/​github.com\/​reflex-dev\/​reflex\/​security\/​advisories\/​GHSA-rfh5-⁠c9h5-⁠q8jm]], cimke: "f16")
#regi([17], [OWASP: #emph[CSV Injection.] #link("https://owasp.org/www-community/attacks/CSV_Injection")[https:\/​\/​owasp.org\/​www-community\/​attacks\/​CSV\_Injection]], cimke: "f17")
#regi([18], [OWASP: #emph[Password Storage Cheat Sheet.] #link("https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html")[https:\/​\/​cheatsheetseries.owasp.org\/​cheatsheets\/​Password\_Storage\_Cheat\_Sheet.html]], cimke: "f18")
#regi([19], [#emph[Performance and Execution.] #link("https://reflex.dev/docs/advanced-onboarding/performance-and-execution/")[https:\/​\/​reflex.dev\/​docs\/​advanced-onboarding\/​performance-and-execution\/]], cimke: "f19")
#regi([20], [#emph[Playwright for Python. Writing Tests.] #link("https://playwright.dev/python/docs/writing-tests")[https:\/​\/​playwright.dev\/​python\/​docs\/​writing-tests]], cimke: "f20")
#regi([21], [#emph[Private State Fields Modification.] CVE-2025-47425, 2025. május 14. #link("https://github.com/reflex-dev/reflex/security/advisories/GHSA-rf8x-9mhr-49wg")[https:\/​\/​github.com\/​reflex-dev\/​reflex\/​security\/​advisories\/​GHSA-rf8x-9mhr-49wg]], cimke: "f21")
#regi([22], [#emph[Pynecone is Now Reflex.] Reflex blog, 2023. június 28. #link("https://reflex.dev/blog/")[https:\/​\/​reflex.dev\/​blog\/]], cimke: "f22")
#regi([23], [#emph[pynecone.] Python Package Index. A régi néven kiadott változatok. #link("https://pypi.org/project/pynecone/#history")[https:\/​\/​pypi.org\/​project\/​pynecone\/​\#history]], cimke: "f23")
#regi([24], [#emph[Radix Themes. Getting Started.] #link("https://www.radix-ui.com/themes/docs/overview/getting-started")[https:\/​\/​www.radix-ui.com\/​themes\/​docs\/​overview\/​getting-started]], cimke: "f24")
#regi([25], [Rao, N.: #emph[Show HN. Pynecone, Web Apps in Pure Python.] Hacker News, 2022. december 9. #link("https://news.ycombinator.com/item?id=33922754")[https:\/​\/​news.ycombinator.com\/​item?id=33922754]], cimke: "f25")
#regi([26], [#emph[Reflex Documentation.] A 0.12-⁠es kiadás leírása. #link("https://reflex.dev/docs/")[https:\/​\/​reflex.dev\/​docs\/]], cimke: "f26")
#regi([27], [#emph[Reflex Raises \$5M Seed Round.] Reflex blog, 2023. augusztus 2. #link("https://reflex.dev/blog/2023-08-02-⁠seed-annoucement/")[https:\/​\/​reflex.dev\/​blog\/​2023-08-02-⁠seed-annoucement\/]], cimke: "f27")
#regi([28], [#emph[reflex-workflow.] Python Package Index. #link("https://pypi.org/project/reflex-workflow/")[https:\/​\/​pypi.org\/​project\/​reflex-workflow\/]], cimke: "f28")
#regi([29], [#emph[reflex.] Python Package Index. A kiadások listája, 2026. december 29. #link("https://pypi.org/project/reflex/#history")[https:\/​\/​pypi.org\/​project\/​reflex\/​\#history]], cimke: "f29")
#regi([30], [#emph[Rendering Lists.] React leírás, a kulcsokról. #link("https://react.dev/learn/rendering-lists")[https:\/​\/​react.dev\/​learn\/​rendering-lists]], cimke: "f30")
#regi([31], [Schmidgen, H.: #emph[Of Frogs and Men. The Origins of Psychophysiological Time Experiments, 1850–1865.] Endeavour, 26 (2002) 4, 142–148. #link("https://epub.uni-regensburg.de/27126/")[https:\/​\/​epub.uni-regensburg.de\/​27126\/]], cimke: "f31")
#regi([32], [#emph[Security Advisories.] A Reflex közleményei. #link("https://github.com/reflex-dev/reflex/security/advisories")[https:\/​\/​github.com\/​reflex-dev\/​reflex\/​security\/​advisories]], cimke: "f32")
#regi([33], [#emph[Self Hosting.] #link("https://reflex.dev/docs/hosting/self-hosting/")[https:\/​\/​reflex.dev\/​docs\/​hosting\/​self-hosting\/]], cimke: "f33")
#regi([34], [#emph[Series A Announcement.] Reflex blog, 2026. november 5. #link("https://reflex.dev/blog/series-a-announcement/")[https:\/​\/​reflex.dev\/​blog\/​series-a-announcement\/]], cimke: "f34")
#regi([35], [Sherrington, Ch. S.: #emph[Inhibition as a Coordinative Factor.] Nobel-előadás, 1932. december 12. #link("https://www.nobelprize.org/prizes/medicine/1932/sherrington/lecture/")[https:\/​\/​www.nobelprize.org\/​prizes\/​medicine\/​1932\/​sherrington\/​lecture\/]], cimke: "f35")
#regi([36], [#emph[SQLAlchemy 2.1. Asynchronous I\/O.] #link("https://docs.sqlalchemy.org/en/21/orm/extensions/asyncio.html")[https:\/​\/​docs.sqlalchemy.org\/​en\/​21\/​orm\/​extensions\/​asyncio.html]], cimke: "f36")
#regi([37], [#emph[SQLite Foreign Key Support.] #link("https://www.sqlite.org/foreignkeys.html")[https:\/​\/​www.sqlite.org\/​foreignkeys.html]], cimke: "f37")
#regi([38], [#emph[Starlette.] #link("https://www.starlette.io/")[https:\/​\/​www.starlette.io\/]], cimke: "f38")
#regi([39], [#emph[Stored XSS via Active File Upload Served on App Origin.] 2026. november 12. #link("https://github.com/reflex-dev/reflex/security/advisories/GHSA-rrrg-cqxm-q8mw")[https:\/​\/​github.com\/​reflex-dev\/​reflex\/​security\/​advisories\/​GHSA-rrrg-cqxm-q8mw]], cimke: "f39")
#regi([40], [#emph[Telemetry.] #link("https://reflex.dev/docs/api-reference/telemetry/")[https:\/​\/​reflex.dev\/​docs\/​api-reference\/​telemetry\/]], cimke: "f40")
#regi([41], [#emph[The WebSocket API.] MDN. #link("https://developer.mozilla.org/en-US/docs/Web/API/WebSockets_API")[https:\/​\/​developer.mozilla.org\/​en-US\/​docs\/​Web\/​API\/​WebSockets\_API]], cimke: "f41")
#regi([42], [#emph[Upgrading to Reflex 0.12.] #link("https://reflex.dev/docs/changelog/upgrading/upgrading-to-0-12/")[https:\/​\/​reflex.dev\/​docs\/​changelog\/​upgrading\/​upgrading-to-0-12\/]], cimke: "f42")
#regi([43], [#emph[useEffect.] React leírás. #link("https://react.dev/reference/react/useEffect")[https:\/​\/​react.dev\/​reference\/​react\/​useEffect]], cimke: "f43")
#regi([44], [#emph[Vite. Getting Started.] #link("https://vite.dev/guide/")[https:\/​\/​vite.dev\/​guide\/]], cimke: "f44")
#regi([45], [#emph[Web Content Accessibility Guidelines 2.2.] W3C, 2023. #link("https://www.w3.org/TR/WCAG22/")[https:\/​\/​www.w3.org\/​TR\/​WCAG22\/]], cimke: "f45")
== Amit még érdemes elolvasni
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [#emph[Reflex Documentation.] #link("https://reflex.dev/docs/")[https:\/​\/​reflex.dev\/​docs\/] Az első hely, ahol keress. A változások a #emph[Changelog] alatt vannak, kiadásonként.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [#emph[reflex-dev\/reflex.] #link("https://github.com/reflex-dev/reflex")[https:\/​\/​github.com\/​reflex-dev\/​reflex] A forrás. Ha a leírás homályos, ez megmondja, és a #kod("tests") mappa a legjobb példatár.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [#emph[Reflex Discord és GitHub Discussions.] A kérdésed felét már feltette valaki. A másik felére a fejlesztők is szoktak válaszolni.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Kennedy, M.: #emph[Talk Python To Me, 483. adás.] Nikhil Rao és Elvis Kahoro a Reflexről, 2024 októberében. #link("https://talkpython.fm/483")[https:\/​\/​talkpython.fm\/​483]])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [#emph[React. Quick Start.] #link("https://react.dev/learn")[https:\/​\/​react.dev\/​learn] Egy délután. Nem kell hozzá JavaScriptet írnod, de érteni fogod, mi történik a dobozban.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [OWASP: #emph[Cheat Sheet Series.] #link("https://cheatsheetseries.owasp.org/")[https:\/​\/​cheatsheetseries.owasp.org\/] Minden biztonsági kérdéshez egy lap, tennivalókkal.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [#emph[SQLAlchemy Unified Tutorial.] #link("https://docs.sqlalchemy.org/en/21/tutorial/")[https:\/​\/​docs.sqlalchemy.org\/​en\/​21\/​tutorial\/] Hosszú, de aki végigmegy rajta, nem lepődik meg többé.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Ramón y Cajal, S. rajzai az idegsejtekről. Százharminc évesek, és ma is ezekből tanítanak.])))
#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók, a cím a kép saját oldalára visz. A többi ábra ehhez a könyvhöz készült.], jel: "I", ide: "fug-I")
#regi([1.2], [#link("https://commons.wikimedia.org/wiki/File:Knee-jerk._Wellcome_L0014111.jpg")[#emph[Knee-jerk. Wellcome L0014111]], ismeretlen szerző, CC BY 4.0.], ide: "kep-1.2")
#regi([3.1], [#link("https://commons.wikimedia.org/wiki/File:Reflexhammer_nach_Tr%C3%B6mner.jpg")[#emph[Reflexhammer nach Trömner]], Polarlys, CC BY-SA 4.0.], ide: "kep-3.1")
#regi([6.2], [#link("https://commons.wikimedia.org/wiki/File:Giant_Axon_of_Squid_(14356033761).jpg")[#emph[Giant Axon of Squid (14356033761)]], NIH History Office, közkincs.], ide: "kep-6.2")
#regi([7.1], [#link("https://commons.wikimedia.org/wiki/File:Chesapeake_and_Potomac_Telephone_Company._View_of_row_of_operators._View_of_chairs_showing_type_of_chairs_used_by..._-_NARA_-_522875.tif")[#emph[Chesapeake and Potomac Telephone Company. View of row of operators. View of chairs showing type of chairs used by... - NARA - 522875]], or not provided, közkincs.], ide: "kep-7.1")
#regi([22.2], [#link("https://commons.wikimedia.org/wiki/File:Cajal_-_a_purkinje_neuron_from_the_human_cerebellum.jpg")[#emph[Cajal - a purkinje neuron from the human cerebellum]], Santiago Ramón y Cajal, közkincs.], ide: "kep-22.2")
#regi([25.1], [#link("https://commons.wikimedia.org/wiki/File:Galvani-frogs-legs-electricity.jpg")[#emph[Galvani-frogs-legs-electricity]], Luigi Galvani, közkincs.], ide: "kep-25.1")
#regi([28.2], [#link("https://commons.wikimedia.org/wiki/File:Myographion2015-03-15-19-29-59.jpg")[#emph[Myographion2015-03-15-19-29-59]], Rolf Kickuth, CC BY-SA 4.0.], ide: "kep-28.2")
#regi([29.1], [#link("https://commons.wikimedia.org/wiki/File:Charles_Scott_Sherrington3.jpg")[#emph[Charles Scott Sherrington3]], ismeretlen szerző, CC BY 4.0.], ide: "kep-29.1")
#regi([46.1], [#link("https://commons.wikimedia.org/wiki/File:Alm%C3%A1sf%C3%BCzit%C5%91i_Timf%C3%B6ldgy%C3%A1r,_%C3%A9p%C3%BClet15,_51.jpg")[#emph[Almásfüzitői Timföldgyár, épület15, 51]], Random photos 1989, CC BY-SA 4.0.], ide: "kep-46.1")
#tabla([Az ábrák adatai], ([ábra], [adat], [forrás és licenc],), (([reakcióidő (28. fejezet)], [utánzott reakció öt hálózati késéssel], [saját mérés, Apple M2, LibreWolf, 2026. december],), ([terhelés (45. fejezet)], [események másodpercenként, állapottárolónként], [saját mérés, Apple M2, 2026. december],), ([négy keretrendszer (47. fejezet)], [indulás, letöltés, kattintás, memória], [saját mérés, Apple M2, LibreWolf, 2026. december],), ([idővonal (48. fejezet)], [a nagyobb kiadások napja], [Python Package Index],), ([előzék], [a Reflex 0.12.1 eseményeinek és elemeinek neve], [saját kigyűjtés a csomagból],),), (34.64, 44.98, 46.38,), egyben: true)

== Licencek
CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk. A licencek szövege: creativecommons.org\/licenses.
#nagycim("Név- és tárgymutató", none, jel: "J", ide: "fug-J")
#mutato(([Ablak, felugró #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 152, x: 0pt, y: 0pt))[152–153], #link((page: 155, x: 0pt, y: 0pt))[155]], [Adatbázis #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 162, x: 0pt, y: 0pt))[162], #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 172, x: 0pt, y: 0pt))[172]], [Alembic #link((page: 167, x: 0pt, y: 0pt))[167]], [Állapot #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 64, x: 0pt, y: 0pt))[64], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 104, x: 0pt, y: 0pt))[104–105], #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 111, x: 0pt, y: 0pt))[111], #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 141, x: 0pt, y: 0pt))[141]], [API #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 178, x: 0pt, y: 0pt))[178–181]], [Aszinkron kezelő #link((page: 126, x: 0pt, y: 0pt))[126], #link((page: 129, x: 0pt, y: 0pt))[129–132], #link((page: 150, x: 0pt, y: 0pt))[150], #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 246, x: 0pt, y: 0pt))[246]], [Billentyű #link((page: 43, x: 0pt, y: 0pt))[43], #link((page: 74, x: 0pt, y: 0pt))[74], #link((page: 119, x: 0pt, y: 0pt))[119], #link((page: 183, x: 0pt, y: 0pt))[183]], [Bővítmény #link((page: 53, x: 0pt, y: 0pt))[53], #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 225, x: 0pt, y: 0pt))[225], #link((page: 238, x: 0pt, y: 0pt))[238]], [Bun #link((page: 16, x: 0pt, y: 0pt))[16]], [Cajal, Santiago Ramón y #link((page: 106, x: 0pt, y: 0pt))[106]], [ClassVar #link((page: 90, x: 0pt, y: 0pt))[90–91], #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 227, x: 0pt, y: 0pt))[227], #link((page: 232, x: 0pt, y: 0pt))[232], #link((page: 240, x: 0pt, y: 0pt))[240]], [ComponentState #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 114, x: 0pt, y: 0pt))[114], #link((page: 116, x: 0pt, y: 0pt))[116–117]], [CSS #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 50, x: 0pt, y: 0pt))[50–54]], [Dash #link((page: 14, x: 0pt, y: 0pt))[14], #link((page: 220, x: 0pt, y: 0pt))[220], #link((page: 230, x: 0pt, y: 0pt))[230]], [Delta #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 97, x: 0pt, y: 0pt))[97–98], #link((page: 129, x: 0pt, y: 0pt))[129], #link((page: 245, x: 0pt, y: 0pt))[245], #link((page: 247, x: 0pt, y: 0pt))[247]], [Django #link((page: 230, x: 0pt, y: 0pt))[230]], [Előre kiszámolt lap #link((page: 79, x: 0pt, y: 0pt))[79], #link((page: 146, x: 0pt, y: 0pt))[146]], [Esemény #link((page: 10, x: 0pt, y: 0pt))[10], #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 33, x: 0pt, y: 0pt))[33], #link((page: 79, x: 0pt, y: 0pt))[79–80], #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 139, x: 0pt, y: 0pt))[139], #link((page: 141, x: 0pt, y: 0pt))[141–142]], [FastAPI #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 230, x: 0pt, y: 0pt))[230]], [Feltöltés, fájlé #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 177, x: 0pt, y: 0pt))[177]], [foreach #link((page: 29, x: 0pt, y: 0pt))[29–30], #link((page: 63, x: 0pt, y: 0pt))[63–65], #link((page: 67, x: 0pt, y: 0pt))[67], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 233, x: 0pt, y: 0pt))[233], #link((page: 236, x: 0pt, y: 0pt))[236]], [Ful, a segéd #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 112, x: 0pt, y: 0pt))[112], #link((page: 147, x: 0pt, y: 0pt))[147], #link((page: 205, x: 0pt, y: 0pt))[205], #link((page: 245, x: 0pt, y: 0pt))[245–247]], [Galvani, Luigi #link((page: 120, x: 0pt, y: 0pt))[120]], [Gátlás #link((page: 139, x: 0pt, y: 0pt))[139–140], #link((page: 142, x: 0pt, y: 0pt))[142], #link((page: 232, x: 0pt, y: 0pt))[232], #link((page: 238, x: 0pt, y: 0pt))[238]], [Gyorsítótár #link((page: 19, x: 0pt, y: 0pt))[19]], [Háttéresemény #link((page: 129, x: 0pt, y: 0pt))[129–131], #link((page: 150, x: 0pt, y: 0pt))[150], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 232, x: 0pt, y: 0pt))[232], #link((page: 240, x: 0pt, y: 0pt))[240], #link((page: 246, x: 0pt, y: 0pt))[246]], [Helmholtz, Hermann von #link((page: 134, x: 0pt, y: 0pt))[134], #link((page: 136, x: 0pt, y: 0pt))[136]], [Horog, React #link((page: 79, x: 0pt, y: 0pt))[79–80], #link((page: 238, x: 0pt, y: 0pt))[238]], [HttpOnly #link((page: 171, x: 0pt, y: 0pt))[171], #link((page: 194, x: 0pt, y: 0pt))[194–195], #link((page: 197, x: 0pt, y: 0pt))[197]], [Időzóna #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 161, x: 0pt, y: 0pt))[161]], [Immutable#h(.001pt);State#h(.001pt);Error #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 237, x: 0pt, y: 0pt))[237]], [Index, adatbázisé #link((page: 63, x: 0pt, y: 0pt))[63], #link((page: 65, x: 0pt, y: 0pt))[65], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 158, x: 0pt, y: 0pt))[158], #link((page: 162, x: 0pt, y: 0pt))[162], #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 169, x: 0pt, y: 0pt))[169]], [JavaScript #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 24, x: 0pt, y: 0pt))[24], #link((page: 27, x: 0pt, y: 0pt))[27], #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 60, x: 0pt, y: 0pt))[60], #link((page: 92, x: 0pt, y: 0pt))[92], #link((page: 94, x: 0pt, y: 0pt))[94–95], #link((page: 137, x: 0pt, y: 0pt))[137]], [Jelszó #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 40, x: 0pt, y: 0pt))[40–41], #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 145, x: 0pt, y: 0pt))[145], #link((page: 188, x: 0pt, y: 0pt))[188], #link((page: 192, x: 0pt, y: 0pt))[192–193]], [Jogosultság #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 60, x: 0pt, y: 0pt))[60], #link((page: 126, x: 0pt, y: 0pt))[126], #link((page: 131, x: 0pt, y: 0pt))[131], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 186, x: 0pt, y: 0pt))[186–187], #link((page: 206, x: 0pt, y: 0pt))[206]], [JSON #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 88, x: 0pt, y: 0pt))[88], #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 178, x: 0pt, y: 0pt))[178–179], #link((page: 195, x: 0pt, y: 0pt))[195], #link((page: 208, x: 0pt, y: 0pt))[208], #link((page: 215, x: 0pt, y: 0pt))[215], #link((page: 243, x: 0pt, y: 0pt))[243]], [Kapcsolatbontás #link((page: 35, x: 0pt, y: 0pt))[35], #link((page: 150, x: 0pt, y: 0pt))[150–151], #link((page: 154, x: 0pt, y: 0pt))[154]], [Kiadás #link((page: 18, x: 0pt, y: 0pt))[18], #link((page: 81, x: 0pt, y: 0pt))[81], #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 223, x: 0pt, y: 0pt))[223–224], #link((page: 228, x: 0pt, y: 0pt))[228–229]], [Kiszolgáló #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 23, x: 0pt, y: 0pt))[23], #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 134, x: 0pt, y: 0pt))[134–135], #link((page: 137, x: 0pt, y: 0pt))[137], #link((page: 142, x: 0pt, y: 0pt))[142], #link((page: 196, x: 0pt, y: 0pt))[196], #link((page: 210, x: 0pt, y: 0pt))[210]], [Kivétel #link((page: 23, x: 0pt, y: 0pt))[23], #link((page: 152, x: 0pt, y: 0pt))[152–155], #link((page: 159, x: 0pt, y: 0pt))[159–160], #link((page: 164, x: 0pt, y: 0pt))[164], #link((page: 166, x: 0pt, y: 0pt))[166]], [Kontraszt #link((page: 56, x: 0pt, y: 0pt))[56]], [Kulcs, listában #link((page: 65, x: 0pt, y: 0pt))[65], #link((page: 80, x: 0pt, y: 0pt))[80]], [Lapozás #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 67, x: 0pt, y: 0pt))[67], #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 162, x: 0pt, y: 0pt))[162], #link((page: 185, x: 0pt, y: 0pt))[185]], [LocalStorage #link((page: 170, x: 0pt, y: 0pt))[170], #link((page: 172, x: 0pt, y: 0pt))[172–173]], [Lucide #link((page: 45, x: 0pt, y: 0pt))[45], #link((page: 56, x: 0pt, y: 0pt))[56]], [memo #link((page: 82, x: 0pt, y: 0pt))[82], #link((page: 85, x: 0pt, y: 0pt))[85–86], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 136, x: 0pt, y: 0pt))[136], #link((page: 233, x: 0pt, y: 0pt))[233], #link((page: 238, x: 0pt, y: 0pt))[238]], [Memória #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 35, x: 0pt, y: 0pt))[35], #link((page: 91, x: 0pt, y: 0pt))[91], #link((page: 188, x: 0pt, y: 0pt))[188], #link((page: 212, x: 0pt, y: 0pt))[212–214], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 220, x: 0pt, y: 0pt))[220]], [Mérés #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 137, x: 0pt, y: 0pt))[137], #link((page: 202, x: 0pt, y: 0pt))[202], #link((page: 206, x: 0pt, y: 0pt))[206], #link((page: 213, x: 0pt, y: 0pt))[213], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 221, x: 0pt, y: 0pt))[221–222]], [Mixin #link((page: 236, x: 0pt, y: 0pt))[236]], [Munkamenet #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 160, x: 0pt, y: 0pt))[160], #link((page: 164, x: 0pt, y: 0pt))[164], #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 194, x: 0pt, y: 0pt))[194–195], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 234, x: 0pt, y: 0pt))[234]], [Napló #link((page: 23, x: 0pt, y: 0pt))[23], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 145, x: 0pt, y: 0pt))[145], #link((page: 152, x: 0pt, y: 0pt))[152–154], #link((page: 215, x: 0pt, y: 0pt))[215], #link((page: 217, x: 0pt, y: 0pt))[217–218]], [nginx #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 200, x: 0pt, y: 0pt))[200], #link((page: 208, x: 0pt, y: 0pt))[208–209]], [NiceGUI #link((page: 14, x: 0pt, y: 0pt))[14], #link((page: 220, x: 0pt, y: 0pt))[220–221], #link((page: 230, x: 0pt, y: 0pt))[230]], [Node.js #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 223, x: 0pt, y: 0pt))[223]], [NoSSRComponent #link((page: 78, x: 0pt, y: 0pt))[78–79]], [on\_load #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 143, x: 0pt, y: 0pt))[143], #link((page: 145, x: 0pt, y: 0pt))[145–146], #link((page: 233, x: 0pt, y: 0pt))[233]], [PostgreSQL #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 161, x: 0pt, y: 0pt))[161]], [Próba #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 80, x: 0pt, y: 0pt))[80], #link((page: 202, x: 0pt, y: 0pt))[202–203], #link((page: 205, x: 0pt, y: 0pt))[205–206], #link((page: 227, x: 0pt, y: 0pt))[227]], [Pynecone #link((page: 15, x: 0pt, y: 0pt))[15], #link((page: 223, x: 0pt, y: 0pt))[223]], [pytest #link((page: 204, x: 0pt, y: 0pt))[204], #link((page: 206, x: 0pt, y: 0pt))[206]], [Rács #link((page: 47, x: 0pt, y: 0pt))[47], #link((page: 68, x: 0pt, y: 0pt))[68], #link((page: 71, x: 0pt, y: 0pt))[71]], [Radix #link((page: 24, x: 0pt, y: 0pt))[24], #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 43, x: 0pt, y: 0pt))[43–44], #link((page: 48, x: 0pt, y: 0pt))[48–49], #link((page: 51, x: 0pt, y: 0pt))[51], #link((page: 83, x: 0pt, y: 0pt))[83], #link((page: 244, x: 0pt, y: 0pt))[244]], [React #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 15, x: 0pt, y: 0pt))[15–16], #link((page: 78, x: 0pt, y: 0pt))[78–81], #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 238, x: 0pt, y: 0pt))[238]], [Reakcióidő #link((page: 134, x: 0pt, y: 0pt))[134], #link((page: 137, x: 0pt, y: 0pt))[137], #link((page: 222, x: 0pt, y: 0pt))[222]], [Redis #link((page: 212, x: 0pt, y: 0pt))[212–214], #link((page: 216, x: 0pt, y: 0pt))[216], #link((page: 234, x: 0pt, y: 0pt))[234–235]], [Reflexív #link((page: 13, x: 0pt, y: 0pt))[13–14], #link((page: 18, x: 0pt, y: 0pt))[18], #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 38, x: 0pt, y: 0pt))[38]], [Reflexkalapács #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 183, x: 0pt, y: 0pt))[183], #link((page: 231, x: 0pt, y: 0pt))[231]], [rxconfig #link((page: 17, x: 0pt, y: 0pt))[17], #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 53, x: 0pt, y: 0pt))[53], #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 195, x: 0pt, y: 0pt))[195], #link((page: 208, x: 0pt, y: 0pt))[208], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 227, x: 0pt, y: 0pt))[227]], [Saját elem #link((page: 21, x: 0pt, y: 0pt))[21], #link((page: 57, x: 0pt, y: 0pt))[57], #link((page: 64, x: 0pt, y: 0pt))[64], #link((page: 66, x: 0pt, y: 0pt))[66], #link((page: 75, x: 0pt, y: 0pt))[75], #link((page: 77, x: 0pt, y: 0pt))[77], #link((page: 83, x: 0pt, y: 0pt))[83–85]], [SameSite #link((page: 195, x: 0pt, y: 0pt))[195]], [scrypt #link((page: 188, x: 0pt, y: 0pt))[188–189]], [SharedState #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 147, x: 0pt, y: 0pt))[147–149], #link((page: 151, x: 0pt, y: 0pt))[151], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 232, x: 0pt, y: 0pt))[232], #link((page: 247, x: 0pt, y: 0pt))[247]], [Sherrington, Charles Scott #link((page: 139, x: 0pt, y: 0pt))[139]], [Sötét mód #link((page: 42, x: 0pt, y: 0pt))[42–43], #link((page: 53, x: 0pt, y: 0pt))[53–58]], [SQLAlchemy #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 161, x: 0pt, y: 0pt))[161], #link((page: 163, x: 0pt, y: 0pt))[163], #link((page: 166, x: 0pt, y: 0pt))[166], #link((page: 227, x: 0pt, y: 0pt))[227], #link((page: 240, x: 0pt, y: 0pt))[240]], [SQLite #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 159, x: 0pt, y: 0pt))[159–161]], [Starlette #link((page: 178, x: 0pt, y: 0pt))[178–179], #link((page: 181, x: 0pt, y: 0pt))[181]], [Streamlit #link((page: 14, x: 0pt, y: 0pt))[14], #link((page: 220, x: 0pt, y: 0pt))[220–221], #link((page: 230, x: 0pt, y: 0pt))[230]], [Süti #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 170, x: 0pt, y: 0pt))[170–173], #link((page: 194, x: 0pt, y: 0pt))[194–195], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 199, x: 0pt, y: 0pt))[199]], [systemd #link((page: 37, x: 0pt, y: 0pt))[37]], [Szálra tétel #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 175, x: 0pt, y: 0pt))[175], #link((page: 189, x: 0pt, y: 0pt))[189]], [Számított változó #link((page: 95, x: 0pt, y: 0pt))[95–99], #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 241, x: 0pt, y: 0pt))[241], #link((page: 245, x: 0pt, y: 0pt))[245]], [Táblázat #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 49, x: 0pt, y: 0pt))[49], #link((page: 80, x: 0pt, y: 0pt))[80], #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 131, x: 0pt, y: 0pt))[131], #link((page: 221, x: 0pt, y: 0pt))[221]], [Tailwind #link((page: 53, x: 0pt, y: 0pt))[53–54], #link((page: 235, x: 0pt, y: 0pt))[235]], [Téma #link((page: 17, x: 0pt, y: 0pt))[17], #link((page: 42, x: 0pt, y: 0pt))[42], #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 57, x: 0pt, y: 0pt))[57], #link((page: 235, x: 0pt, y: 0pt))[235], #link((page: 239, x: 0pt, y: 0pt))[239–240]], [Titok #link((page: 10, x: 0pt, y: 0pt))[10], #link((page: 18, x: 0pt, y: 0pt))[18], #link((page: 145, x: 0pt, y: 0pt))[145], #link((page: 182, x: 0pt, y: 0pt))[182], #link((page: 189, x: 0pt, y: 0pt))[189], #link((page: 194, x: 0pt, y: 0pt))[194–195], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 208, x: 0pt, y: 0pt))[208]], [Trömner, Ernst #link((page: 22, x: 0pt, y: 0pt))[22]], [TypedDict #link((page: 72, x: 0pt, y: 0pt))[72–73], #link((page: 76, x: 0pt, y: 0pt))[76–77], #link((page: 172, x: 0pt, y: 0pt))[172], #link((page: 236, x: 0pt, y: 0pt))[236]], [Ügyelet #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 41, x: 0pt, y: 0pt))[41], #link((page: 49, x: 0pt, y: 0pt))[49], #link((page: 55, x: 0pt, y: 0pt))[55–56], #link((page: 83, x: 0pt, y: 0pt))[83–84]], [Újranevezés #link((page: 17, x: 0pt, y: 0pt))[17], #link((page: 233, x: 0pt, y: 0pt))[233]], [Űrlap #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 44, x: 0pt, y: 0pt))[44], #link((page: 49, x: 0pt, y: 0pt))[49], #link((page: 72, x: 0pt, y: 0pt))[72–73], #link((page: 76, x: 0pt, y: 0pt))[76–77], #link((page: 119, x: 0pt, y: 0pt))[119], #link((page: 152, x: 0pt, y: 0pt))[152]], [Útvonal #link((page: 84, x: 0pt, y: 0pt))[84], #link((page: 144, x: 0pt, y: 0pt))[144], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 178, x: 0pt, y: 0pt))[178], #link((page: 180, x: 0pt, y: 0pt))[180–181], #link((page: 199, x: 0pt, y: 0pt))[199], #link((page: 239, x: 0pt, y: 0pt))[239], #link((page: 248, x: 0pt, y: 0pt))[248]], [Var #link((page: 29, x: 0pt, y: 0pt))[29], #link((page: 57, x: 0pt, y: 0pt))[57], #link((page: 60, x: 0pt, y: 0pt))[60], #link((page: 78, x: 0pt, y: 0pt))[78–79], #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 93, x: 0pt, y: 0pt))[93], #link((page: 201, x: 0pt, y: 0pt))[201], #link((page: 236, x: 0pt, y: 0pt))[236]], [Vite #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 224, x: 0pt, y: 0pt))[224]], [WebSocket #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 155, x: 0pt, y: 0pt))[155], #link((page: 175, x: 0pt, y: 0pt))[175], #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 209, x: 0pt, y: 0pt))[209], #link((page: 211, x: 0pt, y: 0pt))[211], #link((page: 216, x: 0pt, y: 0pt))[216], #link((page: 223, x: 0pt, y: 0pt))[223]], [yield #link((page: 124, x: 0pt, y: 0pt))[124–126], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 131, x: 0pt, y: 0pt))[131], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 192, x: 0pt, y: 0pt))[192], #link((page: 232, x: 0pt, y: 0pt))[232], #link((page: 246, x: 0pt, y: 0pt))[246]], [Zárolás, állapoté #link((page: 129, x: 0pt, y: 0pt))[129–131], #link((page: 133, x: 0pt, y: 0pt))[133], #link((page: 150, x: 0pt, y: 0pt))[150], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 232, x: 0pt, y: 0pt))[232], #link((page: 237, x: 0pt, y: 0pt))[237], #link((page: 246, x: 0pt, y: 0pt))[246]],))
#pagebreak()
#csendes
#v(1fr)
#align(center)[#kor(0, ideg, d: 5mm) #h(3mm) #kor(1, borostyan, d: 5mm) #h(3mm) #kor(2, piros, d: 5mm)
#v(2mm)
#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. A jel megérkezett.]]
#v(1fr)