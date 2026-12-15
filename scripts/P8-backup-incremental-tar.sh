#!/usr/bin/env bash
# P8 · Copias de seguridad incrementales con tar + verificación diff y sha256sum
set -euo pipefail

LAB_DIR="${1:-$HOME/lab}"
mkdir -p "$LAB_DIR"/{datos,copias,restore}
cd "$LAB_DIR"

echo "[1/6] Creando ficheros iniciales..."
for i in 1 2 3; do
  echo "v1" > "datos/doc${i}.txt"
done

echo "[2/6] Nivel 0: copia completa..."
tar --listed-incremental=copias/datos.snar -czf copias/full.tar.gz datos
sleep 2

echo "[3/6] Primera incremental (modificación y creación)..."
echo "v2" >> datos/doc1.txt
echo "nuevo" > datos/doc4.txt
tar --listed-incremental=copias/datos.snar -czf copias/inc1.tar.gz datos
sleep 2

echo "[4/6] Segunda incremental (borrado y modificación)..."
rm -f datos/doc2.txt
echo "v2" >> datos/doc3.txt
tar --listed-incremental=copias/datos.snar -czf copias/inc2.tar.gz datos

echo "[5/6] Restaurando cadena completa y verificando con diff -r..."
for f in full inc1 inc2; do
  tar --listed-incremental=/dev/null -xzf "copias/${f}.tar.gz" -C restore
done
diff -r datos restore/datos && echo "Sin diferencias"

echo "[6/6] Generando y comprobando hashes SHA-256..."
(
  cd copias
  sha256sum *.tar.gz > SHA256SUMS
  sha256sum -c SHA256SUMS
)
