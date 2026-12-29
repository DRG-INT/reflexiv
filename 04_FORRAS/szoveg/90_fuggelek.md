#A|Puskalap|Amit naponta keresel. A 0.12.1 kiadás szerint.

{TABLA|Állapot|mit akarsz?;ezt írd
látható mező;`nev: str = ""`
rejtett mező;`_titok: str = ""`
állandó, nem megy a böngészőbe;`HATAR: ClassVar[int] = 5`
következő érték;`@rx.var` és `def ossz(self) -> int:`
mindig újraszámolt;`@rx.var(cache=False)`
másik osztály;`await self.get_state(Masik)`
egyetlen értéke;`await self.get_var_value(Masik.nev)`
mindent alaphelyzetbe;`self.reset()`
soronkénti állapot;`sorok: dict[int, bool] = {}`
mindenkinek közös;`class Fal(rx.SharedState)`, `await self._link_to("nev")`}

{TABLA|Események|mit akarsz?;ezt írd
kezelő;`@rx.event`
saját paraméterrel;`on_click=Lap.nyit(7)`
közben mutasd;`yield`
utána ezt is;`return Lap.frissit`
háttérben;`@rx.event(background=True)`, `async with self:`
az új váltsa le a régit;`@rx.event(supersedes=True)`
legfeljebb ennyit;`Lap.ment.throttle(500)`
csend után;`Lap.keres.debounce(300)`
más ne lássa;`Lap.nyit(7).stop_propagation`}

{TABLA|A böngészőnek szóló parancsok|mit akarsz?;ezt írd
másik oldal;`rx.redirect("/lap")`
üzenet;`rx.toast.success("Kész")`
letöltés;`rx.download(data=…, filename="a.csv")`
mező értéke;`rx.set_value("azonosito", "")`
saját JavaScript;`rx.call_script("…", callback=Lap.kapott)`}

{TABLA|Felület|mit akarsz?;ezt írd
ha igen, ha nem;`rx.cond(Lap.van, a, b)`
több ág;`rx.match(Lap.x, ("a", …), ("b", …), …)`
lista;`rx.foreach(Lap.sorok, sor)`
és, vagy, nem;`(a) & (b)`, `(a) | (b)`, `~a`
benne van-e;`Lap.lista.contains("x")`
hossz;`Lap.lista.length()`
telefonon más;`width=["100%", "50%"]`
sötétben más;`rx.color_mode_cond(vilagos, sotet)`
csak itt, a böngészőben;`nyitva = rx.client_state(False)`
közös darab;`@rx.memo`, `rx.Var[str]` paraméterekkel}

{TABLA|Oldalak|mit akarsz?;ezt írd
oldal;`app.add_page(lap, route="/", title="…")`
nyitáskor;`on_load=Lap.betolt`
változó a címben;`route="/eset/[szam]"`
a teljes cím;`self.router.url`
nincs ilyen oldal;`app.add_page(nincs, route="404")`}

{TABLA|Parancssor|mit akarsz?;ezt írd
új program;`reflex init`
fejlesztés;`reflex run`
éles futás;`reflex run --env prod`
csak a kiszolgáló;`reflex run --backend-only`
statikus felület;`reflex export --frontend-only`
séma változása;`reflex db makemigrations`, `reflex db migrate`
név cseréje;`reflex rename ujnev`}

#B|Beállítások|Az `rxconfig.py` és a hozzá tartozó környezeti változók.

Bármelyik beállítás felülírható környezeti változóval: a név nagybetűvel, elé `REFLEX_`. A `redis_url` párja tehát `REFLEX_REDIS_URL`.

{TABLA|Címek és kapuk|név;alapból;mire való
`frontend_port`;3000;a felület kapuja
`backend_port`;8000;a kiszolgáló kapuja, éles módban ugyanaz, mint a felületé
`backend_host`;`0.0.0.0`;melyik hálózaton figyel. Proxy mögött `127.0.0.1`.
`api_url`;`http://localhost:8000`;hol keresi a böngésző a kiszolgálót
`deploy_url`;nincs;a felület nyilvános címe, ha más, mint a kiszolgálóé
`trusted_proxy_hops`;0;hány saját proxy áll előtte
`cors_allowed_origins`;fejlesztéskor bárki;kik kérhetnek más címről}

