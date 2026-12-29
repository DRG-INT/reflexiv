"""Végpontok gépeknek: képek és egy rövid JSON az állapotról."""

# #resz felulet
import re

from starlette.applications import Starlette
from starlette.requests import Request
from starlette.responses import FileResponse, JSONResponse, Response
from starlette.routing import Route

from .adat import esetek, kepek


async def kep(keres: Request) -> Response:
    nev = keres.path_params["nev"]
    ut = kepek.MAPPA / nev
    if not re.fullmatch(r"[0-9a-f]{24}\.jpg", nev) or not ut.is_file():
        return Response(status_code=404)
    return FileResponse(ut, media_type="image/jpeg", headers={"X-Content-Type-Options": "nosniff", "Cache-Control": "public, max-age=31536000, immutable"})


async def helyzet(_: Request) -> JSONResponse:
    nyitott = await esetek.lista("nyitott")
    return JSONResponse({"nyitott": nyitott.ossz, "varo_surgos": await esetek.regota_var(15)})


nyilvanos = Starlette(routes=[Route("/kep/{nev}", kep), Route("/helyzet", helyzet)])
# #vege
