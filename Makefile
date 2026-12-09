.PHONY: download extract parse generate build audit verify fmt clean site serve \
        fetch-national download-national extract-national parse-national generate-national triage-national semantics-national build-national verify-national

download:
	python3 tools/download_laws.py

extract:
	python3 tools/extract_text.py

parse:
	python3 tools/parse_laws.py

generate:
	python3 tools/gen_lean.py

build:
	lake build EsLaw

audit:
	bash tools/audit.sh

verify: extract parse generate build audit

fetch-national:
	python3 tools/fetch_catalog.py

download-national:
	python3 tools/download_national.py

extract-national:
	python3 tools/extract_national.py

parse-national:
	python3 tools/parse_national.py

generate-national:
	python3 tools/gen_national_lean.py

triage-national:
	python3 tools/triage_national.py

semantics-national:
	python3 tools/analyze_semantics.py

build-national:
	lake build EsLawNational

verify-national: extract-national parse-national generate-national triage-national semantics-national build-national audit

fmt:
	alejandra .

site:
	python3 tools/build_site.py

serve: site
	python3 -m http.server -d docs 8080

clean:
	rm -rf build .lake