{TABLA|Állapot és munkamenet|név;alapból;mire való
`state_manager_mode`;`disk`;hol lakjon az állapot; Redisnél magától vált
`redis_url`;nincs;több folyamathoz
`redis_token_expiration`;3600;ennyi másodperc után felejt
`session_token_max_age`;604800;a munkamenet leghosszabb élete
`state_explicit_event_handlers`;nem;csak a megjelölt metódus legyen esemény. Kapcsold be.
`REFLEX_SECRET_KEY`;ideiglenes;az aláíró kulcs. Csak környezetben.
`REFLEX_STATE_SIZE_LIMIT`;1000;ekkora állapot fölött figyelmeztet, kilobájtban}

{TABLA|Felület és fordítás|név;alapból;mire való
`default_color_mode`;`system`;világos, sötét vagy a gépé
`show_built_with_reflex`;nincs megadva;a sarokban lévő felirat
`plugins`;üres;téma, Tailwind, oldaltérkép
`frontend_path`, `backend_path`;üres;ha nem a cím gyökerében él
`react_strict_mode`;igen;fejlesztéskor kétszer futtat, hogy a hibák kijöjjenek}

{TABLA|Működés|név;alapból;mire való
`db_url`, `async_db_url`;nincs;az adatbázis címe
`telemetry_enabled`;igen;használati adatok küldése
`event_loop_blocking_threshold`;0,2;ennyi másodperc megakadásnál szól fejlesztéskor
`transport`;`websocket`;másik lehetőség: `polling`
`REFLEX_LOG_JSON`;nem;gépnek olvasható napló
`GRANIAN_WORKERS`;gépfüggő;a folyamatok száma Redis mellett}

#C|Hibaüzenetek|A leggyakoribbak, a valódi szövegükkel. Mindegyik elő van idézve.

A `06_PELDAK/hibak/hibak.py` mindet kiváltja. Az üzenetekben a változó neve hosszabb, mint itt.

{TABLA|Fordításkor|az üzenet;mit jelent;mit tégy
`VarTypeError: Cannot convert Var … to bool`;`if`, `and`, `or` vagy `not` egy változón;`rx.cond`, illetve `&`, `|`, `~`
`VarTypeError: Cannot iterate over Var`;`for` egy változón;`rx.foreach`
`TypeError: object of type 'ArrayCastedVar' has no len()`;`len()` egy változón;`.length()`
`UntypedVarError: Cannot foreach on untyped var`;`list`, típus nélkül;`list[str]`, `list[Sor]`
`VarAttributeError: … has no attribute 'upper'`;a típus nem ismeri a műveletet;nézd meg a mező típusát
`TypeError: Invalid var passed for prop Button.loading`;rossz típusú tulajdonság;az üzenet megmondja, mit vár
`ValueError: The Button does not take in an 'on_klikk' event trigger`;elírt esemény;az üzenet felsorolja a jókat
`EventHandlerArgTypeMismatchError`;a kezelő mást vár, mint amit az esemény hoz;a paraméter típusa
`EventHandlerValueError: Form field mismatch`;az űrlap mezői és a `TypedDict` eltérnek;a `name` értékek
`BackendVarFormatError: Backend var … exists only on the server`;aláhúzásos mező a felületen;számított változó
`MatchTypeError: Match cases should have the same return types`;az egyik ág elem, a másik szöveg;egyforma ágak
`UntypedComputedVarError: Computed var 'x' must have a type annotation`;hiányzik a `-> int`;írd oda
`MixinVarNameConflictError`;két mixin ugyanazt a nevet hozza;nevezd át az egyiket}

{TABLA|Futás közben|az üzenet;mit jelent;mit tégy
`ImmutableStateError: … is read-only outside of the event that holds its lock`;háttérkezelő a blokkon kívül ír;`async with self:`
`SetUndefinedStateVarError: The state variable 'x' has not been defined`;nem létező mezőbe írsz;vedd föl a mezők közé
`TypeError: 'nev' is a state var of H; assigning it on the class`;osztályon keresztül írsz;a kezelőben `self.nev`
`SessionAuthorizationError`;más fül állapotát írod engedély nélkül;41. fejezet
`Rejected an event websocket from origin`;a proxy elveszti a `Host` fejlécet, vagy más a cím;44. fejezet
`Expected field … to receive type`;rossz típusú érték került a mezőbe;alakítsd át előtte}

