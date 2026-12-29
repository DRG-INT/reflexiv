"""Ugyanaz a számláló négy keretrendszerben: indulás, memória, letöltött bájtok, kattintás. keretek.py marionette-kapu eszkozok-mappaja"""

import json
import os
import statistics
import subprocess
import sys
import time
import urllib.request
from pathlib import Path

from bongeszo import Bongeszo

ITT = Path(__file__).parent
KAPU, VEZETEK = 8420, 8520
KATT = """const hany=arguments[0], idok=[]; const gomb=()=>[...document.querySelectorAll('button')].find(b=>/^(Még|MÉG)$/i.test(b.innerText.trim()));
const ki=()=>{const e=document.getElementById('ki'); return e?e.innerText.trim():''};
const kor=()=>{ if(idok.length>=hany) return kesz(idok); const elott=ki(), t=performance.now(); gomb().click();
 const nez=()=>{ if(ki()!==elott && ki()!==''){ idok.push(performance.now()-t); setTimeout(kor,120) } else setTimeout(nez,0) }; nez(); };
const var_=()=>{ if(gomb() && ki()!=='') setTimeout(kor,600); else setTimeout(var_,20) }; var_();"""
BAJT = "const n=performance.getEntriesByType('navigation')[0]; const r=performance.getEntriesByType('resource'); return [n.transferSize+r.reduce((s,e)=>s+e.transferSize,0), r.length+1]"
KESZ = """const t0=performance.timeOrigin; const v=()=>{ const g=[...document.querySelectorAll('button')].find(b=>/^(Még|MÉG)$/i.test(b.innerText.trim())); if(g && document.getElementById('ki')) kesz(performance.now()); else setTimeout(v,5) }; v();"""


def csalad(pid: int) -> list[int]:
    ki = subprocess.run(["ps", "-axo", "pid=,ppid="], capture_output=True, text=True, check=True).stdout
    parok = [tuple(map(int, s.split())) for s in ki.splitlines()]
    kor, jon = [pid], [pid]
    while jon:
        jon = [p for p, szulo in parok if szulo in jon]
        kor += jon
    return kor


def memoria(pid: int) -> float:
    ki = subprocess.run(["ps", "-o", "rss=", "-p", ",".join(map(str, csalad(pid)))], capture_output=True, text=True, check=False).stdout
    return sum(map(int, ki.split())) / 1024


def elindul(parancs: list[str], mappa: Path, **korny: str) -> tuple[subprocess.Popen, float]:
    t = time.perf_counter()
    p = subprocess.Popen(parancs, cwd=mappa, env=os.environ | korny, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    while True:
        try:
            urllib.request.urlopen(f"http://127.0.0.1:{KAPU}/", timeout=2).read()
            return p, time.perf_counter() - t
        except OSError:
            time.sleep(0.02)
            if time.perf_counter() - t > 200:
                raise


def fo(marionette: int, eszkozok: Path) -> None:
    sz = ITT / "szamlalok"
    o = str(eszkozok / "v/bin")
    keretek = {
        "Reflex": (
            ["reflex", "run", "--env", "prod", "--single-port", "--backend-host", "127.0.0.1", "--backend-port", str(KAPU)],
            sz / "reflex_szamlalo",
            {"REFLEX_API_URL": f"http://localhost:{VEZETEK}"},
        ),
        "Streamlit": (
            [o + "/streamlit", "run", "streamlit_szamlalo.py", "--server.port", str(KAPU), "--server.address", "127.0.0.1", "--server.headless", "true", "--browser.gatherUsageStats", "false"],
            sz,
            {},
        ),
        "NiceGUI": ([o + "/python", "nicegui_szamlalo.py", str(KAPU)], sz, {}),
        "Dash": ([o + "/python", "dash_szamlalo.py", str(KAPU)], sz, {}),
    }
    ki = []
    for nev, (parancs, mappa, korny) in keretek.items():
        p, _ = elindul(parancs, mappa, **korny)  # bemelegítés: a fordítás és a gyorsítótárak ne számítsanak
        p.terminate()
        p.wait()
        time.sleep(1)
        indulas = []
        for i in range(3):
            p, mp = elindul(parancs, mappa, **korny)
            indulas.append(mp)
            if i < 2:
                p.terminate()
                p.wait()
                time.sleep(1)
        sor = {"nev": nev, "indulas_mp": round(statistics.median(indulas), 2)}
        try:
            for rtt in (0, 100):
                v = subprocess.Popen([sys.executable, str(ITT / "kesleltet.py"), str(VEZETEK), str(KAPU), str(rtt / 2)])
                time.sleep(0.6)
                with Bongeszo(marionette) as b:
                    kesz = []
                    for k in range(3):
                        b.nyisd("about:blank")
                        b("WebDriver:Navigate", url=f"http://127.0.0.1:{VEZETEK}/?{nev}{rtt}{k}")
                        kesz.append(b.varj(KESZ))
                        time.sleep(1)
                        if rtt == 0 and k == 0:
                            sor["bajt"], sor["keres"] = b.js(BAJT)
                    idok = b.varj(KATT, 15)
                    sor[f"kattintas_ms_{rtt}"] = round(statistics.median(idok), 1)
                v.kill()
                v.wait()
            sor["memoria_mb"] = round(memoria(p.pid))
        finally:
            p.terminate()
            p.wait()
        time.sleep(1.5)
        print(sor, flush=True)
        ki.append(sor)
    (ITT / "keretek.json").write_text(json.dumps(ki, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")


if __name__ == "__main__":
    fo(int(sys.argv[1]), Path(sys.argv[2]))
