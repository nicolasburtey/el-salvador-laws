#!/usr/bin/env python3
"""Fetch the complete official catalog of ALL Vigente legislation in El Salvador
from the Corte Suprema de Justicia (CENDOC — jurisprudencia.gob.sv) across all 33 legal domains,
plus Codigo Civil (Executive Decree) and the Constitution (Asamblea Legislativa, May 2026).

Writes: laws/national_manifest.json
"""

from __future__ import annotations

import html
import json
import re
import sys
import unicodedata
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT_PATH = ROOT / "laws" / "national_manifest.json"
HEADERS = {"User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) law-es-national/0.1"}
BASE = "https://www.jurisprudencia.gob.sv/busqueda"


def post(path: str, params: dict) -> str:
    data = urllib.parse.urlencode(params).encode("utf-8")
    req = urllib.request.Request(f"{BASE}/{path}", data=data, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=35) as resp:
        return resp.read().decode("utf-8", errors="replace")


def slugify(s: str, max_len: int = 64) -> str:
    s = "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn")
    s = re.sub(r"[^a-zA-Z0-9]+", "_", s.lower()).strip("_")
    return s[:max_len].strip("_") or "ley"


def parse_result_rows(raw_html: str, materia_name: str, tipo_origen: str) -> list[dict]:
    """Parse CENDOC result.php HTML table rows into structured statute entries."""
    entries: list[dict] = []
    # Split on table rows containing showFile.php
    # Each document block has showFile.php?bd=2&data=...&number=...&fecha=...&numero=...
    seen_in_page: set[str] = set()
    for m in re.finditer(r"showFile\.php\?([^\"'\s<>]+)", raw_html):
        qs = html.unescape(m.group(1))
        params = urllib.parse.parse_qs(qs)
        doc_id = (params.get("number") or [""])[0].strip()
        data_path = (params.get("data") or [""])[0].strip()
        fecha_do = (params.get("fecha") or [""])[0].strip()
        raw_title = (params.get("numero") or [""])[0].replace("=", " ").strip()
        if not doc_id or not data_path or doc_id in seen_in_page:
            continue
        seen_in_page.add(doc_id)

        # Look around the match for decree number / nature metadata
        ctx = raw_html[m.start() : min(len(raw_html), m.start() + 1800)]
        ctx_text = re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", ctx))
        m_dec = re.search(r"N[°ºo]\s*(?:de\s+)?decreto[^:]*:\s*([A-Za-z0-9\-]+)", ctx_text, re.I)
        m_do = re.search(r"N[°ºo]\s*de\s+Diario\s+Oficial\s*:\s*(\d+)", ctx_text, re.I)
        m_tomo = re.search(r"N[°ºo]\s*Tomo\s*:\s*(\d+)", ctx_text, re.I)
        m_emision = re.search(r"Fecha\s+Emisi[óo]n\s*:\s*([0-9/]+)", ctx_text, re.I)

        pdf_url = f"https://www.jurisprudencia.gob.sv/{data_path.lstrip('/')}"
        entries.append(
            {
                "doc_id": doc_id,
                "title": raw_title,
                "materia": materia_name,
                "tipo_origen": tipo_origen,
                "fecha_do": fecha_do,
                "fecha_emision": m_emision.group(1) if m_emision else "",
                "decreto": m_dec.group(1) if m_dec else "",
                "diario_oficial": m_do.group(1) if m_do else "",
                "tomo": m_tomo.group(1) if m_tomo else "",
                "pdf_url": pdf_url,
                "data_path": data_path,
            }
        )
    return entries


def fetch_materia(name: str, mid: str) -> list[dict]:
    raw = post(
        "result.php",
        {
            "avanzada": "true",
            "baseDatos": 2,
            "nivel1": 704,
            "nivel2": -1,
            "nivel3": -1,
            "nivel4": -1,
            "maximo": 300,
            "inicio": -1,
            "fin": -1,
            "numeroReferencia": -1,
            "nombreDocumento": -1,
            "propiedades": f"377|{mid}|2|;374|160|2|;",
        },
    )
    return parse_result_rows(raw, name, "Decreto Legislativo")


