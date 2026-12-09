#!/usr/bin/env python3
"""Parallel UTF-8 text extraction for all national El Salvador statute PDFs."""

from __future__ import annotations

import json
import os
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST_PATH = ROOT / "laws" / "national_manifest.json"
TXT_DIR = ROOT / "laws" / "national" / "txt"
BUILD_DIR = ROOT / "build" / "national"


def extract_one(entry: dict) -> dict:
    code = entry["code"]
    pdf_path = ROOT / entry["local_pdf"]
    txt_path = TXT_DIR / f"{code}.txt"

    if not pdf_path.exists():
        return {"code": code, "status": "missing", "chars": 0}

    # Cache hit if txt is newer than pdf and non-empty
    if txt_path.exists() and txt_path.stat().st_mtime >= pdf_path.stat().st_mtime and txt_path.stat().st_size > 100:
        chars = len(txt_path.read_text(encoding="utf-8", errors="replace"))
        return {"code": code, "status": "ok" if chars >= 200 else "low_text", "chars": chars}

    proc = subprocess.run(
        ["pdftotext", "-enc", "UTF-8", str(pdf_path), "-"],
        capture_output=True,
        text=True,
    )
    text = proc.stdout if proc.returncode == 0 else ""
    method = "pdftotext"

    if len(text.strip()) < 200:
        try:
            from pypdf import PdfReader

            reader = PdfReader(str(pdf_path))
            alt = "\n\f\n".join((p.extract_text() or "") for p in reader.pages)
            if len(alt.strip()) > len(text.strip()):
                text = alt
                method = "pypdf"
        except Exception:
            pass

    txt_path.write_text(text, encoding="utf-8")
    chars = len(text)
    status = "ok" if chars >= 200 else "scan_or_empty"
    return {"code": code, "status": status, "chars": chars, "method": method}


def main() -> int:
    TXT_DIR.mkdir(parents=True, exist_ok=True)
    BUILD_DIR.mkdir(parents=True, exist_ok=True)
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    workers = min(16, (os.cpu_count() or 4) * 2)
    print(f"Extracting UTF-8 text from {len(manifest)} PDFs ({workers} workers)...")

    results = []
    ok = 0
    scans = 0
    total_chars = 0

    with ThreadPoolExecutor(max_workers=workers) as pool:
        futs = {pool.submit(extract_one, entry): entry for entry in manifest}
        for idx, fut in enumerate(as_completed(futs), 1):
            res = fut.result()
            results.append(res)
            if res["status"] == "ok":
                ok += 1
                total_chars += res["chars"]
            else:
                scans += 1
            if idx % 200 == 0 or idx == len(manifest):
                print(f"  Progress: {idx}/{len(manifest)} (ok={ok}, scan/empty={scans}, {total_chars:,d} chars)")

    results.sort(key=lambda r: r["code"])
    (BUILD_DIR / "extract_summary.json").write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
    print(f"\nDone: {ok}/{len(manifest)} statutes extracted ({total_chars:,d} chars total), {scans} scan/empty.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
