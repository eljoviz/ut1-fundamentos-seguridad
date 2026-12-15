# AA8 · Diseño de protección perimetral (CE h)

- **Alumno:** José Vizuete
- **Fecha:** 2026-10-20
- **Tiempo estimado:** 30 min

## Escenario
Pyme con servidor web/correo público, servidores internos (ficheros, BD), puestos de empleados, wifi de invitados y personal en teletrabajo.

## Esquema lógico de defensa en profundidad

```text
                       [ Internet ]
                            │
                 ┌──────────┴──────────┐
                 │  Router / Firewall  │ ◄── IDS / IPS
                 │      Frontera       │
                 └────┬─────┬─────┬────┘
                      │     │     │
        ┌─────────────┘     │     └──────────────┐
        ▼                   ▼                    ▼
  ┌───────────┐      ┌─────────────┐      ┌─────────────┐
  │    DMZ    │      │  Red WiFi   │      │    VPN      │
  │ Web/Mail  │      │  Invitados  │      │ Teletrabajo │
  └───────────┘      │  (Aislada)  │      └──────┬──────┘
                     └─────────────┘             │
                            ┌────────────────────┘
                            ▼
                 ┌─────────────────────┐
                 │  LAN Interna (VLAN) │
                 │  - Empleados        │
                 │  - Ficheros / BD    │
                 └─────────────────────┘
```

## Justificación por capas

| Elemento | Función | Qué protege / de qué |
| :--- | :--- | :--- |
| **Router / cortafuegos frontera** | Filtrado de paquetes e inspección del tráfico de red externo | Red interna de accesos externos directos no autorizados |
| **DMZ (web/correo)** | Aislamiento de servicios públicos expuestos | Servidores internos si los servicios públicos resultan comprometidos |
| **Segmentación en VLAN** | División lógica de la red interna por departamentos | Movimiento lateral no autorizado de amenazas dentro de la LAN |
| **IDS/IPS** | Análisis de patrones de intrusión y firma de ataques | Ataques conocidos, malware y escaneos maliciosos |
| **VPN (teletrabajo)** | Canal cifrado y autenticado para clientes remotos | Intercepción de credenciales e información en redes públicas |
| **Red de invitados aislada** | Acceso exclusivo a Internet sin acceso a la LAN | Infestación o accesos no deseados desde dispositivos no corporativos |

## Cuestión

**¿Por qué el servidor web va en la DMZ y no en la LAN interna?**  
El servidor web va en la DMZ para evitar que un atacante que logre comprometer la aplicación web pueda acceder de forma directa e irrestricta a la red local sensible (LAN) y sus bases de datos.