{TABLA|Hibaüzenet nélkül|a jelenség;az ok;mit tégy
a gomb semmit nem csinál, a naplóban fordításkor megjelent valami;`on_click=fuggveny()`, sima függvénnyel;`on_click=Lap.kezelo`
kérdőjel ikon a helyén;elírt ikonnév;a fordítás kiírja a hasonlókat
a tulajdonságnak nincs hatása;stílusnak vette, mert nem ismeri;nézd meg a nevét
a szám egyet késik;közönséges objektum belsejét írtad;adatosztály}

#D|Szójegyzék|A könyv szavai, és mellettük az angol, mert a leírásokban azt fogod látni.

{TABLA|Szójegyzék|magyarul;angolul;röviden
adatosztály;dataclass;mezők egy csokorban, kevés kóddal
alállapot;substate;másik állapotból származó állapot
állapot;state;amit a program egy fülről tud
állapotkezelő;state manager;ahol az állapotok laknak
böngészőfül;tab;egy megnyitott lap
bővítmény;plugin;beállításban bekapcsolható kiegészítés
burkoló;wrapper;React-darab Python-osztályban
címke;tag;a HTML egy eleme
delta;delta;csak az, ami megváltozott
elem;component;a felület egy darabja
esemény;event;üzenet arról, hogy történt valami
eseménykezelő;event handler;a függvény, amely fogadja
fék;throttle, debounce;ritkítja az eseményeket
felület;frontend;ami a böngészőben fut
fordítás;compile;a Pythonból készülő JavaScript
fülazonosító;client token;a fül neve a kiszolgálón
háttérkezelő;background event;nem tartja a zárat
háttérmező;backend var;nem megy a böngészőbe
horog;hook;a React belső eseményeihez kapcsol
kapu;port;szám, amelyen egy program figyel
képernyőméret;breakpoint;ahol a lap elrendezést vált
kiszolgáló;backend, server;ahol a Python fut
közös állapot;shared state;több fül látja
kulcs;key;a listasor állandó azonosítója
lenyomat;hash;egyirányú rövid kivonat
memó;memo;egyszer leírt, sokszor használt darab
mixin;mixin;közös mezők külön példányokkal
munkamenet;session;a böngésző és a kiszolgáló kapcsolata
próba;test;gép által végzett ellenőrzés
próbapad;test bench;böngésző nélküli futtató
proxy;reverse proxy;a program előtt álló kiszolgáló
számított változó;computed var;a többi mezőből következik
süti;cookie;a böngésző által visszaküldött adat
szín szerepe;design token;név, amely mögött téma szerinti szín van
tulajdonság;prop;az elem beállítása
útvonal;route;az oldal címe
vándorlás;migration;a séma egy lépése
változó;var;az állapot egy mezője a felületen
zár;lock;egyszerre egy esemény írhat}

#E|Átállás|Régi leírásból mai program. Ami a neten talált példákon a leggyakrabban törik.

A Reflexről szóló cikkek nagy része a 0.4 és a 0.8 közötti kiadásokhoz készült. Ezzel a táblázattal a legtöbbjük lefordítható.

{TABLA|Régi alak, mai alak|régen;ma
`import pynecone as pc`;`import reflex as rx`
`class App(rx.Base)`;adatosztály, vagy pydantic modell
`rx.chakra.button`;`rx.button`, Radix elem
`State.set_nev`, magától készült;saját `@rx.event` kezelő
`rx.background`;`@rx.event(background=True)`
`rx.cached_var`;`@rx.var`, alapból megjegyzi
`app.api.add_api_route(…)`;`rx.App(api_transformer=…)`
`self.router.page.params`;`self.router.url.query_parameters`
`rx.App(theme=rx.theme(…))`;`RadixThemesPlugin(theme=…)`
`rx.Model`, `rx.session()`;SQLAlchemy, 33. fejezet
`rx._x.client_state`;`rx.client_state`
`id="email"` az űrlapban;`name="email"`}

{TABLA|0.9 és 0.10 között|változás;teendő
az állapottároló formája más;minden kiszolgálót egyszerre cserélj
az osztályon írt mező kivétel;`ClassVar`, vagy alapérték a leírásban
a változtatható alapérték másolódik;aki megosztott listára számított, tegye modulszintre}

