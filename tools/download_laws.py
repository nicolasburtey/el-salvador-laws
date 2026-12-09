#!/usr/bin/env python3
"""Download official El Salvador banking & financial law PDFs from laws/manifest.json."""

from __future__ import annotations

import hashlib
import json
import sys
import urllib.error
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST_PATH = ROOT / "laws" / "manifest.json"
PDF_DIR = ROOT / "laws" / "pdf"
SHA_PATH = ROOT / "laws" / "checksums.json"

HEADERS = {
    "User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) law-es-verifier/0.1"
}


def download_one(entry: dict) -> dict:
    law_id = entry["id"]
    url = entry["url"]
    dest = PDF_DIR / f"{law_id}.pdf"

    if dest.exists() and dest.stat().st_size > 1000:
        data = dest.read_bytes()
        if data[:4] == b"%PDF":
            sha = hashlib.sha256(data).hexdigest()
            return {"id": law_id, "status": "cached", "bytes": len(data), "sha256": sha}

    req = urllib.request.Request(url, headers=HEADERS)
    try:
        with urllib.request.urlopen(req, timeout=45) as resp:
            data = resp.read()
    except Exception as exc:
        return {"id": law_id, "status": "error", "error": str(exc), "url": url}

    pdf_offset = data.find(b"%PDF-", 0, 1024)
    if pdf_offset < 0:
        return {
            "id": law_id,
            "status": "error",
            "error": f"Not a PDF (starts with {data[:32]!r})",
            "url": url,
        }
    if pdf_offset > 0:
        data = data[pdf_offset:]

    dest.write_bytes(data)
    sha = hashlib.sha256(data).hexdigest()
    return {"id": law_id, "status": "downloaded", "bytes": len(data), "sha256": sha}


def main() -> int:
    PDF_DIR.mkdir(parents=True, exist_ok=True)
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))

    results = []
    with ThreadPoolExecutor(max_workers=6) as pool:
        futs = {pool.submit(download_one, entry): entry for entry in manifest}
        for fut in as_completed(futs):
            res = fut.result()
            results.append(res)
            status = res["status"]
            if status in ("downloaded", "cached"):
                print(f"[{status:10s}] {res['id']:38s} {res['bytes']:>10,d} bytes")
            else:
                print(f"[ERROR     ] {res['id']:38s} {res.get('error')}")

    results.sort(key=lambda r: r["id"])
    SHA_PATH.write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")

    ok = [r for r in results if r["status"] in ("downloaded", "cached")]
    errs = [r for r in results if r["status"] == "error"]
    print(f"\nDone: {len(ok)}/{len(results)} PDFs ready, {len(errs)} errors.")
    return 1 if errs else 0


if __name__ == "__main__":
    sys.exit(main())
