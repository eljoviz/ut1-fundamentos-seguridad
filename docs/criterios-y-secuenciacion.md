# 0. Mapa de criterios (RA1) y secuenciación docente

## Cobertura de criterios de evaluación (RA1)

| CE | Criterio | Peso | Teoría (apuntes) | Actividad de aula | Práctica |
| :---: | :--- | :---: | :--- | :--- | :--- |
| **a** | Valorar la importancia de asegurar privacidad, coherencia y disponibilidad | 1,59 | §3, §4, §6.2, §12 | AA1, AA2 | P5, P7, P8 |
| **b** | Describir las diferencias entre seguridad física y lógica | 1,59 | §5, §6 | AA3 | P7, P8 |
| **c** | Clasificar las principales vulnerabilidades según tipología y origen | 1,59 | §11 | AA4 | — |
| **d** | Contrastar la incidencia de la ingeniería social en los fraudes informáticos | 1,59 | §9 | AA5 | — |
| **e** | Adoptar políticas de contraseñas | 1,59 | §8.2 | — | P1, P2 |
| **f** | Valorar las ventajas de los sistemas biométricos | 1,59 | §8.3 | AA6 | — |
| **g** | Aplicar técnicas criptográficas en almacenamiento y transmisión | 1,59 | §10 | AA7 | P3, P4, P9 |
| **h** | Reconocer la necesidad de un plan integral de protección perimetral | 1,59 | §13, §8.1 | AA8 | P6 (arranque) |
| **i** | Identificar las fases del análisis forense ante ataques | 1,59 | §14 | AA9 | — |
| **Total** | **RA1** | **14,31** | | | |

---

## Ámbito de laboratorio

- Las prácticas de recuperación de credenciales (**P4**) y de acceso por GRUB (**P6**) se realizan exclusivamente sobre máquinas virtuales propias o autorizadas por el centro, con fines de comprensión de la seguridad. No se aplican sobre sistemas de terceros.
- En **LUKS (P9)** y en **SSH (AA7)** se realiza una instantánea de la máquina virtual antes de comenzar.
- La simulación de corte eléctrico de **P7** se efectúa únicamente con equipos de prueba.

---

## Parte C · Secuenciación por sesiones (16 h)

| Sesión | h | Bloque | Contenido | Actividad / Práctica | CE |
| :---: | :---: | :--- | :--- | :--- | :---: |
| 1 | 1 | 0. Presentación | ¿Por qué/qué proteger?, proceso de protección; RA/CE | Diagnóstico inicial | — |
| 2–3 | 2 | 1. Conceptos y CIDAN | Confidencialidad, integridad, disponibilidad, autenticación, no repudio; activo, amenaza, vulnerabilidad, riesgo | AA1, AA2, AA4 | a, c |
| 4 | 1 | 2. Física / lógica | Barreras físicas y lógicas; medidas preventivas/reactivas | AA3 | b |
| 5 | 1 | 3. Seguridad pasiva I: SAI | Tipos, dimensionado W→VA, autonomía, monitorización | P7 | a, b |
| 6 | 1 | 4. Seguridad pasiva II: copias | Completa, incremental y diferencial; regla 3-2-1; `tar` y `.snar` | P8 | a, b |
| 7 | 1 | 5. Ingeniería social | Phishing, spear phishing, smishing, vishing, baiting | AA5 | d |
| 8–9 | 2 | 6. Control de acceso | Políticas de contraseñas; PAM; biometría | P1, P2, AA6 | e, f |
| 10 | 1 | 7. Integridad y anti-rootkit | Rootkits; SFC y DISM (Windows); `rkhunter` (Linux) | P5 | a |
| 11 | 1 | 8. Criptografía aplicada | Cifrado simétrico/asimétrico; hash; GnuPG, TLS, SSH | AA7 | g |
| 12–13 | 2 | 9. Cifrado de volúmenes | `dm-crypt`, LUKS, keyslots, cabecera, `crypttab` | P9 | g |
| 14 | 1 | 10. Perímetro y arranque | Cortafuegos, DMZ, VLAN, VPN; protección de GRUB | AA8, P6 | h |
| 15 | 1 | 11. Análisis forense | Fases del análisis forense; cadena de custodia | AA9 | i |
| 16 | 1 | 12. Evaluación | Prueba práctica / teórica global del RA1 | Examen UT1 | todos |
