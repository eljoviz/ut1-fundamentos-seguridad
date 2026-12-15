# P7 · SAI: tipos, dimensionado y monitorización (CE a/b)

## 1. Tipos de SAI

| Tipo | Funcionamiento | Tiempo de transferencia | Uso típico |
| :--- | :--- | :--- | :--- |
| **Offline / standby** | Alimenta de la red; conmuta a batería al fallar | Mayor (unos ms) | Equipos no críticos, ofimática |
| **Línea interactiva** | Regula tensión con AVR sin pasar a batería | Bajo | Servidores pequeños, pymes |
| **Online / doble conversión** | Siempre alimenta desde inversor/batería | Nulo | CPD, equipos críticos |

---

## 2. Método de dimensionado

1. Sumar el consumo real en vatios (`W`).
2. Aplicar un margen de crecimiento (`~25 %`).
3. Convertir a potencia aparente: `VA = W / FP` (con `FP ≈ 0,9`).

---

## 3. Ejercicio: armario de comunicaciones del aula

| Equipo | Consumo real (W) |
| :--- | :---: |
| Servidor de ficheros | 300 |
| NAS de copias | 60 |
| Switch | 40 |
| Router/cortafuegos | 30 |

- **a) Carga total:** `300 + 60 + 40 + 30 = 430 W` *(nota: en el caso de ejemplo con 460 W da 575 W y 638,89 VA; con 430 W da 537,5 W y 597,22 VA)*.
- **b) Con margen del 25 %:** `430 W × 1,25 = 537,5 W`.
- **c) Conversión a VA (`FP = 0,9`):** `537,5 W / 0,9 = 597,22 VA`.
- **d) Modelo comercial seleccionado:** **Master Power SAI UPS 1300VA 720W Line Interactive AVR 4 Schuko**.
  - **Justificación:** Línea Interactiva con AVR. Ofrece `1300 VA` (superando holgadamente los `597 VA` calculados) y `720 W` de potencia activa máxima frente a los `537,5 W` proyectados con margen del 25 %.
- **e) Autonomía estimada:** entre `10` y `15 minutos` a media carga, suficiente para un apagado controlado.
