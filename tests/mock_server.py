#!/usr/bin/env python3
"""Mock read-only API server untuk test secretverify batch mode.

Semua endpoint mengembalikan 200 bila request memuat token DUMMY_VALID
(di header/query/path/body), selain itu 401. Tidak ada efek samping.
"""
import base64
import json
import os
import sys
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

VALID = "DUMMY_VALID"
DELAY = float(os.environ.get("MOCK_DELAY", "0") or 0)
BODY = {
    "ok": True,
    "valid": True,
    "success": True,
    "status": 1,
    "status_text": "OK",
    "id": "mock-id",
    "ID": "mock-id",
    "name": "mock-name",
    "Name": "mock-name",
    "login": "mock-login",
    "username": "mock-user",
    "email": "mock@example.test",
    "slug": "mock-slug",
    "account": {"id": "mock-account", "email": "mock@example.test"},
    "account_id": "mock-account",
    "user": {"id": "mock-user", "email": "mock@example.test"},
    "me": {"email": "mock@example.test"},
    "team": {"id": "mock-team"},
    "workspace": {"id": "mock-workspace"},
    "data": [{"id": "mock-id", "name": "mock-name"}],
    "items": [{"id": "mock-id"}],
    "total": 1,
    "total_count": 1,
    "users": [{"id": "mock-user"}],
    "projects": [{"id": "mock-project"}],
    "sessions": [{"id": "mock-session"}],
    "indexes": [{"name": "mock-index"}],
    "servers": [{"id": "mock-server"}],
    "apps": [{"id": "mock-app"}],
    "owners": [{"id": "mock-owner"}],
    "spaces": [{"id": "mock-space"}],
    "lists": [{"id": "mock-list"}],
    "results": [{"id": "mock-result"}],
    "organizations": [{"id": "mock-org"}],
    "datasets": [{"id": "mock-dataset"}],
    "sources": [{"id": "mock-source"}],
    "events": [{"id": "mock-event"}],
    "companies": [{"id": "mock-company"}],
    "payments": [{"id": "mock-payment"}],
    "charges": [{"id": "mock-charge"}],
    "customers": [{"id": "mock-customer"}],
    "methods": [{"id": "mock-method"}],
    "profiles": [{"id": "mock-profile"}],
    "tokens": [{"id": "mock-token"}],
    "features": [{"id": "mock-feature"}],
    "translations": [{"translatedText": "bonjour"}],
    "to_words": ["bonjour"],
    "articles": [{"title": "mock"}],
    "weather": [{"main": "Clear"}],
    "features_geo": [{"id": "mock-place"}],
    "result": "0x1",
    "jsonrpc": "2.0",
    "query_credits": 100,
    "plan": "mock-plan",
    "api_key": "mock-api-key",
    "client_id": "mock-client",
    "role": "mock-role",
    "type": "mock-type",
    "object": "account",
    "amount": 1,
    "balance": 1,
    "creditsUsed": 1,
    "channel_id": "mock-channel",
    "ip": "203.0.113.1",
    "user_id": "mock-user",
    "subscription": {"id": "mock-sub"},
    "page_details": {"id": "mock-page"},
    "transcripts": [{"id": "mock-transcript"}],
    "workplace": {"id": "mock-workplace"},
    "githubLogin": "mock-gh",
    "devices": [{"id": "mock-device"}],
    "workspaces": [{"id": "mock-workspace"}],
    "domains": [{"id": "mock-domain", "name": "mock-domain"}],
    "api_key_info": {"id": "mock-key"},
    "sessions_data": [],
    "users_data": [],
    "status_message": "OK",
    "status_code": 1,
    "resource": {"id": "mock-resource"},
    "character_count": 1,
    "contacts": [{"id": "mock-contact"}],
    "content": {"id": "mock-content"},
    "error": None,
}
BODY["status"] = 1
BODY["status_text"] = "OK"
BODY["status_google"] = "OK"


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, *args):
        pass

    def _auth_ok(self):
        raw = self.path + "\n"
        for k, v in self.headers.items():
            raw += f"{k}: {v}\n"
        if self.headers.get("Authorization", "").lower().startswith("basic "):
            try:
                raw += base64.b64decode(self.headers["Authorization"].split(" ", 1)[1]).decode("utf-8", "replace") + "\n"
            except Exception:
                pass
        length = int(self.headers.get("Content-Length", "0") or 0)
        if length:
            raw += self.rfile.read(length).decode("utf-8", "replace")
        return VALID in raw

    def _send(self, code, obj=None):
        data = json.dumps(obj if obj is not None else BODY).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        self._handle()

    def do_POST(self):
        self._handle()

    def do_HEAD(self):
        self._handle()

    def _handle(self):
        if DELAY:
            time.sleep(DELAY)
        if "/slow" in self.path:
            time.sleep(3)
        if "/500" in self.path:
            self._send(500, {"error": "mock server error"})
            return
        if "/404" in self.path:
            self._send(404, {"error": "not found"})
            return
        if self._auth_ok():
            if "/maps/" in self.path:
                self._send(200, {"status": "OK", "results": [{"formatted_address": "mock"}]})
            else:
                self._send(200)
        else:
            self._send(401, {"error": "invalid_api_key", "message": "invalid", "detail": "invalid"})


def main():
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 0
    srv = ThreadingHTTPServer(("127.0.0.1", port), Handler)
    print(srv.server_address[1], flush=True)
    srv.serve_forever()


if __name__ == "__main__":
    main()