{TABLA|0.10 és 0.11 között|változás;teendő
élesben csak a saját cím csatlakozhat;`deploy_url`, ha a felület máshol van
a `cors_allowed_origins` alapja szűkült;sorold föl, akit engedsz
a kezelő értéket is adhat vissza a böngészőnek;a véletlen `return` értéket vedd ki}

{TABLA|0.11 és 0.12 között|változás;teendő
aláírt munkamenet;`REFLEX_SECRET_KEY`, és a proxyn a `/_reflex/` út
más fül állapotának írása;`session_token=SessionToken.SYSTEM`
háttérmező a felületen kivétel;számított változó
az űrlap csak a `name` értéket nézi;adj nevet minden mezőnek
a jelölőnégyzet `"on"` értéket küld;ne `True` értékkel hasonlítsd
`httpx` helyett `httpx2` jön vele;vedd föl külön, vagy válts
a `%` és a lista-összehasonlítás a Pythont követi;nézd át, hol számítottál a régire
az `rx.html` és az `rx.markdown` szűr;ha saját programot tettél bele, máshogy kell}

#F|Feladatok|Tizenhat feladat a fejezetek sorrendjében. A megoldások alattuk állnak, és mindegyik lefutott. A tiéd lehet más és ugyanolyan jó.

**1.** *(3)* Írj számlálót, amely nullánál lejjebb nem megy.

**2.** *(5)* Miért rossz ez: `rx.text("Sok" if Lap.n > 10 else "Kevés")`? Javítsd ki.

**3.** *(12)* Mutasd meg egy eset állapotát három külön színű jelvénnyel, és egy negyedikkel arra, amit nem ismersz.

**4.** *(13)* Rajzolj sorszámozott listát, egytől kezdve, és írj a végére annyit: *összesen ennyi*.

**5.** *(15)* Írj űrlapot, amely nem fogad el háromnál rövidebb nevet, és megmondja, miért.

**6.** *(19)* Írd ki tizedesvesszővel egy ár bruttó összegét, kiszolgáló nélkül.

**7.** *(20)* Egy kosárban név szerint vannak a darabszámok. Számold ki az összes darabot úgy, hogy sehol ne kelljen külön frissíteni.

**8.** *(21)* Lapozz ötszáz sort tízesével úgy, hogy a böngészőbe egyszerre csak tíz jusson.

**9.** *(23)* Egy eseménykezelő ezer sorból egynek a nevét írja át. Csökkentsd a delta méretét.

**10.** *(26)* Írj mentést, amely azonnal kiírja: *mentem*, és a végén: *kész*.

**11.** *(27)* Írj visszaszámlálót tíztől nulláig, amelyet közben meg lehet állítani.

**12.** *(28)* Írj *mutasd a jelszót* gombot, amelyről a kiszolgáló nem értesül.

**13.** *(31)* Két fül közösen szavaz. Mindkettőn azonnal látsszon az állás.

**14.** *(39)* Van egy kezelőd, amely töröl egy bejegyzést a száma alapján. Mit kell megnéznie, mielőtt töröl?

**15.** *(42)* Belépés után a program a `tovabb` paraméterben kapott címre küld. Írd meg az ellenőrzést.

**16.** *(43)* Írj próbát az első feladathoz.

## Megoldások

~~~pythonuj|1. és 16. A számláló és a próbája. A gomb letiltása is jó, de a kezelő akkor is ellenőrizzen.
class Szam(rx.State):
    n: int = 0

    @rx.event
    def le(self):
        self.n = max(0, self.n - 1)

    @rx.event
    def fel(self):
        self.n += 1


def test_nem_megy_nulla_ala():
    ful = Ful(csendes=True)
    ful(Szam.fel, Szam.le, Szam.le)
    assert ful.latja(Szam.n) == 0


test_nem_megy_nulla_ala()
~~~

~~~python|2. Az `if` fordításkor fut, a változónak akkor még nincs értéke. A döntést a böngészőnek kell átadni.
rx.text(rx.cond(Szam.n > 10, "Sok", "Kevés"))
▸ jsx(RadixThemesText,{as:"p"},((Szam.n > 10) ? "Sok" : "Kevés"))
~~~

