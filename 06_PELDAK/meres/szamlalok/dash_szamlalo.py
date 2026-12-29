import sys

from dash import Dash, Input, Output, callback, html

app = Dash(__name__)
app.layout = html.Div([html.H1("Számláló"), html.Button("Még", id="meg"), html.P("0", id="ki")])


@callback(Output("ki", "children"), Input("meg", "n_clicks"), prevent_initial_call=True)
def novel(n: int) -> int:
    return n


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=int(sys.argv[1]), debug=False)
