#!/usr/bin/env python3
"""Download ALL official Vigente El Salvador statute PDFs from laws/national_manifest.json."""

from __future__ import annotations

import hashlib
import json
import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST_PATH = ROOT / "laws" / "national_manifest.json"
CHECKSUM_PATH = ROOT / "laws" / "national_checksums.json"
HEADERS = {"User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) law-es-national/0.1"}


def download_one(entry: dict) -> dict:
    code = entry["code"]
    url = entry["pdf_url"]
    dest = ROOT / entry["local_pdf"]
    dest.parent.mkdir(parents=True, exist_ok=True)

    if dest.exists() and dest.stat().st_size > 500:
        data = dest.read_bytes()
        if data[:4] == b"%PDF":
            return {
                "code": code,
                "status": "cached",
                "bytes": len(data),
                "sha256": hashlib.sha256(data).hexdigest(),
            }

    last_err = ""
    for attempt in range(3):
        try:
            req = urllib.request.Request(url, headers=HEADERS)
            with urllib.request.urlopen(req, timeout=45) as resp:
                data = resp.read()
            pdf_offset = data.find(b"%PDF-", 0, 1024)
            if pdf_offset < 0:
                last_err = f"Not a PDF (starts with {data[:32]!r})"
                time.sleep(1.0)
                continue
            if pdf_offset > 0:
                data = data[pdf_offset:]
            dest.write_bytes(data)
            return {
                "code": code,
                "status": "downloaded",
                "bytes": len(data),
                "sha256": hashlib.sha256(data).hexdigest(),
            }
        except Exception as exc:
            last_err = str(exc)
            time.sleep(1.0 * (attempt + 1))

    return {"code": code, "status": "error", "error": last_err, "url": url}


def main() -> int:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    total = len(manifest)
    print(f"Downloading {total} official El Salvador statute PDFs (12 workers)...")

    results = []
    ok = 0
    err = 0
    total_bytes = 0

    with ThreadPoolExecutor(max_workers=12) as pool:
        futs = {pool.submit(download_one, entry): entry for entry in manifest}
        for idx, fut in enumerate(as_completed(futs), 1):
            res = fut.result()
            results.append(res)
            if res["status"] in ("downloaded", "cached"):
                ok += 1
                total_bytes += res["bytes"]
            else:
                err += 1
                print(f"  [ERROR] {res['code']}: {res.get('error')}")
            if idx % 100 == 0 or idx == total:
                print(f"  Progress: {idx}/{total} (ok={ok}, err={err}, {total_bytes / 1_048_576:.1f} MB)")

    results.sort(key=lambda r: r["code"])
    CHECKSUM_PATH.write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
    print(f"\nDone: {ok}/{total} PDFs ready ({total_bytes / 1_048_576:.1f} MB), {err} errors.")
    return 0 if ok > 0 else 1


if __name__ == "__main__":
    sys.exit(main())