~~~python|3. Az utolsó tag az, amit nem ismerünk. A felirat is ott van, a szín csak segít.
class Eset(rx.State):
    allapot: str = "uj"
    nevek: list[str] = []


rx.match(
    Eset.allapot,
    ("uj", rx.badge("Új", color_scheme="ruby")),
    ("folyamatban", rx.badge("Folyamatban", color_scheme="amber")),
    ("kesz", rx.badge("Kész", color_scheme="grass")),
    rx.badge(Eset.allapot, color_scheme="gray"),
)
▸ jsx(Fragment,{},(() => {
▸   switch (JSON.stringify(Eset.allapot)) {
▸     case JSON.stringify("uj"):
▸       return jsx(RadixThemesBadge,{color:"ruby"},"Új");
▸       break;
▸     case JSON.stringify("folyamatban"):
▸       return jsx(RadixThemesBadge,{color:"amber"},"Folyamatban");
▸       break;
▸     case JSON.stringify("kesz"):
▸       return jsx(RadixThemesBadge,{color:"grass"},"Kész");
▸       break;
▸     default:
▸       return jsx(RadixThemesBadge,{color:"gray"},Eset.allapot);
▸       break;
▸   }
▸ })())
~~~

~~~python|4. A sorszám nullától indul, ezért kell a plusz egy.
rx.vstack(
    rx.foreach(Eset.nevek, lambda n, i: rx.text(i + 1, ". ", n)),
    rx.text("összesen ", Eset.nevek.length()),
)
▸ jsx(RadixThemesFlex,{align:"start",className:"rx-Stack",direction:"column",gap:"3"},Array.prototype.map.call(Eset.nevek ?? [],((n,i)=>(jsx(RadixThemesText,{as:"p",key:i},(i + 1),". ",n)))),jsx(RadixThemesText,{as:"p"},"összesen ",Eset.nevek.length))
~~~

~~~python|5. A hibát mező őrzi. A böngésző `min_length` ellenőrzése mellé ez akkor is kell.
class Nev(rx.State):
    hiba: str = ""

    @rx.event
    def kuld(self, lap: dict[str, str]):
        rovid = len(lap.get("nev", "").strip()) < 3
        self.hiba = "Legalább három betű kell." if rovid else ""


Ful()(Nev.kuld({"nev": " B "}))
▸ delta: Nev {"hiba": "Legalább három betű kell."}
~~~

~~~python|6. A böngésző saját formázója tudja a magyar írásmódot.
class Ar(rx.State):
    netto: int = 1500


rx.Var(f"new Intl.NumberFormat('hu-HU', {{maximumFractionDigits: 1}}).format({Ar.netto * 1.27!s})").to(str)
▸ new Intl.NumberFormat('hu-HU', {maximumFractionDigits: 1}).format((Ar.netto * 1.27))
~~~

~~~python|7. Számított változó. A Reflex tudja, hogy a `kosar` mezőtől függ.
class Kosar(rx.State):
    kosar: dict[str, int] = {}

    @rx.var
    def ossz(self) -> int:
        return sum(self.kosar.values())

    @rx.event
    def tesz(self, mit: str):
        self.kosar[mit] = self.kosar.get(mit, 0) + 1


ful = Ful()
ful(Kosar.tesz("izzó"), Kosar.tesz("izzó"), Kosar.tesz("zár"))
▸ delta: Kosar {"kosar": {"izzó": 1}, "ossz": 1}
▸ delta: Kosar {"kosar": {"izzó": 2}, "ossz": 2}
▸ delta: Kosar {"kosar": {"izzó": 2, "zár": 1}, "ossz": 3}
~~~

