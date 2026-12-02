"""Lab M5 : politique web de SRC Corp appliquée par mitmproxy.

Bloque les domaines listés dans domaines-bloques.txt (et leurs sous-domaines)
et journalise chaque requête dans la sortie du conteneur (docker compose logs).
"""
from pathlib import Path
from mitmproxy import http

LISTE = Path(__file__).with_name("domaines-bloques.txt")
PAGE_BLOCAGE = (
    "<html><head><meta charset='utf-8'><title>Accès bloqué</title></head>"
    "<body style='font-family:sans-serif'><h1>Accès bloqué par la politique de SRC Corp</h1>"
    "<p>Le site <b>{hote}</b> n'est pas autorisé. Contactez la DSI si vous en avez besoin.</p>"
    "</body></html>"
)


def charger_domaines():
    lignes = LISTE.read_text(encoding="utf-8").splitlines()
    return {l.strip().lower() for l in lignes if l.strip() and not l.startswith("#")}


class FiltreSRCCorp:
    def __init__(self):
        self.bloques = charger_domaines()

    def est_bloque(self, hote: str) -> bool:
        hote = hote.lower()
        return any(hote == d or hote.endswith("." + d) for d in self.bloques)

    def request(self, flow: http.HTTPFlow) -> None:
        hote = flow.request.pretty_host
        client = flow.client_conn.peername[0] if flow.client_conn.peername else "?"
        if self.est_bloque(hote):
            flow.response = http.Response.make(
                403, PAGE_BLOCAGE.format(hote=hote).encode("utf-8"),
                {"Content-Type": "text/html; charset=utf-8"},
            )
            print(f"BLOQUE  {client} {flow.request.method} {flow.request.pretty_url}")
        else:
            print(f"AUTORISE {client} {flow.request.method} {flow.request.pretty_url}")


addons = [FiltreSRCCorp()]
