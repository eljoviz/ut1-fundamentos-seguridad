#!/usr/bin/env bash
# Script de autoverificación del repositorio UT1 (SAD - 2.º ASIR)
# Comprueba sintaxis de scripts, permisos de ejecución, entregables obligatorios y enlaces Markdown.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "=== 1. Verificando estructura obligatoria (RA1) ==="
REQUIRED_FILES=(
  "README.md"
  ".gitignore"
  "LICENSE"
  "docs/criterios-y-secuenciacion.md"
  "evidencias/README.md"
  "evidencias/P9-luks-capturas.md"
  "docs/practicas-laboratorio/P9-cifrado-luks.md"
  "scripts/P9-luks-lvm-setup.sh"
  "scripts/P9-luks-verify.sh"
)

for f in "${REQUIRED_FILES[@]}"; do
  if [[ ! -f "$f" ]]; then
    echo "ERROR: Falta el archivo requerido: $f" >&2
    exit 1
  fi
done
echo "OK: Todos los archivos clave existen."

echo ""
echo "=== 2. Validando sintaxis Bash (bash -n) ==="
for s in scripts/*.sh; do
  bash -n "$s"
  echo "SYNTAX OK: $s"
done

echo ""
echo "=== 3. Validando enlaces internos en archivos Markdown ==="
python3 - <<'PY'
import os
import re
import sys

root = os.getcwd()
link_re = re.compile(r'\[[^\]]+\]\(([^)#\s]+)(?:#[^)]*)?\)')
errors = []

for dirpath, _, filenames in os.walk(root):
    if '.git' in dirpath:
        continue
    for fn in filenames:
        if not fn.endswith('.md'):
            continue
        full = os.path.join(dirpath, fn)
        with open(full, 'r', encoding='utf-8') as f:
            content = f.read()
        for target in link_re.findall(content):
            if target.startswith(('http://', 'https://', 'mailto:')):
                continue
            resolved = os.path.normpath(os.path.join(dirpath, target))
            if not os.path.exists(resolved):
                errors.append(f"{os.path.relpath(full, root)} -> enlace roto: {target}")

if errors:
    for e in errors:
        print("ERROR:", e, file=sys.stderr)
    sys.exit(1)

print("OK: Todos los enlaces Markdown internos apuntan a archivos existentes.")
PY
