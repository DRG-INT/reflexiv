"""Forrásjegyzék. Kulcs → leírás. Csak az marad benne, amire a szöveg hivatkozik (a linter ellenőrzi)."""

DOKSI = "https://reflex.dev/docs"
BLOG = "https://reflex.dev/blog"
GH = "https://github.com/reflex-dev/reflex"
ADV = GH + "/security/advisories"
MDN = "https://developer.mozilla.org/en-US/docs/Web"

F = {
    # a keretrendszer története
    "show": "Rao, N.: *Show HN. Pynecone, Web Apps in Pure Python.* Hacker News, 2022. december 9. https://news.ycombinator.com/item?id=33922754",
    "launch": "*Launch HN. Pynecone (YC W23), Web Apps in Pure Python.* Hacker News, 2023. március 13. https://news.ycombinator.com/item?id=35136827",
    "rebrand": f"*Pynecone is Now Reflex.* Reflex blog, 2023. június 28. {BLOG}/",
    "arch": f"*Designing a Pure Python Web Framework.* Reflex blog, 2024. március 21. {BLOG}/ Spanyolul: https://hackernoon.com/lang/es/designing-a-pure-python-web-framework",
    "seed": f"*Reflex Raises $5M Seed Round.* Reflex blog, 2023. augusztus 2. {BLOG}/2023-08-02-seed-annoucement/",
    "seriesa": f"*Series A Announcement.* Reflex blog, 2026. november 5. {BLOG}/series-a-announcement/",
    "pypi": "*reflex.* Python Package Index. A kiadások listája, 2026. december 29. https://pypi.org/project/reflex/#history",
    "pypipc": "*pynecone.* Python Package Index. A régi néven kiadott változatok. https://pypi.org/project/pynecone/#history",
    "pycones": "Moure, B.: *El día en el que comencé a desarrollar todas mis Webs con Python* (spanyolul). PyConES, 2024. október 5. https://pretalx.com/pycones-2024/talk/UNHTSH/",
    "kritika": "*Are Full Stack Web Frameworks Worth It?* AugmentedMind, 2025. január 5. https://www.augmentedmind.de/2025/01/05/caveats-full-stack-web-frameworks/",
    # leírás
    "doksi": f"*Reflex Documentation.* A 0.12-es kiadás leírása. {DOKSI}/",
    "up12": f"*Upgrading to Reflex 0.12.* {DOKSI}/changelog/upgrading/upgrading-to-0-12/",
    "session": f"*Browser Sessions.* {DOKSI}/api-routes/sessions/",
    "selfhost": f"*Self Hosting.* {DOKSI}/hosting/self-hosting/",
    "sajatmeres": f"*Performance and Execution.* {DOKSI}/advanced-onboarding/performance-and-execution/",
    "otel": f"*Observability (OpenTelemetry).* {DOKSI}/api-reference/observability/",
    "telemetria": f"*Telemetry.* {DOKSI}/api-reference/telemetry/",
    "workflow": "*reflex-workflow.* Python Package Index. https://pypi.org/project/reflex-workflow/",
    # biztonság
    "advisories": f"*Security Advisories.* A Reflex közleményei. {ADV}",
    "adv1": f"*Private State Fields Modification.* CVE-2025-47425, 2025. május 14. {ADV}/GHSA-rf8x-9mhr-49wg",
    "adv2": f"*Open Redirect in GitHub Codespaces Environments.* CVE-2025-62379, 2025. október 14. {ADV}/GHSA-rfh5-c9h5-q8jm",
    "adv3": f"*Stored XSS via Active File Upload Served on App Origin.* 2026. november 12. {ADV}/GHSA-rrrg-cqxm-q8mw",
    "adv4": f"*CORS Default Configuration with Wildcard Origin and Credentials.* 2026. november 12. {ADV}/GHSA-3q4p-3964-vxq8",
    "adv5": f"*Admin Dashboard Missing Authentication.* 2026. november 12. {ADV}/GHSA-549h-3pvq-qmrm",
    "adv6": f"*Client IP Can Be Spoofed via Untrusted X-Forwarded-For Header.* 2026. november 12. {ADV}/GHSA-v6q6-pm4m-v2r3",
    "owaspcsv": "OWASP: *CSV Injection.* https://owasp.org/www-community/attacks/CSV_Injection",
    "owaspjelszo": "OWASP: *Password Storage Cheat Sheet.* https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html",
    "epriv": "*Az Európai Parlament és a Tanács 2002/58/EK irányelve* az elektronikus hírközlési adatvédelemről, egységes szerkezetben, 5. cikk (3) bekezdés. https://eur-lex.europa.eu/legal-content/HU/TXT/?uri=CELEX:02002L0058-20091219",
    # alatta és mellette
    "react": "*useEffect.* React leírás. https://react.dev/reference/react/useEffect",
    "reactkulcs": "*Rendering Lists.* React leírás, a kulcsokról. https://react.dev/learn/rendering-lists",
    "router": "*Navigating.* React Router leírás. https://reactrouter.com/start/framework/navigating",
    "vite": "*Vite. Getting Started.* https://vite.dev/guide/",
    "radix": "*Radix Themes. Getting Started.* https://www.radix-ui.com/themes/docs/overview/getting-started",
    "starlette": "*Starlette.* https://www.starlette.io/",
    "sqlalchemy": "*SQLAlchemy 2.1. Asynchronous I/O.* https://docs.sqlalchemy.org/en/21/orm/extensions/asyncio.html",
    "alembic": "*Alembic. Auto Generating Migrations.* https://alembic.sqlalchemy.org/en/latest/autogenerate.html",
    "sqlite": "*SQLite Foreign Key Support.* https://www.sqlite.org/foreignkeys.html",
    "playwright": "*Playwright for Python. Writing Tests.* https://playwright.dev/python/docs/writing-tests",
    "mdnws": f"*The WebSocket API.* MDN. {MDN}/API/WebSockets_API",
    "mdnflex": f"*CSS Flexible Box Layout.* MDN. {MDN}/CSS/CSS_flexible_box_layout",
    "wcag": "*Web Content Accessibility Guidelines 2.2.* W3C, 2023. https://www.w3.org/TR/WCAG22/",
    # a reflex
    "reflexiv": "Betts, J. G. és mtsai: *Anatomy and Physiology 2e.* OpenStax, 2022. A 14. és a 15. fejezet a reflexívről. https://openstax.org/details/books/anatomy-and-physiology-2e",
    "helmholtz": "Schmidgen, H.: *Of Frogs and Men. The Origins of Psychophysiological Time Experiments, 1850-1865.* Endeavour, 26 (2002) 4, 142-148. https://epub.uni-regensburg.de/27126/",
    "sherrington": "Sherrington, Ch. S.: *Inhibition as a Coordinative Factor.* Nobel-előadás, 1932. december 12. https://www.nobelprize.org/prizes/medicine/1932/sherrington/lecture/",
    "szintevesztes": "National Eye Institute: *Color Blindness.* https://www.nei.nih.gov/learn-about-eye-health/eye-conditions-and-diseases/color-blindness",
}

