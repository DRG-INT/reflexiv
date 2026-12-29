"""Egy motor és egy munkamenet-gyár az egész programnak."""

# #resz motor
import reflex as rx
from sqlalchemy import event
from sqlalchemy.ext.asyncio import async_sessionmaker, create_async_engine

motor = create_async_engine(str(rx.config.get_config().async_db_url))
Kapcsolat = async_sessionmaker(motor, expire_on_commit=False)


@event.listens_for(motor.sync_engine, "connect")
def _beallit(kapcsolat, _):
    kapcsolat.execute("PRAGMA foreign_keys = ON")
    kapcsolat.execute("PRAGMA journal_mode = WAL")
# #vege
