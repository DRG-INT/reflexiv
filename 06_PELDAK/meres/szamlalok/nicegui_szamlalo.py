import sys

from nicegui import ui


@ui.page("/")
def lap() -> None:
    allapot = {"darab": 0}

    def novel() -> None:
        allapot["darab"] += 1
        ki.set_text(str(allapot["darab"]))

    ui.label("Számláló").classes("text-h4")
    ui.button("Még", on_click=novel)
    ki = ui.label("0").props('id="ki"')


ui.run(host="127.0.0.1", port=int(sys.argv[1]), reload=False, show=False)