AJANLOTT = [
    f"*Reflex Documentation.* {DOKSI}/ Az első hely, ahol keress. A változások a *Changelog* alatt vannak, kiadásonként.",
    f"*reflex-dev/reflex.* {GH} A forrás. Ha a leírás homályos, ez megmondja, és a `tests` mappa a legjobb példatár.",
    "*Reflex Discord és GitHub Discussions.* A kérdésed felét már feltette valaki. A másik felére a fejlesztők is szoktak válaszolni.",
    "Kennedy, M.: *Talk Python To Me, 483. adás.* Nikhil Rao és Elvis Kahoro a Reflexről, 2024 októberében. https://talkpython.fm/483",
    "*React. Quick Start.* https://react.dev/learn Egy délután. Nem kell hozzá JavaScriptet írnod, de érteni fogod, mi történik a dobozban.",
    "OWASP: *Cheat Sheet Series.* https://cheatsheetseries.owasp.org/ Minden biztonsági kérdéshez egy lap, tennivalókkal.",
    "*SQLAlchemy Unified Tutorial.* https://docs.sqlalchemy.org/en/21/tutorial/ Hosszú, de aki végigmegy rajta, nem lepődik meg többé.",
    "Ramón y Cajal, S. rajzai az idegsejtekről. Százharminc évesek, és ma is ezekből tanítanak.",
]

# az ábrákhoz használt adatok: melyik ábra, mi, honnan
ADATOK = [
    ["reakcióidő (28. fejezet)", "utánzott reakció öt hálózati késéssel", "saját mérés, Apple M2, LibreWolf, 2026. december"],
    ["terhelés (45. fejezet)", "események másodpercenként, állapottárolónként", "saját mérés, Apple M2, 2026. december"],
    ["négy keretrendszer (47. fejezet)", "indulás, letöltés, kattintás, memória", "saját mérés, Apple M2, LibreWolf, 2026. december"],
    ["idővonal (48. fejezet)", "a nagyobb kiadások napja", "Python Package Index"],
    ["előzék", "a Reflex 0.12.1 eseményeinek és elemeinek neve", "saját kigyűjtés a csomagból"],
]
