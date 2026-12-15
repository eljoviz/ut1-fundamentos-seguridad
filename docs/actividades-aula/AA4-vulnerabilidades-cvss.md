# AA4 · Clasificar vulnerabilidades y puntuación CVSS v4.0 (CE c)

- **Alumno:** José Vizuete
- **Fecha:** 2026-10-20
- **Duración:** 45–50 min

## Parte 1 — Clasificación por tipología y origen

| # | Vulnerabilidad | Tipología | Origen | Salvaguarda propuesta |
| :---: | :--- | :--- | :--- | :--- |
| 1 | Inyección SQL en el formulario de acceso de una web | Técnica | Diseño / Implementación | Uso de consultas preparadas (*Prepared Statements*) y validación de entradas |
| 2 | XSS reflejado en el buscador del portal | Técnica | Implementación | Sanitización y codificación de salidas de datos HTML/JavaScript |
| 3 | Router con credenciales por defecto (`admin/admin`) | Técnica | Configuración | Cambiar las credenciales predeterminadas por una clave robusta en el primer uso |
| 4 | Servidor con OpenSSL sin actualizar (CVE conocida) | Técnica | Procedimiento / Mantenimiento | Gestión de parches y actualización inmediata del software crítico |
| 5 | Puerto de administración (SSH/RDP) accesible desde Internet | Técnica | Configuración | Restringir acceso a puertos de administración mediante cortafuegos/VPN y bastionado |
| 6 | Empleado reutiliza la misma contraseña en varios servicios | Humana | Formación / Procedimiento | Implantar gestores de contraseñas y política de claves únicas |
| 7 | Contraseña apuntada en un post-it pegado al monitor | Humana / Física | Procedimiento / Acceso físico | Política de mesa limpia y concienciación en seguridad física |
| 8 | CPD sin sistema de extinción de incendios | Física | Ambiental / Diseño | Instalación de sistema automático de extinción por gas inocuo |
| 9 | Sala de servidores con puerta abierta, sin control de acceso | Física | Acceso físico / Procedimiento | Control de acceso con cerradura electrónica/tarjeta y registros de entrada |
| 10 | Carpeta con datos sensibles con permisos `777` | Técnica | Configuración | Aplicar el principio de mínimo privilegio asignando permisos restringidos (ej. `750` / `640`) |
| 11 | La organización no tiene política de copias de seguridad | Humana / Org. | Procedimiento | Definir y documentar una política oficial de copias de seguridad (regla 3-2-1) |
| 12 | No se dan de baja las cuentas de empleados que causan baja | Humana / Org. | Procedimiento | Procedimiento automatizado de *offboarding* y deshabilitación de cuentas en IAM/AD |
| 13 | Desbordamiento de búfer en un servicio escrito en C | Técnica | Implementación / Diseño | Uso de lenguajes seguros o verificación estricta de límites en buffers (compiladores con depuración) |
| 14 | La aplicación transmite credenciales por HTTP (sin TLS) | Técnica | Configuración / Diseño | Implementar protocolos seguros HTTPS/TLS y cabecera HSTS |
| 15 | Personal que abre adjuntos de correos sin verificar remitente | Humana | Formación | Plan de concienciación sobre phishing y filtrado antispam en correo |

---

## Parte 2 — Puntuación CVSS v4.0

- **Vulnerabilidad elegida:** N.º 1 (Inyección SQL en el formulario de acceso de una web)
- **Vector CVSS v4.0:**
  ```text
  CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
  ```
- **Nota:** `9.3` · **Banda de severidad:** **Crítica**
- **Justificación de dos métricas Base:**
  - `AV:N` (*Network*): la vulnerabilidad es explotable remotamente a través de Internet sin acceso previo.
  - `PR:N` (*Privileges Required: None*): cualquier usuario no autenticado puede enviar cargas maliciosas en el formulario.
- **¿Cambiaría la prioridad en otro contexto? ¿Por qué?**
  Sí; si la aplicación estuviera aislada en una red interna sin datos personales ni críticos, la métrica *Environmental* ajustaría el impacto a un nivel inferior, reduciendo la severidad efectiva para priorizar parches en servicios expuestos a Internet.
