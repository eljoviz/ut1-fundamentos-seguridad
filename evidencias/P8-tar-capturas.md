# Evidencias P8 · Copias de seguridad incrementales con `tar`

Transcripción completa de la sesión en **`2asird@pc215:~/lab`** (Pág. 36).

```text
2asird@pc215:/opt/lampp/htdocs$ cd
2asird@pc215:~$ mkdir -p ~/lab/{datos,copias,restore}
cd ~/lab
for i in 1 2 3; do echo v1 > datos/doc$i.txt; done
2asird@pc215:~/lab$ tar --listed-incremental=copias/datos.snar -czf copias/full.tar.gz datos
sleep 2
2asird@pc215:~/lab$ echo v2 >> datos/doc1.txt
echo nuevo > datos/doc4.txt
tar --listed-incremental=copias/datos.snar -czf copias/inc1.tar.gz datos
sleep 2
2asird@pc215:~/lab$ rm datos/doc2.txt
echo v2 >> datos/doc3.txt
tar --listed-incremental=copias/datos.snar -czf copias/inc2.tar.gz datos
2asird@pc215:~/lab$ for f in full inc1 inc2; do tar --listed-incremental=/dev/null -xzf copias/$f.tar.gz -C restore; done
diff -r datos restore/datos && echo "Sin diferencias"
Sin diferencias
2asird@pc215:~/lab$ cd copias
2asird@pc215:~/lab/copias$ sha256sum *.tar.gz > SHA256SUMS
2asird@pc215:~/lab/copias$ sha256sum -c SHA256SUMS
full.tar.gz: OK
inc1.tar.gz: OK
inc2.tar.gz: OK
2asird@pc215:~/lab/copias$ cd ..
2asird@pc215:~/lab$ cd ..
2asird@pc215:~$ tree lab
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

### Puntos clave verificados
1. El fichero incremental `datos.snar` registra correctamente **altas** (`doc4.txt`), **modificaciones** (`doc1.txt`, `doc3.txt`) y **borrados** (`doc2.txt` desaparece también en `restore/datos` al aplicar `inc2.tar.gz` con `--listed-incremental=/dev/null`).
2. `diff -r datos restore/datos` devuelve código de salida `0` e imprime `Sin diferencias`.
3. `sha256sum -c SHA256SUMS` valida la integridad de los 3 archivos comprimidos (`OK`).
