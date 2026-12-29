"""A név- és tárgymutató szócikkei: megjelenített alak = keresőminta; minta nélkül a szó maga."""

import re

_E = r"""Ablak, felugró=[Ff]elugró|\brx\.dialog
Adatbázis=[Aa]datbázis
Alembic
Állapot=[Áá]llapotosztály|[Áá]llapotfa|\brx\.State\b
API=\bAPI\b
Aszinkron kezelő=\basync\b|[Aa]szinkron
Billentyű=[Bb]illentyű
Bővítmény=[Bb]ővítmény
Bun=\bBun\b
Cajal, Santiago Ramón y=Cajal
ClassVar
ComponentState
CSS=\bCSS\b
Dash=\bDash\b
Delta=\b[Dd]elt[aá]
Django
Előre kiszámolt lap=\bprerender|[Ee]lőre elkészít
Esemény=[Ee]seményt
FastAPI
Feltöltés, fájlé=[Ff]eltöltés
foreach=\bforeach\b
Ful, a segéd=\bFul\b
Galvani, Luigi=Galvani
Gátlás=[Gg]átlás|\bdebounce\b|\bthrottle\b
Gyorsítótár=[Gg]yorsítótár
Háttéresemény=[Hh]áttéresemény|background=True
Helmholtz, Hermann von=Helmholtz
Horog, React=\b[Hh]orog
HttpOnly
Időzóna=[Ii]dőzón
ImmutableStateError
Index, adatbázisé=\b[Ii]ndex\b
JavaScript
Jelszó=[Jj]elszó
Jogosultság=[Jj]ogosult
JSON
Kapcsolatbontás=[Mm]egszakad|[Úú]jracsatlakoz
Kiadás=[Kk]iadás(?:ok|t|a)\b
Kiszolgáló=[Kk]iszolgáló
Kivétel=[Kk]ivétel
Kontraszt=[Kk]ontraszt
Kulcs, listában=\bkey=
Lapozás=[Ll]apoz
LocalStorage
Lucide
memo=\bmemo\b
Memória=[Mm]emóri
Mérés=[Mm]érés
Mixin
Munkamenet=[Mm]unkamenet
Napló=[Nn]apló
nginx=[Nn]ginx
NiceGUI
Node.js=Node\.js
NoSSRComponent
on_load=\bon_load\b
PostgreSQL
Próba=[Pp]róbák?\b
Pynecone
pytest
Rács=[Rr]ács
Radix
React=\bReact\b
Reakcióidő=[Rr]eakcióidő
Redis
Reflexív=[Rr]eflexív
Reflexkalapács=[Rr]eflexkalapács|[Kk]alapács
rxconfig
SameSite
Saját elem=\brx\.Component\b
scrypt
SharedState
Sherrington, Charles Scott=Sherrington
Sötét mód=[Ss]ötét (?:mód|téma|háttér)
SQLAlchemy
SQLite
Starlette
Streamlit
Süti=\b[Ss]üti|rx\.Cookie
Számított változó=[Ss]zámított
systemd
Szálra tétel=to_thread
Táblázat=[Tt]áblázat
Tailwind
Téma=\brx\.theme|[Tt]éma\b
Titok=[Tt]itk
Trömner, Ernst=Trömner
TypedDict
Újranevezés=\brename\b
Űrlap=[Űű]rlap
Útvonal=[Úú]tvonal
Ügyelet=\bÜgyelet
Var=\brx\.Var\b|\bVar\b
Vite
WebSocket
yield=\byield\b
Zárolás, állapoté=async with self
"""


def _kulcs(n):
    """Magyar betűrend, közelítőleg: ékezet és jel nem számít."""
    return re.sub(r"[^a-z0-9 ]", "", n.lower().translate(str.maketrans("áéíóöőúüű", "aeiooouuu")))


NEVEK = sorted(((n, m or re.escape(n)) for n, _, m in (q.partition("=") for q in _E.strip().split("\n"))), key=lambda x: _kulcs(x[0]))
