"""Mennyit hazudik a kiszolgáló órája? ut.py marionette-kapu reakcio-kapu"""

import json
import statistics
import subprocess
import sys
import time
from pathlib import Path

from bongeszo import Bongeszo

JATEK = """const g=document.querySelectorAll('button')[arguments[0]], hany=arguments[1], nyom=()=>g.dispatchEvent(new MouseEvent('mousedown',{bubbles:true}));
let n=0; const o=new MutationObserver(()=>{ if(g.dataset.szin=='most'){n++; setTimeout(nyom,200)} else if(g.dataset.szin=='all'){ if(n<hany) setTimeout(nyom,60); else {o.disconnect(); setTimeout(()=>kesz(g.parentElement.innerText),900)} } });
o.observe(g,{attributes:true}); nyom();"""


def fo(marionette: int, cel: int, hany: int = 12) -> None:
    ki = {}
    for rtt in (0, 20, 50, 100, 200):
        p = subprocess.Popen([sys.executable, str(Path(__file__).with_name("kesleltet.py")), str(cel + 100), str(cel), str(rtt / 2)])
        time.sleep(0.6)
        try:
            with Bongeszo(marionette) as b:
                b.nyisd(f"http://127.0.0.1:{cel + 100}/?{rtt}")
                time.sleep(2 + rtt / 50)
                b.js("localStorage.clear(); sessionStorage.clear(); return 1")
                b.nyisd(f"http://127.0.0.1:{cel + 100}/?{rtt}b")
                time.sleep(2 + rtt / 50)
                ki[rtt] = [int(b.varj(JATEK, i, hany).partition("középérték ")[2].partition(" ")[0]) for i in (0, 1)]
                print(rtt, ki[rtt], flush=True)
        finally:
            p.kill()
    print(json.dumps(ki), statistics.mean(v[0] - 200 - r for r, v in ki.items()))
    Path(__file__).with_name("ut.json").write_text(json.dumps({"utanzott_reakcio_ms": 200, "sorok": [{"rtt": r, "kiszolgalo": a, "helyi": h} for r, (a, h) in ki.items()]}, indent=1) + "\n")


if __name__ == "__main__":
    fo(int(sys.argv[1]), int(sys.argv[2]))
