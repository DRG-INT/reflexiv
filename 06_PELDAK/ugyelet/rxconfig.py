"""Az Ügyelet beállításai."""

# #resz config
import reflex as rx

config = rx.Config(
    app_name="ugyelet",
    db_url="sqlite:///ugyelet.db",
    async_db_url="sqlite+aiosqlite:///ugyelet.db",
    state_explicit_event_handlers=True,
    telemetry_enabled=False,
    show_built_with_reflex=False,
    plugins=[
        rx.plugins.RadixThemesPlugin(theme=rx.theme(accent_color="iris", gray_color="sand", radius="medium")),
        rx.plugins.SitemapPlugin(),
    ],
)
# #vege
