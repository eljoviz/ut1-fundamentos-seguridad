# UT1 · Fundamentos de la Seguridad Informática (SAD — 2.º ASIR)

![ASIR](https://img.shields.io/badge/Ciclo-2.%C2%BA%20ASIR-1d4ed8?style=flat-square)
![Módulo](https://img.shields.io/badge/M%C3%B3dulo-SAD%20%C2%B7%20RA1-0f172a?style=flat-square)
![Cifrado](https://img.shields.io/badge/Cifrado-LUKS2%20%2B%20LVM-166534?style=flat-square)
[![CI](https://github.com/eljoviz/ut1-fundamentos-seguridad/actions/workflows/ci.yml/badge.svg)](https://github.com/eljoviz/ut1-fundamentos-seguridad/actions/workflows/ci.yml)
![Licencia](https://img.shields.io/badge/Licencia-MIT-64748b?style=flat-square)

Repositorio de documentación, prácticas de laboratorio, scripts reproducibles, plantillas de configuración y evidencias verificadas correspondientes a la **Unidad de Trabajo 1 (UT1)** del módulo **Seguridad y Alta Disponibilidad (SAD)** (**2.º ASIR · RA1**).

- **Autor:** José Vizuete (`jose215` / `2asird`)
- **Repositorio:** [github.com/eljoviz/ut1-fundamentos-seguridad](https://github.com/eljoviz/ut1-fundamentos-seguridad)
- **Memoria de entrega en PDF:** [Entrega_UT1_SAD_Jose_Vizuete.pdf](Entrega_UT1_SAD_Jose_Vizuete.pdf)
- **Módulo:** Seguridad y Alta Disponibilidad (SAD) — RA1 (`CE a` – `CE i`)

---

## Estructura del repositorio

```text
sad-ut1-fundamentos-seguridad/
├── README.md                          # Este índice general
├── .gitignore                         # Exclusión de claves reales, imágenes y temporales
├── docs/
│   ├── criterios-y-secuenciacion.md   # §0 Mapa de criterios (RA1) y Parte C (Secuenciación 16 h)
│   ├── actividades-aula/              # Parte A: Actividades de aula (AA1–AA9)
│   └── practicas-laboratorio/         # Parte B: Prácticas de laboratorio (P1–P9)
├── scripts/                           # Scripts reproducibles de configuración y verificación
├── config/                            # Plantillas de ficheros de configuración (/etc/security, GRUB, crypttab, fstab)
└── evidencias/                        # Registro de capturas y salidas de comprobación verificadas
```

---

## Índice de contenidos

### 0. Marco y criterios de evaluación
- [Mapa de criterios RA1 y secuenciación (16 h)](docs/criterios-y-secuenciacion.md)

### Parte A · Actividades de aula (`AA1` – `AA9`)

| Código | Título | CE | Documento |
| :--- | :--- | :---: | :--- |
| **AA1** | Matriz de riesgo | `a` | [AA1-matriz-riesgo.md](docs/actividades-aula/AA1-matriz-riesgo.md) |
| **AA2** | Análisis de un incidente | `a` | [AA2-analisis-incidente.md](docs/actividades-aula/AA2-analisis-incidente.md) |
| **AA3** | Clasificar medidas de seguridad | `b` | [AA3-clasificar-medidas.md](docs/actividades-aula/AA3-clasificar-medidas.md) |
| **AA4** | Clasificar vulnerabilidades y CVSS v4.0 | `c` | [AA4-vulnerabilidades-cvss.md](docs/actividades-aula/AA4-vulnerabilidades-cvss.md) |
| **AA5** | Ingeniería social | `d` | [AA5-ingenieria-social.md](docs/actividades-aula/AA5-ingenieria-social.md) |
| **AA6** | Biometría: ventajas y límites | `f` | [AA6-biometria.md](docs/actividades-aula/AA6-biometria.md) |
| **AA7** | Criptografía en reposo y en tránsito | `g` | [AA7-criptografia-reposo-transito.md](docs/actividades-aula/AA7-criptografia-reposo-transito.md) |
| **AA8** | Diseño de protección perimetral | `h` | [AA8-proteccion-perimetral.md](docs/actividades-aula/AA8-proteccion-perimetral.md) |
| **AA9** | Fases del análisis forense | `i` | [AA9-analisis-forense.md](docs/actividades-aula/AA9-analisis-forense.md) |

### Parte B · Prácticas de laboratorio (`P1` – `P9`)

| Código | Título | CE | Documentación | Recursos / Scripts |
| :--- | :--- | :---: | :--- | :--- |
| **P1** | Directivas de seguridad local en Windows | `e` | [P1-directivas-windows.md](docs/practicas-laboratorio/P1-directivas-windows.md) | [P1-windows-secpol.ps1](scripts/P1-windows-secpol.ps1) |
| **P2** | Política de contraseñas en Linux (PAM) | `e` | [P2-politica-pam-linux.md](docs/practicas-laboratorio/P2-politica-pam-linux.md) | [P2-pam-pwquality-faillock.sh](scripts/P2-pam-pwquality-faillock.sh) |
| **P3** | Cifrado de una carpeta con eCryptfs (optativa) | `g` | [P3-ecryptfs.md](docs/practicas-laboratorio/P3-ecryptfs.md) | — |
| **P4** | Recuperación de credenciales (Ophcrack / John) | `g` | [P4-recuperacion-credenciales.md](docs/practicas-laboratorio/P4-recuperacion-credenciales.md) | — |
| **P5** | Integridad y anti-rootkit: SFC, DISM y rkhunter | `a` | [P5-integridad-antirootkit.md](docs/practicas-laboratorio/P5-integridad-antirootkit.md) | — |
| **P6** | Proteger el gestor de arranque GRUB | `h` | [P6-proteger-grub.md](docs/practicas-laboratorio/P6-proteger-grub.md) | [p6-grub-40_custom.example](config/p6-grub-40_custom.example) |
| **P7** | SAI: tipos, dimensionado y monitorización | `a, b` | [P7-sai-dimensionado.md](docs/practicas-laboratorio/P7-sai-dimensionado.md) | — |
| **P8** | Copias de seguridad incrementales con `tar` | `a, b` | [P8-copias-incrementales-tar.md](docs/practicas-laboratorio/P8-copias-incrementales-tar.md) | [P8-backup-incremental-tar.sh](scripts/P8-backup-incremental-tar.sh) |
| **P9** | **Cifrado de volúmenes con LUKS2 + LVM** | `g` | [P9-cifrado-luks.md](docs/practicas-laboratorio/P9-cifrado-luks.md) · [Anexo Troubleshooting](docs/practicas-laboratorio/P9-troubleshooting-luks.md) | [P9-luks-lvm-setup.sh](scripts/P9-luks-lvm-setup.sh) · [P9-luks-verify.sh](scripts/P9-luks-verify.sh) |

---

## Validación automática (CI)

El repositorio incluye un flujo de **GitHub Actions** ([`.github/workflows/ci.yml`](.github/workflows/ci.yml)) y el script local [`scripts/verify-repo.sh`](scripts/verify-repo.sh) que verifican:
- Existencia de todos los entregables obligatorios (`RA1`).
- Sintaxis de todos los scripts Bash (`bash -n`) y análisis estático con `ShellCheck`.
- Integridad de todos los enlaces internos en Markdown.

```bash
./scripts/verify-repo.sh
```

---

## Evidencias y capturas verificadas

Todas las capturas de pantalla de la entrega han sido transcritas y analizadas en [`evidencias/`](evidencias/README.md):

- **P1 (Windows):** [P1-windows-capturas.md](evidencias/P1-windows-capturas.md) (`net accounts`, `secedit`, `auditpol`, rechazo `New-LocalUser`, eventos `4625`/`4624`)
- **P2 (Linux PAM):** [P2-pam-capturas.md](evidencias/P2-pam-capturas.md) (`journalctl` en `debian215`)
- **P5 (Anti-rootkit):** [P5-rkhunter-capturas.md](evidencias/P5-rkhunter-capturas.md) (`rkhunter 1.4.6` + análisis de avisos)
- **P6 (GRUB):** [P6-grub-capturas.md](evidencias/P6-grub-capturas.md) (prompt PBKDF2 en Debian 13)
- **P8 (Backups `tar`):** [P8-tar-capturas.md](evidencias/P8-tar-capturas.md) (`diff -r`, `sha256sum -c`, `tree lab`)
- **P9 (LUKS2 + LVM):** [P9-luks-capturas.md](evidencias/P9-luks-capturas.md) (`lsblk -f` completo en `debian13`)

---

## Entregables mínimos exigibles (RA1)

1. **P1 / P2:** Capturas de la política de contraseñas aplicada en Windows y en Linux, incluyendo mensajes de rechazo (`CE e`).
2. **P5:** Log de SFC (extracto `CBS.log`) + informe de `rkhunter` (`CE a`, integridad).
3. **P7:** Cálculo de dimensionado del SAI con el tipo elegido y justificado, y captura de monitorización (`CE a/b`, disponibilidad).
4. **P8:** Salidas de las copias completa e incrementales, restauración verificada con `diff -r` y comprobación de hashes (`CE a/b`, disponibilidad).
5. **P9 (y opcionalmente P3):** Evidencias del volumen LUKS2 sobre LVM, gestión de keyslots, respaldo de cabecera y montaje automático (`CE g`, reposo).
6. **AA7:** Capturas de GnuPG, TLS y SSH con respuestas (`CE g`, tránsito).
7. **P4:** Documento del proceso Ophcrack/John con conclusiones sobre longitud y complejidad (`CE g`, refuerzo).
8. **AA8:** Esquema perimetral y tabla de defensa en profundidad (`CE h`).

---

> [!IMPORTANT]
> Todas las prácticas de recuperación de credenciales (**P4**), control de arranque (**P6**) y cifrado de volúmenes (**P9**) se realizan exclusivamente sobre máquinas virtuales propias o autorizadas del laboratorio docente, tomando instantáneas previas antes de modificar discos o configuraciones de arranque.
