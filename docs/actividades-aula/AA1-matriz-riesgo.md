# AA1 · Matriz de riesgo (CE a)

- **Alumno:** José Vizuete
- **Fecha:** 2026-10-20
- **Tiempo estimado:** 20 min

> **Recordatorio:** `Riesgo = Probabilidad × Impacto`. Escala `1–4` (`1` insignificante, `2` baja, `3` mediana, `4` alta).  
> Niveles: **Bajo** `1–6` · **Medio** `8–9` · **Alto** `12–16`.

## Tabla de evaluación de riesgos (6 activos del aula/centro)

| Activo | Amenaza principal | Prob. (1–4) | Impacto (1–4) | Riesgo (`P×I`) | Nivel |
| :--- | :--- | :---: | :---: | :---: | :---: |
| Servidor de archivos | Infección por ransomware / Pérdida de datos | 2 | 4 | 8 | Medio |
| Switch del aula | Fallo eléctrico / Sobretensión | 2 | 3 | 6 | Bajo |
| Portátil docente | Robo o pérdida del dispositivo | 3 | 3 | 9 | Medio |
| NAS de copias de seguridad | Ataque de ransomware / Borrado accidental | 2 | 4 | 8 | Medio |
| Web del centro | Ataque de denegación de servicio (DDoS) / Defacement | 3 | 2 | 6 | Bajo |
| **Credenciales de usuarios** | **Phishing / Robo de credenciales** | **3** | **4** | **12** | **Alto** |

## Cuestión

**¿Qué activo tratarías primero y por qué?**

Se trataría primero el activo **Credenciales de usuarios** por presentar un nivel de riesgo **Alto (12)**, ya que el compromiso de acceso permite escalar privilegios y comprometer los demás activos (servidor, NAS, web).
