"""Az ábraszínek ellenőrzése színtévesztő szemmel (Machado és mtsai, 2009) és kontrasztra. szinproba.py #hex,#hex… [#háttér]"""

import itertools
import sys

M = {
    "ép": ((1, 0, 0), (0, 1, 0), (0, 0, 1)),
    "protanóp": ((0.152286, 1.052583, -0.204868), (0.114503, 0.786281, 0.099216), (-0.003882, -0.048116, 1.051998)),
    "deuteranóp": ((0.367322, 0.860646, -0.227968), (0.280085, 0.672501, 0.047413), (-0.01182, 0.04294, 0.968881)),
    "tritanóp": ((1.255528, -0.076749, -0.178779), (-0.078411, 0.930809, 0.147602), (0.004733, 0.691367, 0.3039)),
}


def lin(h):
    v = [int(h[i : i + 2], 16) / 255 for i in (1, 3, 5)]
    return [x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in v]


def szor(m, v):
    return [min(1, max(0, sum(a * b for a, b in zip(s, v, strict=True)))) for s in m]


def oklab(v):
    r, g, b = v
    a = [
        (0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b) ** (1 / 3),
        (0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b) ** (1 / 3),
        (0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b) ** (1 / 3),
    ]
    L, m, s = a
    return (0.2104542553 * L + 0.793617785 * m - 0.0040720468 * s, 1.9779984951 * L - 2.428592205 * m + 0.4505937099 * s, 0.0259040371 * L + 0.7827717662 * m - 0.808675766 * s)


def tav(a, b, m):
    x, y = oklab(szor(m, lin(a))), oklab(szor(m, lin(b)))
    return 100 * sum((p - q) ** 2 for p, q in zip(x, y, strict=True)) ** 0.5


def kontraszt(a, b):
    f = sorted((0.2126 * r + 0.7152 * g + 0.0722 * k for r, g, k in (lin(a), lin(b))), reverse=True)
    return (f[0] + 0.05) / (f[1] + 0.05)


def main():
    P, hat = sys.argv[1].split(","), sys.argv[2] if len(sys.argv) > 2 else "#fbf8f1"
    rossz = 0
    for n, m in M.items():
        t = {(a, b): tav(a, b, m) for a, b in itertools.combinations(P, 2)}
        k = min(t, key=t.get)
        kell = 15 if n == "ép" else 8
        rossz += t[k] < kell
        print(f"{n:11} legközelebbi pár {k[0]} {k[1]}: {t[k]:5.1f} (kell {kell})")
    print("kontraszt a papíron:", *(f"{p} {kontraszt(p, hat):.1f}" for p in P))
    sys.exit(bool(rossz))


if __name__ == "__main__":
    main()
