"""A könyv számítógépes jelenetei Blenderrel (Cycles): reflexkalapács csap egy billentyűre, és az idegív fölvillan.
Futtatás: blender -b -P render3d.py -- nev1 nev2 [--gyors]"""

import math
import os
import random
import sys

import bpy
from mathutils import Matrix, Vector

KOD = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(os.path.dirname(os.path.dirname(KOD)), "03_KEPEK_RENDEREK")
ARG = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
GYORS = "--gyors" in ARG
rnd = random.Random(7)


# ---------- alapok ----------
def uj(w=1760, h=2460, minta=96):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    try:
        p = bpy.context.preferences.addons["cycles"].preferences
        p.compute_device_type = "METAL"
        p.get_devices()
        for d in p.devices:
            d.use = d.type == "METAL"
        s.cycles.device = "GPU"
    except Exception as e:
        print("CPU:", e)
    s.cycles.samples = 32 if GYORS else minta
    s.cycles.use_denoising = True
    s.cycles.max_bounces = 8
    s.cycles.transparent_max_bounces = 16
    s.cycles.volume_bounces = 1
    s.cycles.sample_clamp_indirect = 4
    s.render.resolution_x, s.render.resolution_y = w, h
    s.render.resolution_percentage = 40 if GYORS else 100
    s.render.image_settings.file_format = "JPEG"
    s.render.image_settings.quality = 94
    s.view_settings.view_transform = "AgX"
    s.view_settings.look = "AgX - Medium High Contrast"
    s.world = bpy.data.worlds.new("V")
    s.world.use_nodes = True
    rnd.seed(7)
    return s