~~~python|8. A teljes lista aláhúzás mögött, a szelet számított változóban.
class Lapok(rx.State):
    _mind: list[int] = list(range(500))
    lap: int = 0

    @rx.var
    def latszik(self) -> list[int]:
        return self._mind[self.lap * 10 : self.lap * 10 + 10]

    @rx.event
    def tovabb(self):
        self.lap = min(self.lap + 1, (len(self._mind) - 1) // 10)


Ful()(Lapok.tovabb)
▸ delta: Lapok {"lap": 1, "latszik": [10, 11, 12, 13, 14, 15, 16, 17, 18, 19]}
~~~

**9.** Három jó út van: a nevek külön szótárba, lapozás, vagy a teljes lista rejtett mezőbe. Az első akkor jó, ha minden sornak látszania kell.

~~~python|10. A `yield` a kezelő közepén küld.
class Ment(rx.State):
    uzenet: str = ""

    @rx.event
    async def ment(self):
        self.uzenet = "mentem"
        yield
        self.uzenet = "kész"


Ful()(Ment.ment)
▸ delta: Ment {"uzenet": "mentem"}
▸ delta: Ment {"uzenet": "kész"}
~~~

~~~python|11. Minden körben friss állapotot nézünk, ezért a megállítás a következő másodpercben hat.
import asyncio


class Ora(rx.State):
    n: int = 0
    megy: bool = False

    @rx.event(background=True)
    async def indul(self, mp: float = 1.0):
        async with self:
            if self.megy:
                return
            self.n, self.megy = 10, True
        while True:
            await asyncio.sleep(mp)
            async with self:
                if self.megy:
                    self.n -= 1
                    self.megy = self.n > 0
                if not self.megy:
                    return

    @rx.event
    def allj(self):
        self.megy = False


ful = Ful()
ful(Ora.indul(0.04))
ful.varj(0.1)
ful(Ora.allj)
ful.varj(0.1)
▸ delta: Ora {"n": 10, "megy": true}
▸ delta: Ora {"n": 9, "megy": true}
▸ delta: Ora {"n": 8, "megy": true}
▸ delta: Ora {"megy": false}
~~~

~~~python|12. Böngészőoldali állapot. A kattintásból nem lesz esemény.
latszik = rx.client_state(False)

rx.hstack(
    rx.input(name="jelszo", type=rx.cond(latszik.value, "text", "password")),
    rx.button("Mutasd", type="button", on_click=latszik.set(lambda x: ~x)),
)
▸ jsx(RadixThemesFlex,{align:"start",className:"rx-Stack",direction:"row",gap:"3"},jsx(RadixThemesTextField.Root,{css:({ ["&:where(:has(> input:is([hidden], [type=hidden i])))"] : ({ ["display"] : "none" }) }),name:"jelszo",type:(cs$0RxClientState ? "text" : "password")},),jsx(RadixThemesButton,{onClick:((_e) => (((...args) => ((() => (cs$0RxClientStateSet(((prev0RxClientStateArg) => !(prev0RxClientStateArg)))))(({ ["button"] : _e?.["button"], ["buttons"] : _e?.["buttons"], ["client_x"] : _e?.["clientX"], ["client_y"] : _e?.["clientY"], ["alt_key"] : _e?.["altKey"], ["ctrl_key"] : _e?.["ctrlKey"], ["meta_key"] : _e?.["metaKey"], ["shift_key"] : _e?.["shiftKey"], ["detail"] : _e?.["detail"] }), ...args)))(_e))),type:"button"},"Mutasd"))
~~~

~~~python|13. Közös állapot. A `_link_to` után a fül minden szavazatról értesül.
class Szavazas(rx.SharedState):
    igen: int = 0

    @rx.event
    async def szavaz(self):
        kozos = self if self._linked_to else await self._link_to("lift")
        kozos.igen += 1


egyik, masik = Ful(nev="egyik"), Ful(nev="másik")
egyik(Szavazas.szavaz)
masik(Szavazas.szavaz)
▸ [egyik] delta: Szavazas {"igen": 1}
▸ [másik] delta: Szavazas {"igen": 2}
▸ [egyik] delta: Szavazas {"igen": 2}
~~~

**14.** Három dolgot. Be van-e lépve, az adatbázis szerint. Az övé-e a bejegyzés, vagy van-e joga máséhoz. Létezik-e még. Ha az első kettő közül bármelyik nem, ugyanazt a választ adja, mint amikor nem létezik, így a számokat sem lehet végigpróbálgatni.

~~~python|15. Csak saját útvonal jó, rejtett jelek nélkül. Minden más helyett a kezdőlap.
def hova(tovabb: str) -> str:
    jo_eleje = tovabb.startswith("/") and not tovabb.startswith("//")
    tiszta = "\\" not in tovabb and tovabb.isprintable()
    return tovabb if jo_eleje and tiszta else "/"


[hova(t) for t in ("/eset/7", "//mas.example", "/\t/mas.example", "javascript:alert(1)")]
▸ ['/eset/7', '/', '/', '/']
~~~
