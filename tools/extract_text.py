#!/usr/bin/env python3
"""Extract plain UTF-8 text from downloaded El Salvador banking law PDFs."""

from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST_PATH = ROOT / "laws" / "manifest.json"
PDF_DIR = ROOT / "laws" / "pdf"
TXT_DIR = ROOT / "laws" / "txt"
BUILD_DIR = ROOT / "build"


def pdf_pages(pdf_path: Path) -> int:
    try:
        out = subprocess.check_output(
            ["pdfinfo", str(pdf_path)], text=True, stderr=subprocess.DEVNULL
        )
        for line in out.splitlines():
            if line.startswith("Pages:"):
                return int(line.split(":", 1)[1].strip())
    except Exception:
        pass
    return 0


def extract_with_pdftotext(pdf_path: Path) -> str:
    proc = subprocess.run(
        ["pdftotext", "-enc", "UTF-8", str(pdf_path), "-"],
        capture_output=True,
        text=True,
    )
    if proc.returncode == 0 and proc.stdout.strip():
        return proc.stdout
    return ""


def extract_with_pypdf(pdf_path: Path) -> str:
    try:
        from pypdf import PdfReader

        reader = PdfReader(str(pdf_path))
        parts = []
        for page in reader.pages:
            parts.append(page.extract_text() or "")
        return "\n\f\n".join(parts)
    except Exception:
        return ""


def main() -> int:
    TXT_DIR.mkdir(parents=True, exist_ok=True)
    BUILD_DIR.mkdir(parents=True, exist_ok=True)
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))

    summary = []
    for entry in manifest:
        law_id = entry["id"]
        pdf_path = PDF_DIR / f"{law_id}.pdf"
        txt_path = TXT_DIR / f"{law_id}.txt"
        if not pdf_path.exists():
            print(f"[MISSING ] {law_id}")
            summary.append({"id": law_id, "status": "missing"})
            continue

        pages = pdf_pages(pdf_path)
        text = extract_with_pdftotext(pdf_path)
        method = "pdftotext"
        if len(text.strip()) < 200:
            alt = extract_with_pypdf(pdf_path)
            if len(alt.strip()) > len(text.strip()):
                text = alt
                method = "pypdf"

        txt_path.write_text(text, encoding="utf-8")
        chars = len(text)
        status = "ok" if chars >= 500 else "low_text_or_scan"
        print(f"[{status:16s}] {law_id:38s} {pages:4d} pp | {chars:8,d} chars ({method})")
        summary.append(
            {
                "id": law_id,
                "code": entry["code"],
                "title": entry["title"],
                "pages": pages,
                "chars": chars,
                "method": method,
                "status": status,
            }
        )

    (BUILD_DIR / "extract_summary.json").write_text(
        json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    ok = sum(1 for s in summary if s["status"] == "ok")
    print(f"\nExtracted text for {ok}/{len(summary)} statutes.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
