# AA9 · Fases del análisis forense (CE i)

- **Alumno:** José Vizuete
- **Fecha:** 2026-10-20
- **Tiempo estimado:** 20 min

## 1. Orden cronológico de las 9 fases

1. Cumplimiento legal y ético
2. Estudio inicial (asegurar la escena)
3. Identificación de evidencias (inventario)
4. Preservación de evidencias
5. Adquisición de datos (copia bit a bit)
6. Análisis de la evidencia
7. Análisis de malware
8. Recuperación de datos
9. Documentación y reporte

## 2. Cadena de custodia

Es el registro cronológico e ininterrumpido que documenta el hallazgo, custodia, control, transferencia y análisis de las evidencias. Una mala manipulación puede provocar la contaminación de la prueba o falta de veracidad, invalidándola legalmente en un proceso judicial.

## 3. Fines del análisis forense

- **Preventivo:** Identificar vulnerabilidades antes de que ocurra un ataque.
- **Correctivo:** Determinar la causa raíz para aplicar parches tras un incidente.
- **Probatorio:** Obtener evidencias válidas para un proceso judicial.
- **Auditor:** Evaluar el grado de cumplimiento de normativas de seguridad.

## 4. Caso práctico (ransomware en portátil encendido)

- **a) Primeros minutos (qué hacer y qué no hacer):** Desconectar inmediatamente el cable de red/Wi-Fi. No apagar ni reiniciar el equipo para no perder la memoria RAM volátil.
- **b) Copias y orden de volatilidad:** Extraer la memoria RAM en caliente y luego realizar una copia bit a bit del almacenamiento.
- **c) Demostración de fidelidad de la copia:** Mediante el cálculo y comparación de valores hash (`SHA-256`) antes y después del duplicado.
- **d) Registro en la cadena de custodia:** Fecha, hora, identidad del custodio, acción realizada y hash verificado de la imagen creada.