def anyag(nev, szin, durva=0.85, zaj=0.0, skala=3.0, szin2=None, bump=0.0, fem=0.0, emi=None, ero=0.0, nyujt=(1, 1, 1), tav=0.1):
    """Fizikai anyag zajos színnel és domborzattal; nyujt: a zaj tengelyenkénti sűrűsége."""
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*szin, 1)
    b.inputs["Roughness"].default_value = durva
    b.inputs["Metallic"].default_value = fem
    if emi:
        b.inputs["Emission Color"].default_value = (*emi, 1)
        b.inputs["Emission Strength"].default_value = ero
    if zaj or bump:
        tc, mp = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeMapping")
        mp.inputs["Scale"].default_value = nyujt
        li.new(tc.outputs["Object"], mp.inputs["Vector"])
    if zaj:
        t = n.new("ShaderNodeTexNoise")
        t.inputs["Scale"].default_value = skala
        t.inputs["Detail"].default_value = 9
        t.inputs["Roughness"].default_value = 0.65
        li.new(mp.outputs["Vector"], t.inputs["Vector"])
        r = n.new("ShaderNodeValToRGB")
        r.color_ramp.elements[0].position = 0.5 - zaj / 2
        r.color_ramp.elements[1].position = 0.5 + zaj / 2
        r.color_ramp.elements[0].color = (*(szin2 or [c * 0.5 for c in szin]), 1)
        r.color_ramp.elements[1].color = (*szin, 1)
        li.new(t.outputs["Fac"], r.inputs["Fac"])
        li.new(r.outputs["Color"], b.inputs["Base Color"])
    if bump:
        t2 = n.new("ShaderNodeTexNoise")
        t2.inputs["Scale"].default_value = skala * 5
        t2.inputs["Detail"].default_value = 8
        li.new(mp.outputs["Vector"], t2.inputs["Vector"])
        bu = n.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = bump
        bu.inputs["Distance"].default_value = tav
        li.new(t2.outputs["Fac"], bu.inputs["Height"])
        li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def halo(nev, v, f, m, sima=False):
    me = bpy.data.meshes.new(nev)
    me.from_pydata([tuple(map(float, x)) for x in v], [], f)
    me.update()
    if sima:
        for p in me.polygons:
            p.use_smooth = True
    o = bpy.data.objects.new(nev, me)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def kocka(x, y, z, a, b, h, m, w=0.0):
    v = [(x + s * a / 2, y + t * b / 2, zz) for zz in (z, z + h) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    o = halo("kocka", v, [(3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)], m)
    if w:
        k = o.modifiers.new("b", "BEVEL")
        k.width, k.segments = w, 2
    return o


def henger(x, y, z, r, h, m, r2=None, n=32, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=h, location=(x, y, z + h / 2), rotation=rot)
    o = bpy.context.object
    o.data.materials.append(m)
    for p in o.data.polygons:
        p.use_smooth = len(p.vertices) == 4
    return o


def rudak(nev, vonalak, r, m):
    """Sok vékony rúd egyetlen görbeként."""
    c = bpy.data.curves.new(nev, "CURVE")
    c.dimensions, c.bevel_depth, c.bevel_resolution = "3D", r, 1
    for L in vonalak:
        s = c.splines.new("POLY")
        s.points.add(len(L) - 1)
        for p, q in zip(s.points, L, strict=True):
            p.co = (*q, 1)
    o = bpy.data.objects.new(nev, c)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def nap(az, mag, ero=4.0, szin=(1, 0.95, 0.85), szog=0.5):
    """az: azimut a +y iránytól jobbra, fok; mag: magasság, fok."""
    d = bpy.data.lights.new("nap", "SUN")
    d.energy, d.color, d.angle = ero, szin, math.radians(szog)
    o = bpy.data.objects.new("nap", d)
    a, e = math.radians(az), math.radians(mag)
    v = Vector((math.sin(a) * math.cos(e), math.cos(a) * math.cos(e), math.sin(e)))
    o.rotation_euler = v.to_track_quat("Z", "Y").to_euler()
    o.visible_glossy = szog < 20  # a széles kitöltő fény ne látsszon korongként az üvegen
    bpy.context.scene.collection.objects.link(o)


def pont(x, y, z, w, szin=(1, 0.6, 0.3), r=0.1, tukor=True):
    d = bpy.data.lights.new("l", "POINT")
    d.energy, d.color, d.shadow_soft_size = w, szin, r
    o = bpy.data.objects.new("l", d)
    o.location = (x, y, z)
    o.visible_camera, o.visible_transmission, o.visible_glossy = False, False, tukor
    bpy.context.scene.collection.objects.link(o)


def kamera(hely, cel, mm=35, fst=None, tav=None, fel=0.0, old=0.0):
    d = bpy.data.cameras.new("k")
    d.lens, d.clip_end, d.sensor_fit, d.shift_y, d.shift_x = mm, 200000, "HORIZONTAL", fel, old
    if fst:
        d.dof.use_dof = True
        d.dof.aperture_fstop = fst
        d.dof.focus_distance = tav or (Vector(hely) - Vector(cel)).length
    o = bpy.data.objects.new("k", d)
    o.location = hely
    o.rotation_euler = (Vector(hely) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o


def lampa(x, y, z, w, meret, szin, cel=(0, 2, 0)):
    """Puha fényű lap, amely a fémen hosszú, tiszta csillogást ad."""
    d = bpy.data.lights.new("lap", "AREA")
    d.energy, d.color, d.shape, d.size, d.size_y = w, szin, "RECTANGLE", *meret
    o = bpy.data.objects.new("lap", d)
    o.location = (x, y, z)
    o.rotation_euler = (Vector((x, y, z)) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    o.visible_camera = False
    bpy.context.scene.collection.objects.link(o)


# ---------- a jelenet darabjai ----------
SOROK = ("0123456789ÖÜÓ", "QWERTZUIOPŐÚ", "ASDFGHJKLÉÁŰ", "ÍYXCVBNM,.-")
BETU = os.path.join(os.path.dirname(KOD), "betuk", "RecursiveSans-Bold.ttf")
JEL, TENGER, BOROSTYAN, KREM = (0.80, 0.035, 0.10), (0.05, 0.50, 0.44), (1.0, 0.42, 0.06), (0.86, 0.78, 0.62)


def billentyu(x, y, z, m, jel="", mj=None, meret=1.0):
    """Billentyűsapka: fölfelé keskenyedő, lekerekített hasáb, rajta a betűje."""
    a, b, h = 0.47 * meret, 0.36 * meret, 0.46
    V = [(s * a, t * a, 0) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))] + [(s * b, t * b + 0.03, h) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    o = halo("bill", V, [(3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)], m, True)
    o.location = (x, y, z)
    k = o.modifiers.new("b", "BEVEL")
    k.width, k.segments = 0.085, 4
    if jel:
        c = bpy.data.curves.new("jel", "FONT")
        c.body, c.size, c.extrude, c.align_x, c.align_y = jel, 0.36, 0.004, "CENTER", "CENTER"
        c.font = BETUK[0] if BETUK else bpy.data.fonts.load(BETU)
        if not BETUK:
            BETUK.append(c.font)
        t = bpy.data.objects.new("jel", c)
        t.location = (x - 0.08, y + 0.07, z + h + 0.001)
        t.data.materials.append(mj)
        bpy.context.scene.collection.objects.link(t)


BETUK = []


def billentyuzet(piros="R", mely=0.10):
    """Négy betűsor és körülöttük jeltelen billentyűk; a piros le van nyomva. Visszaadja a piros helyét."""
    BETUK.clear()
    sotet = anyag("sapka", (0.022, 0.026, 0.085), 0.42, 0.5, 9.0, (0.016, 0.019, 0.066), 0.12, tav=0.004)
    felir = anyag("felirat", (0.30, 0.33, 0.62), 0.6)
    pir = anyag("piros", JEL, 0.35, emi=(1.0, 0.03, 0.10), ero=0.55)
    krem = anyag("kremfel", (1, 0.93, 0.80), 0.5, emi=(1, 0.80, 0.55), ero=2.2)
    kocka(0, 0, -0.5, 60, 60, 0.42, anyag("lap", (0.006, 0.007, 0.022), 0.6))
    hely = None
    for j in range(-7, 12):
        for i in range(-13, 14):
            x, y = i * 1.06 + (j % 4) * 0.27 - 0.6, -j * 1.06
            sor = SOROK[j] if 0 <= j < 4 else ""
            jel = sor[i + 5] if 0 <= i + 5 < len(sor) else ""
            if jel == piros:
                hely = (x, y, -mely)
                billentyu(x, y, -mely, pir, jel, krem)
            else:
                billentyu(x, y, 0, sotet, jel, felir)
    return hely


def ut(P, n=240):
    """Sima görbe a megadott pontokon át (Catmull-Rom)."""
    P = [Vector(p) for p in P]
    P = [P[0] * 2 - P[1], *P, P[-1] * 2 - P[-2]]
    ki = []
    for i in range(1, len(P) - 2):
        a, b, c, d = P[i - 1 : i + 3]
        for k in range(n // (len(P) - 3)):
            t = k / (n // (len(P) - 3))
            ki.append(0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t**3))
    return [*ki, P[-2]]


def gorbe(nev, vonalak, r, m):
    """Csövek változó vastagsággal: a pontok (hely, szorzó) párok."""
    c = bpy.data.curves.new(nev, "CURVE")
    c.dimensions, c.bevel_depth, c.bevel_resolution, c.use_fill_caps = "3D", r, 6, True
    for L in vonalak:
        s = c.splines.new("POLY")
        s.points.add(len(L) - 1)
        for p, (q, v) in zip(s.points, L, strict=True):
            p.co, p.radius = (*q, 1), v
    o = bpy.data.objects.new(nev, c)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)


def rost(P, szin, r=0.13, szem=0.62, koz=0.10, ero=7.0, jel=None, fenyes=1.0):
    """Velőshüvelyes idegrost: izzó tengely, rajta áttetsző szemek. jel: hányadik résnél jár az ingerület (0..1)."""
    U = ut(P)
    hossz = [0.0]
    for a, b in zip(U, U[1:], strict=False):
        hossz.append(hossz[-1] + (b - a).length)

    def pontja(t):
        for i in range(len(U) - 1):
            if hossz[i + 1] >= t:
                q = (t - hossz[i]) / max(hossz[i + 1] - hossz[i], 1e-6)
                return U[i].lerp(U[i + 1], q)
        return U[-1]

    db = int(hossz[-1] / (szem + koz))
    lep = hossz[-1] / db
    szemek = []
    for k in range(db):
        a, h = k * lep + koz / 2, lep - koz
        szemek.append([(pontja(a + h * i / 14), 0.42 + 0.58 * min(1, 1.9 * math.sin(math.pi * i / 14)) ** 0.7) for i in range(15)])
    huvely = anyag("huvely", tuple(0.68 * c + 0.32 * k for c, k in zip(szin, KREM, strict=True)), 0.22, emi=szin, ero=0.35 * fenyes)
    b = huvely.node_tree.nodes["Principled BSDF"]
    b.inputs["Subsurface Weight"].default_value = 0.6
    b.inputs["Subsurface Radius"].default_value = (0.25, 0.12, 0.10)
    b.inputs["Coat Weight"].default_value = 0.6
    gorbe("szemek", szemek, r, huvely)
    gorbe("tengely", [[(p, 1) for p in U]], r * 0.36, anyag("tengely", szin, 0.4, emi=szin, ero=ero * fenyes))
    if jel is not None:
        k = round(jel * db) * lep
        p = pontja(k)
        bpy.ops.mesh.primitive_uv_sphere_add(radius=r * 1.15, location=p)
        bpy.context.object.data.materials.append(anyag("szikra", (1, 1, 1), 0.3, emi=(1.0, 0.72, 0.40), ero=60))
        pont(*p, 260, (1.0, 0.55, 0.28), 0.12)
    return U


def agak(p, irany, hossz, r, melyseg, ki):
    """Nyúlványfa: egyre vékonyodó, elágazó vonalak."""
    L, v = [(p, r)], irany.normalized()
    n = 7
    for i in range(1, n + 1):
        v = (v + Vector([rnd.gauss(0, 0.17) for _ in range(3)])).normalized()
        p = p + v * hossz / n
        L.append((p, r * (1 - 0.45 * i / n)))
    ki.append(L)
    if melyseg:
        for s in (-1, 1) if rnd.random() < 0.88 else (-1, 0, 1):
            t = v.cross(Vector((rnd.uniform(-0.4, 0.4), 1, rnd.uniform(-0.4, 0.4)))).normalized()
            agak(p, v + t * s * rnd.uniform(0.45, 0.85), hossz * rnd.uniform(0.62, 0.86), r * 0.56, melyseg - 1, ki)


def sejt(hely, r, m, irany, db=9, hossz=1.5, melyseg=3, mag=None, terul=1.0):
    """Idegsejt: egyenetlen test és körülötte nyúlványfák az irany körül."""
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=5, radius=r, location=hely)
    o = bpy.context.object
    for p in o.data.polygons:
        p.use_smooth = True
    o.data.materials.append(m)
    t = bpy.data.textures.new("d", "CLOUDS")
    t.noise_scale = r * 1.1
    d = o.modifiers.new("d", "DISPLACE")
    d.texture, d.strength = t, r * 0.55
    ki, i0 = [], Vector(irany).normalized()
    old = i0.cross(Vector((0, 1, 0))).normalized()
    for k in range(db):
        f = (k / (db - 1) - 0.5) * 2 * 1.45 * terul + rnd.uniform(-0.1, 0.1)
        v = i0 * math.cos(f) + old * math.sin(f) + Vector((0, rnd.uniform(-0.45, 0.45), 0))
        agak(Vector(hely) + v.normalized() * r * 0.75, v, hossz * rnd.uniform(0.8, 1.15), r * 0.30, melyseg, ki)
    gorbe("nyulvanyok", ki, 1.0, m)
    if mag:
        bpy.ops.mesh.primitive_uv_sphere_add(radius=r * 0.30, location=(hely[0], hely[1] - r * 0.95, hely[2]))
        bpy.context.object.data.materials.append(anyag("mag", mag, 0.3, emi=mag, ero=9))


def kalapacs(hegy, dol=24, fordul=12, nyel=9.0, m=1.55):
    """Trömner-féle reflexkalapács; hegy: hol ér le a gumi. A nyél jobbra fölfelé megy ki a képből."""
    elobb = set(bpy.data.objects)
    acel = anyag("acel", (0.78, 0.80, 0.86), 0.16, fem=1.0)
    matt = anyag("matt", (0.72, 0.74, 0.80), 0.42, 0.3, 30, (0.60, 0.62, 0.70), fem=0.85, nyujt=(1, 14, 14))
    gumi = anyag("gumi", (0.010, 0.010, 0.014), 0.55)
    for z, r, h, a, r2 in ((0.16, 0.20, 0.20, gumi, 0.21), (0.36, 0.27, 0.07, acel, None), (0.43, 0.235, 0.62, matt, None), (1.05, 0.27, 0.07, acel, None), (1.12, 0.13, 0.16, gumi, 0.12)):
        q = henger(0, 0, z, r, h, a, r2, 64)
        k = q.modifiers.new("b", "BEVEL")
        k.width, k.segments, k.limit_method = 0.02, 3, "ANGLE"
    for z, r in ((0.17, 0.198), (1.28, 0.118)):
        bpy.ops.mesh.primitive_uv_sphere_add(segments=48, ring_count=24, radius=r, location=(0, 0, z))
        bpy.context.object.data.materials.append(gumi)
        for p in bpy.context.object.data.polygons:
            p.use_smooth = True
    nyelt = [((0.2 + nyel * i / 40, 0, 0.74), 0.55 + (0.85 * max(0, (i / 40 - 0.42) / 0.58) ** 0.6 if i > 16 else 0)) for i in range(41)]
    gorbe("nyel", [[(Vector(p), v) for p, v in nyelt]], 0.13, acel)
    e = bpy.data.objects.new("kalapacs", None)
    bpy.context.scene.collection.objects.link(e)
    for q in set(bpy.data.objects) - elobb - {e}:
        q.parent = e
    e.location, e.scale = hegy, (m, m, m)
    e.rotation_euler = (Matrix.Rotation(math.radians(fordul), 3, "Z") @ Matrix.Rotation(math.radians(-dol), 3, "Y")).to_euler()


def hatter(ero=0.22):
    v = bpy.context.scene.world.node_tree.nodes["Background"]
    v.inputs[0].default_value, v.inputs[1].default_value = (0.030, 0.038, 0.16, 1), ero
    halo("fal", [(-60, 26, -20), (60, 26, -20), (60, 26, 60), (-60, 26, 60)], [(0, 1, 2, 3)], anyag("fal", (0.020, 0.024, 0.095), 0.95, 0.8, 0.10, (0.010, 0.012, 0.052)))


def tavoli(n=7, ero=0.25):
    """Halvány, életlen idegsejtek a háttérben."""
    for k in range(n):
        m = anyag(f"tavoli{k}", (0.035, 0.042, 0.17), 0.7, emi=(0.16, 0.19, 0.75), ero=ero * rnd.uniform(0.5, 1.2) * 0.35)
        a = rnd.uniform(0, 6.28)
        sejt((rnd.uniform(-9, 9), rnd.uniform(9, 18), rnd.uniform(3, 15)), rnd.uniform(0.35, 0.6), m, (math.cos(a), 0.01, math.sin(a)), 8, 2.4, 3)


def fenyek(ero=1.0):
    lampa(-7, -6, 11, 520 * ero, (3, 9), (0.62, 0.68, 1.0), (0, 0, 1))
    lampa(9, -2, 9, 620 * ero, (2.5, 8), (1.0, 0.80, 0.62), (0, 0, 1))
    lampa(0, 9, 10, 420 * ero, (10, 3), (0.55, 0.60, 1.0), (0, 0, 1))


def csillogas(h):
    """Két fénylap a kalapácsnak: az acél csak azt mutatja, amit lát."""
    lampa(h[0] + 5, h[1] - 6, 4.5, 260, (1.2, 6), (1.0, 0.90, 0.80), (h[0] + 1, h[1], 1.6))
    lampa(h[0] - 3.5, h[1] - 6.5, 3.2, 170, (3.5, 5), (0.86, 0.90, 1.0), (h[0] - 0.3, h[1], 1.4))


def iv(h, jel=0.36, m=1.0):
    """A reflexív: piros rost föl a sejtig, türkiz vissza. h: a leütött billentyű helye."""
    x, y, z = h[0], h[1], h[2] + 0.2
    csucs = Vector((x - 0.35 * m, y + 1.3, 5.6 * m))
    rost([(x - 0.30, y + 0.36, z), (x - 1.15 * m, y + 0.75, 0.95 * m), (x - 2.45 * m, y + 1.0, 2.5 * m), (x - 2.25 * m, y + 1.2, 4.45 * m), csucs - Vector((0.36, 0, 0.05))], JEL, 0.135, jel=jel)
    rost([csucs + Vector((0.36, 0, -0.10)), (x + 1.65 * m, y + 1.7, 4.75 * m), (x + 2.05 * m, y + 1.8, 2.9 * m), (x + 1.15 * m, y + 1.2, 1.05 * m), (x + 0.34, y + 0.40, z)], TENGER, 0.115)
    m1 = anyag("sejt", (0.62, 0.56, 0.86), 0.35, 0.5, 3, (0.42, 0.38, 0.75), emi=(0.35, 0.32, 0.95), ero=0.55)
    m1.node_tree.nodes["Principled BSDF"].inputs["Subsurface Weight"].default_value = 0.4
    sejt(csucs, 0.42, m1, (0.05, 0, 1), 9, 1.05, 3, BOROSTYAN, 0.92)
    pont(csucs[0], csucs[1] - 1.0, csucs[2] + 0.2, 60, (1.0, 0.62, 0.30), 0.3, False)


def boritokep():
    """A kalapács lecsap az R billentyűre, az ingerület elindul."""
    uj(1760, 2460, 170)
    hatter()
    tavoli()
    h = billentyuzet()
    kalapacs((h[0], h[1] + 0.02, h[2] + 0.46))
    iv(h)
    fenyek()
    pont(h[0] - 0.2, h[1] - 0.9, 1.0, 60, (1.0, 0.16, 0.20), 0.3, False)
    csillogas(h)
    kamera((h[0] + 0.1, h[1] - 11.2, 9.8), (h[0] - 0.05, h[1] + 1.0, 3.2), 43, 4.0, 13.4, 0.12)


def hatkep():
    """Hátsó borító: a csönd utána. Egyetlen billentyű izzik a sötétben."""
    uj(1760, 2460, 130)
    hatter(0.16)
    tavoli(5, 0.10)
    h = billentyuzet(mely=0.0)
    fenyek(0.42)
    pont(h[0], h[1] - 0.5, 1.2, 50, (1.0, 0.16, 0.20), 0.3, False)
    kamera((h[0] - 1.0, h[1] - 11.5, 7.6), (h[0] - 0.6, h[1] + 4.0, 5.2), 40, 4.0, 13.0)


def cimkep():
    """Címoldal: egyetlen idegsejt, a nyúlványaiban fényekkel."""
    uj(1760, 2460, 150)
    hatter(0.20)
    tavoli(6, 0.18)
    m1 = anyag("sejt", (0.62, 0.56, 0.86), 0.35, 0.5, 3, (0.42, 0.38, 0.75), emi=(0.35, 0.32, 0.95), ero=0.6)
    m1.node_tree.nodes["Principled BSDF"].inputs["Subsurface Weight"].default_value = 0.4
    sejt((0, 0, 4.6), 0.72, m1, (0.1, 0, 1), 11, 1.75, 4, BOROSTYAN, 0.95)
    rost([(0, 0, 4.0), (0.35, 0.1, 2.6), (-0.35, 0, 0.8), (0.55, 0, -1.4), (0.1, 0, -3.6)], JEL, 0.19, 0.85, 0.14, jel=0.55)
    fenyek(0.9)
    pont(0.4, -1.8, 4.8, 90, (1.0, 0.62, 0.30), 0.4, False)
    kamera((0, -15.5, 4.2), (0, 0, 4.2), 46, 5.0, 15.4)


def kozelkep():
    """Közelkép: a gumi leér, a sapka lesüllyed, a rost tövén fény."""
    uj(1800, 1200, 150)
    hatter()
    h = billentyuzet()
    kalapacs((h[0], h[1] + 0.02, h[2] + 0.46))
    iv(h, 0.08)
    fenyek()
    csillogas(h)
    pont(h[0] - 0.4, h[1] - 0.8, 0.9, 40, (1.0, 0.16, 0.20), 0.3, False)
    kamera((h[0] - 2.0, h[1] - 5.6, 4.6), (h[0] + 0.25, h[1] + 0.3, 1.0), 42, 4.0, 6.6)


for nev in [a for a in ARG if not a.startswith("--")]:
    globals()[nev]()
    cel = os.path.join(KI, nev + ("_proba" if GYORS else "") + ".jpg")
    bpy.context.scene.render.filepath = cel
    bpy.ops.render.render(write_still=True)
    print("KESZ", cel)