def main() -> int:
    print("Fetching official list of legal domains (Materias) from CSJ CENDOC...")
    j = post("controllers/jlevel1.php", {"catalogo": 2})
    m = re.search(r"id='catalogo_704'.*?</div>", j, re.S)
    if not m:
        print("ERROR: Could not parse catalogo_704", file=sys.stderr)
        return 1

    raw_materias = re.findall(r"paso3\(&quot;([^&]+)&quot;,2,704,(\d+)\)", m.group(0))
    materias = [(bytes(n, "utf-8").decode("unicode_escape").replace("=", " "), mid) for n, mid in raw_materias]
    print(f"Found {len(materias)} legal domains. Querying all Vigente statutes...")

    by_id: dict[str, dict] = {}
    with ThreadPoolExecutor(max_workers=8) as pool:
        futs = {pool.submit(fetch_materia, name, mid): (name, mid) for name, mid in materias}
        for fut in as_completed(futs):
            name, mid = futs[fut]
            rows = fut.result()
            print(f"  {name:30s} ({mid:4s}): {len(rows):4d} vigente statutes")
            for row in rows:
                did = row["doc_id"]
                if did not in by_id:
                    row["materias"] = [name]
                    by_id[did] = row
                else:
                    if name not in by_id[did]["materias"]:
                        by_id[did]["materias"].append(name)

    # Also fetch Codigo Civil (Executive Decree, nivel1=707)
    print("Fetching Codigo Civil (Decreto Ejecutivo, Vigente)...")
    r_cc = post(
        "result.php",
        {
            "avanzada": "true",
            "baseDatos": 2,
            "nivel1": 707,
            "nivel2": -1,
            "nivel3": -1,
            "nivel4": -1,
            "maximo": 50,
            "inicio": -1,
            "fin": -1,
            "numeroReferencia": -1,
            "nombreDocumento": "CODIGO CIVIL",
            "propiedades": "374|160|2|;",
        },
    )
    for row in parse_result_rows(r_cc, "Civil", "Decreto Ejecutivo"):
        if row["title"].upper().strip() == "CODIGO CIVIL":
            did = row["doc_id"]
            if did not in by_id:
                row["materias"] = ["Civil"]
                by_id[did] = row
                print(f"  Added CODIGO CIVIL (doc_id={did})")

    # Build final sorted manifest with unique IDs and valid Lean module codes
    manifest: list[dict] = []

    # 1. Include official Constitution (updated May 2026, Asamblea Legislativa — already downloaded!)
    manifest.append(
        {
            "id": "constitucion_el_salvador",
            "code": "CN",
            "doc_id": "CONST_2026",
            "title": "CONSTITUCION DE LA REPUBLICA DE EL SALVADOR",
            "materia": "Constitucional",
            "materias": ["Constitucional"],
            "domain_slug": "Constitucional",
            "tipo_origen": "Decreto Constituyente",
            "fecha_do": "16/12/1983",
            "fecha_emision": "15/12/1983",
            "decreto": "38",
            "pdf_url": "https://www.asamblea.gob.sv/sites/default/files/2026-05/1.%20CONSTITUCI%C3%93N%20DE%20LA%20REP%C3%9ABLICA.pdf",
            "local_pdf": "laws/pdf/constitucion_el_salvador.pdf",
        }
    )

    used_codes = {"CN"}
    used_ids = {"constitucion_el_salvador"}

    for did, row in sorted(by_id.items(), key=lambda kv: (kv[1]["materia"], kv[1]["title"], kv[0])):
        title = row["title"]
        # Skip duplicate Constitution entry if CENDOC also returns an older copy
        if re.fullmatch(r"CONSTITUCI[ÓO]N\s+DE\s+LA\s+REP[ÚU]BLICA(?:\s+DE\s+EL\s+SALVADOR)?", title.strip(), re.I):
            continue

        base_id = f"sv_{did}_{slugify(title, 48)}"
        while base_id in used_ids:
            base_id += "_x"
        used_ids.add(base_id)

        # Deterministic, valid Lean module identifier `SV_<doc_id>`
        code = f"SV_{did}"
        used_codes.add(code)

        # Normalize primary domain into clean Lean module name (ASCII PascalCase)
        dom = "".join(c for c in unicodedata.normalize("NFD", row["materia"]) if unicodedata.category(c) != "Mn")
        dom_slug = "".join(w.capitalize() for w in re.findall(r"[A-Za-z0-9]+", dom))

        manifest.append(
            {
                "id": base_id,
                "code": code,
                "doc_id": did,
                "title": title,
                "materia": row["materia"],
                "materias": sorted(row["materias"]),
                "domain_slug": dom_slug,
                "tipo_origen": row["tipo_origen"],
                "fecha_do": row["fecha_do"],
                "fecha_emision": row["fecha_emision"],
                "decreto": row["decreto"],
                "diario_oficial": row["diario_oficial"],
                "tomo": row["tomo"],
                "pdf_url": row["pdf_url"],
                "local_pdf": f"laws/national/pdf/{code}.pdf",
            }
        )

    OUT_PATH.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"\nSaved {len(manifest)} official El Salvador Vigente statutes to {OUT_PATH}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
