import reflex as rx


class Szamlalo(rx.State):
    darab: int = 0

    @rx.event
    def novel(self):
        self.darab += 1


def lap() -> rx.Component:
    return rx.vstack(rx.heading("Számláló"), rx.button("Még", on_click=Szamlalo.novel), rx.text(Szamlalo.darab, id="ki"))


app = rx.App()
app.add_page(lap, route="/")
