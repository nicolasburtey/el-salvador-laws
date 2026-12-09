{
  description = "Formal verification of El Salvador banking and financial law in Lean 4";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
      };

      pythonEnv = pkgs.python3.withPackages (ps:
        with ps; [
          pypdf
        ]);

      nativeBuildInputs = with pkgs; [
        lean4
        poppler-utils
        pythonEnv
        alejandra
        curl
        jq
        ripgrep
        gnumake
      ];

      verify-laws = pkgs.writeShellApplication {
        name = "verify-laws";
        runtimeInputs = [
          pkgs.lean4
          pkgs.poppler-utils
          pythonEnv
          pkgs.ripgrep
          pkgs.coreutils
        ];
        text = ''
          set -euo pipefail
          echo "==> Extracting text from official PDFs..."
          python3 tools/extract_text.py
          echo "==> Parsing laws into structured JSON..."
          python3 tools/parse_laws.py
          echo "==> Running mechanical checks & generating Lean 4 modules..."
          python3 tools/gen_lean.py
          echo "==> Type-checking all proofs in Lean 4..."
          lake build
          echo "==> Auditing proofs (no sorry, no native_decide, no custom axioms)..."
          bash tools/audit.sh
        '';
      };

      download-laws = pkgs.writeShellApplication {
        name = "download-laws";
        runtimeInputs = [pythonEnv];
        text = ''
          exec python3 tools/download_laws.py "$@"
        '';
      };

      verify-national = pkgs.writeShellApplication {
        name = "verify-national";
        runtimeInputs = [
          pkgs.lean4
          pkgs.poppler-utils
          pythonEnv
          pkgs.ripgrep
          pkgs.coreutils
        ];
        text = ''
          set -euo pipefail
          echo "==> Extracting text from all national El Salvador statute PDFs..."
          python3 tools/extract_national.py
          echo "==> Parsing all national statutes into structured JSON..."
          python3 tools/parse_national.py
          echo "==> Generating domain-sharded Lean 4 modules..."
          python3 tools/gen_national_lean.py
          echo "==> Type-checking all national proofs in Lean 4..."
          lake build EsLawNational
          echo "==> Auditing proofs..."
          bash tools/audit.sh
        '';
      };
    in
      with pkgs; {
        packages = {
          inherit verify-laws download-laws verify-national;
        };

        apps = {
          verify-laws = flake-utils.lib.mkApp {
            drv = verify-laws;
            name = "verify-laws";
          };
          download-laws = flake-utils.lib.mkApp {
            drv = download-laws;
            name = "download-laws";
          };
          verify-national = flake-utils.lib.mkApp {
            drv = verify-national;
            name = "verify-national";
          };
        };

        checks = {
          check-fmt = stdenv.mkDerivation {
            name = "check-fmt";
            src = ./.;
            nativeBuildInputs = [alejandra];
            dontBuild = true;
            doCheck = true;
            checkPhase = ''
              alejandra -qc .
            '';
            installPhase = ''
              mkdir -p $out
            '';
          };
        };

        devShells.default = mkShell {
          inherit nativeBuildInputs;
          shellHook = ''
            echo "law-es dev shell ready: $(lean --version) | $(pdftotext -v 2>&1 | head -n1)"
          '';
        };

        formatter = alejandra;
      });
}
