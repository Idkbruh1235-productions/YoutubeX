"""YouTubeX: run with  python python/app.py  then open http://localhost:8001"""
from functools import partial
from http.server import HTTPServer, SimpleHTTPRequestHandler
from pathlib import Path

WEB = Path(__file__).resolve().parent.parent / "web"

class Handler(SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Referrer-Policy", "strict-origin-when-cross-origin")
        super().end_headers()

if __name__ == "__main__":
    print("YouTubeX running at http://localhost:8001")
    HTTPServer(("127.0.0.1", 8001), partial(Handler, directory=str(WEB))).serve_forever()
