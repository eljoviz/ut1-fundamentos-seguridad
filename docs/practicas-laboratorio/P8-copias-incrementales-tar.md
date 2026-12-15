# P8 · Copias de seguridad incrementales con `tar` (CE a/b)

- **Entorno verificado en captura:** `2asird@pc215:~/lab`

## Procedimiento completo

```bash
# 1) Preparar el laboratorio
mkdir -p ~/lab/{datos,copias,restore} && cd ~/lab
for i in 1 2 3; do echo v1 > datos/doc$i.txt; done

# 2) Nivel 0: copia completa
tar --listed-incremental=copias/datos.snar -czf copias/full.tar.gz datos
sleep 2

# 3) Primera incremental
echo v2 >> datos/doc1.txt
echo nuevo > datos/doc4.txt
tar --listed-incremental=copias/datos.snar -czf copias/inc1.tar.gz datos
sleep 2

# 4) Segunda incremental (con un borrado)
rm datos/doc2.txt
echo v2 >> datos/doc3.txt
tar --listed-incremental=copias/datos.snar -czf copias/inc2.tar.gz datos

# 5) Restaurar la cadena y verificar
for f in full inc1 inc2; do
  tar --listed-incremental=/dev/null -xzf copias/$f.tar.gz -C restore
done
diff -r datos restore/datos && echo "Sin diferencias"

# 6) Integridad con hashes
cd copias
sha256sum *.tar.gz > SHA256SUMS
sha256sum -c SHA256SUMS
```

## Salida verificada en captura (`2asird@pc215:~/lab`)

```text
Sin diferencias
full.tar.gz: OK
inc1.tar.gz: OK
inc2.tar.gz: OK
```

Árbol resultante observado con `tree lab`:

```text
lab
├── copias
│   ├── datos.snar
│   ├── full.tar.gz
│   ├── inc1.tar.gz
│   ├── inc2.tar.gz
│   └── SHA256SUMS
├── datos
│   ├── doc1.txt
│   ├── doc3.txt
│   └── doc4.txt
└── restore
    └── datos
        ├── doc1.txt
        ├── doc3.txt
        └── doc4.txt

5 directories, 11 files
```

Ver script reproducible en [scripts/P8-backup-incremental-tar.sh](../../scripts/P8-backup-incremental-tar.sh) y transcripción íntegra en [evidencias/P8-tar-capturas.md](../../evidencias/P8-tar-capturas.md).

```mermaid
flowchart LR
    D0["datos/<br/>doc1, doc2, doc3"] -->|"Nivel 0<br/>datos.snar"| F["full.tar.gz"]
    D1["+ doc4<br/>~ doc1"] -->|"Nivel 1<br/>datos.snar"| I1["inc1.tar.gz"]
    D2["- doc2<br/>~ doc3"] -->|"Nivel 2<br/>datos.snar"| I2["inc2.tar.gz"]
    F & I1 & I2 -->|"tar --listed-incremental=/dev/null"| R["restore/datos/"]
    R -->|"diff -r"| OK["Sin diferencias + sha256sum OK"]
```
