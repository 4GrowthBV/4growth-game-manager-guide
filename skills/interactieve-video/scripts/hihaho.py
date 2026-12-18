"""Hulpscript voor de HiHaHo REST API v2, voor de skill interactieve-video.

Gebruik:
  python hihaho.py GET /video-container
  python hihaho.py GET /video --query video_container_id=<map-id>
  python hihaho.py GET /video/<id>/question
  python hihaho.py POST /video/<id>/question/batch --body vragen.json           (alleen voorbeeld)
  python hihaho.py POST /video/<id>/question/batch --body vragen.json --apply   (echt uitvoeren)
  python hihaho.py DELETE /video/<id>/interaction/<iid> --apply --allow-delete

Instellingen (op je eigen computer, nooit in een bestand):
  HIHAHO_TOKEN   je persoonlijke toegangstoken voor HiHaHo
  HIHAHO_FOLDER  het nummer van de map waarin je mag schrijven

Ingebouwde remmen:
- Het token wordt nooit getoond, opgeslagen of gelogd.
- Lezen (GET) mag altijd.
- Schrijven (POST, PUT, PATCH, DELETE) toont zonder --apply alleen een voorbeeld.
- Schrijven mag alleen in HIHAHO_FOLDER. Bij /video/<id>/... controleert het script eerst
  in welke map de video staat.
- Verwijderen vraagt daarnaast --allow-delete.
- Video's verplaatsen naar een andere map kan niet met dit script: de map bepaalt ook
  waar de video in LearnStrike verschijnt.
"""
import argparse
import json
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = "https://api.hihaho.com/v2"
WRITE_METHODS = {"POST", "PUT", "PATCH", "DELETE"}

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")


def setting(name):
    """Leest een instelling uit de omgeving; op Windows ook uit de gebruikersvariabelen."""
    value = os.environ.get(name)
    if not value and sys.platform == "win32":
        import winreg
        try:
            with winreg.OpenKey(winreg.HKEY_CURRENT_USER, "Environment") as k:
                value = winreg.QueryValueEx(k, name)[0]
        except OSError:
            value = None
    return value.strip() if value else None


def get_token():
    token = setting("HIHAHO_TOKEN")
    if not token:
        sys.exit("Geen HIHAHO_TOKEN gevonden. Stel je toegang in met het venster toegang-instellen.ps1 (zie TK-30).")
    return token


def get_folder():
    folder = setting("HIHAHO_FOLDER")
    if not folder or not folder.isdigit():
        sys.exit("Geen geldige HIHAHO_FOLDER gevonden. Stel je toegang in met het venster toegang-instellen.ps1 (zie TK-30).")
    return int(folder)


def call(method, path, token, query=None, body=None):
    url = BASE + path
    if query:
        url += "?" + urllib.parse.urlencode(query)
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(url, data=data, method=method)
    req.add_header("Authorization", "Bearer " + token)
    req.add_header("Accept", "application/json")
    if data is not None:
        req.add_header("Content-Type", "application/json")
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            raw = r.read().decode()
            return r.status, (json.loads(raw) if raw else None)
    except urllib.error.HTTPError as e:
        raw = e.read().decode(errors="replace")
        try:
            return e.code, json.loads(raw)
        except ValueError:
            return e.code, raw[:2000]


def check_scope(path, token, folder):
    """Geeft None als schrijven mag, anders de reden waarom niet."""
    m = re.match(r"^/video-container/(\d+)/", path)
    if m:
        return None if int(m.group(1)) == folder else f"map {m.group(1)} is niet jouw map"
    m = re.match(r"^/video/(\d+)(/|$)", path)
    if m:
        status, res = call("GET", f"/video/{m.group(1)}", token)
        if status != 200:
            return f"video {m.group(1)} niet op te halen (HTTP {status})"
        cid = (res or {}).get("data", {}).get("video_container_id")
        return None if cid == folder else f"video staat in map {cid}, niet in jouw map"
    return "dit pad valt buiten de toegestane schrijfpaden"


def main():
    p = argparse.ArgumentParser(description="HiHaHo API v2 met ingebouwde remmen")
    p.add_argument("method")
    p.add_argument("path")
    p.add_argument("--query", action="append", default=[], help="sleutel=waarde, herhaalbaar")
    p.add_argument("--body", help="pad naar een JSON-bestand")
    p.add_argument("--apply", action="store_true", help="schrijfactie echt uitvoeren")
    p.add_argument("--allow-delete", action="store_true", help="verwijderen toestaan")
    a = p.parse_args()

    method = a.method.upper()
    query = dict(q.split("=", 1) for q in a.query)
    body = json.load(open(a.body, encoding="utf-8")) if a.body else None
    token = get_token()

    if method in WRITE_METHODS:
        reason = check_scope(a.path, token, get_folder())
        if reason:
            sys.exit(f"Geweigerd: {reason}.")
        if method == "DELETE" and not a.allow_delete:
            sys.exit("Geweigerd: verwijderen vraagt --allow-delete.")
        if not a.apply:
            print(f"[voorbeeld] {method} {BASE}{a.path}")
            if body is not None:
                print(json.dumps(body, indent=2, ensure_ascii=False))
            print("Niets verstuurd. Voeg --apply toe om uit te voeren.")
            return

    status, res = call(method, a.path, token, query, body)
    print(f"HTTP {status}")
    if res is not None:
        print(json.dumps(res, indent=2, ensure_ascii=False) if not isinstance(res, str) else res)


if __name__ == "__main__":
    main()
