"""Az adatbázis táblái."""

# #resz alap
from datetime import UTC, datetime

from sqlalchemy import DateTime, ForeignKey, String, TypeDecorator
from sqlalchemy.orm import DeclarativeBase, Mapped, MappedAsDataclass, mapped_column, relationship


def most() -> datetime:
    return datetime.now(UTC)
# #vege


# #resz ido
class Ido(TypeDecorator[datetime]):
    """Mindig UTC. Az SQLite eldobja az időzónát, ezért olvasáskor visszatesszük."""

    impl = DateTime
    cache_ok = True

    def process_bind_param(self, ertek: datetime | None, _):
        return ertek.astimezone(UTC).replace(tzinfo=None) if ertek else None

    def process_result_value(self, ertek: datetime | None, _):
        return ertek.replace(tzinfo=UTC) if ertek else None
# #vege


# #resz ember
class Alap(MappedAsDataclass, DeclarativeBase):
    """Minden tábla közös őse."""


class Ember(Alap):
    __tablename__ = "ember"

    id: Mapped[int] = mapped_column(init=False, primary_key=True)
    nev: Mapped[str]
    email: Mapped[str] = mapped_column(unique=True)
    jelszo: Mapped[str] = mapped_column(repr=False)
    szerep: Mapped[str] = mapped_column(String(12), default="lako")
# #vege


# #resz eset
class Eset(Alap):
    __tablename__ = "eset"

    id: Mapped[int] = mapped_column(init=False, primary_key=True)
    cim: Mapped[str] = mapped_column(String(120))
    hely: Mapped[str] = mapped_column(String(60))
    leiras: Mapped[str]
    bejelento_id: Mapped[int | None] = mapped_column(ForeignKey("ember.id"), default=None)
    felelos_id: Mapped[int | None] = mapped_column(ForeignKey("ember.id"), default=None)
    surgos: Mapped[bool] = mapped_column(default=False)
    allapot: Mapped[str] = mapped_column(String(12), default="uj", index=True)
    kep: Mapped[str] = mapped_column(default="")
    mikor: Mapped[datetime] = mapped_column(Ido, default_factory=most, index=True)
    lezarva: Mapped[datetime | None] = mapped_column(Ido, default=None)
    felelos: Mapped[Ember | None] = relationship(foreign_keys=[felelos_id], init=False, repr=False)
    bejegyzesek: Mapped[list["Bejegyzes"]] = relationship(default_factory=list, repr=False, order_by="Bejegyzes.id")
# #vege


class Bejegyzes(Alap):
    __tablename__ = "bejegyzes"

    id: Mapped[int] = mapped_column(init=False, primary_key=True)
    eset_id: Mapped[int] = mapped_column(ForeignKey("eset.id"), index=True)
    ki: Mapped[str] = mapped_column(String(60))
    szoveg: Mapped[str]
    mikor: Mapped[datetime] = mapped_column(Ido, default_factory=most)


# #resz jegy
class Jegy(Alap):
    """Belépőjegy: a böngészőnél a titok van, itt csak a lenyomata."""

    __tablename__ = "jegy"

    lenyomat: Mapped[str] = mapped_column(String(64), primary_key=True)
    ember_id: Mapped[int] = mapped_column(ForeignKey("ember.id"))
    lejar: Mapped[datetime] = mapped_column(Ido)
# #vege


class Kudarc(Alap):
    """Egy belépési kísérlet. A sikeres kitörli a sajátjait, a többi negyedóra múlva jár le."""

    __tablename__ = "kudarc"

    id: Mapped[int] = mapped_column(init=False, primary_key=True)
    kulcs: Mapped[str] = mapped_column(String(64), index=True)
    mikor: Mapped[datetime] = mapped_column(Ido, default_factory=most)
