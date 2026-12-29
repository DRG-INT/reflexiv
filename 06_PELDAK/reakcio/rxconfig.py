import reflex as rx

config = rx.Config(
    app_name="reakcio",
    state_explicit_event_handlers=True,
    telemetry_enabled=False,
    show_built_with_reflex=False,
    plugins=[rx.plugins.RadixThemesPlugin(theme=rx.theme(accent_color="iris", gray_color="sand"))],
)
