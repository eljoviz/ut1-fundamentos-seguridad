# AA6 · Biometría: ventajas y límites (CE f)

- **Alumno:** José Vizuete
- **Fecha:** 2026-10-20
- **Tiempo estimado:** 20 min

> **Conceptos previos:**  
> - **FAR** (Tasa de Falsa Aceptación): aceptar a un impostor.  
> - **FRR** (Tasa de Falso Rechazo): rechazar al usuario legítimo.  
> Ajustar el umbral para bajar una métrica sube la otra.

## 1. Ventajas vs. Limitaciones y riesgos

| Ventajas | Limitaciones / riesgos |
| :--- | :--- |
| Comodidad (no requiere memorizar claves); dificultad de suplantación directa. | Imposibilidad de cambiar el dato si se compromete; falsos positivos/negativos (FAR/FRR). |
| Mayor rapidez en la autenticación e identificación del usuario. | Posibles problemas de aceptación por privacidad o motivos religiosos/culturales. |

## 2. Dato biométrico y RGPD

Es una **categoría especial de dato personal e irrevocable**; su filtrado supone un riesgo de discriminación e identidad permanente para la persona.

## 3. Toma de postura

La usaría como **factor combinado (MFA)** junto con algo que se sabe (contraseña) o se tiene (token), ya que ningún sistema biométrico es 100 % infalible ante falsos rechazos o ataques de reproducción.
