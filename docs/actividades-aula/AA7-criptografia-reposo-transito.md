# AA7 · Criptografía en reposo y en tránsito (CE g)

- **Alumno:** José Vizuete
- **Fecha:** 2026-10-20
- **Tiempo estimado:** 50–60 min
- **Material:** dos usuarios / dos VM Linux en red interna, `gnupg`, `openssl`, Wireshark o `tshark`, `openssh-client` / `openssh-server`.

---

## Parte 1 · GnuPG: almacenamiento y envío

1. Generar par de claves (caducidad 1 año) y anotar huella:
   ```bash
   gpg --full-generate-key
   gpg --list-keys --fingerprint
   ```
2. Cifrado simétrico y descifrado:
   ```bash
   gpg --symmetric --cipher-algo AES256 informe.txt
   gpg --decrypt informe.txt.gpg
   ```
3. Exportar e importar clave pública (verificando huella por voz):
   ```bash
   gpg --armor --export tu@correo > pub_tuyo.asc
   gpg --import pub_companero.asc
   ```
4. Cifrado asimétrico (envío):
   ```bash
   gpg --encrypt --armor --recipient su@correo informe.txt
   gpg --decrypt informe.txt.asc
   ```
5. Firma digital y verificación (y prueba de alteración de 1 byte):
   ```bash
   gpg --detach-sign --armor informe.txt
   gpg --verify informe.txt.asc informe.txt
   ```

---

## Parte 2 · TLS: inspeccionar el canal

1. Consultar certificado de una web:
   ```bash
   openssl s_client -connect <dominio>:443 -servername <dominio> </dev/null \
     | openssl x509 -noout -subject -issuer -dates -fingerprint -sha256
   ```
2. Capturar con Wireshark / `tshark` filtrando `tls.handshake.type == 1` (ClientHello) y `== 2` (ServerHello), anotando versión TLS, cipher suite, SNI y certificado.
3. Comprobar que `Application Data` viaja cifrado.
4. Contrastar con HTTP sin TLS usando *Follow TCP stream*.

---

## Parte 3 · SSH con par de claves

1. Generar clave Ed25519 y copiarla al servidor:
   ```bash
   ssh-keygen -t ed25519
   ssh-copy-id usuario@servidor
   ```
2. Verificar la huella real del servidor y localizar la entrada en `~/.ssh/known_hosts`:
   ```bash
   ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
   ```
3. Deshabilitar acceso por contraseña en `/etc/ssh/sshd_config` (`PasswordAuthentication no`), recargar servicio y comprobar que solo admite clave.

---

## Cierre comparativo

| Aspecto | En reposo | En tránsito |
| :--- | :--- | :--- |
| **Mecanismo usado** | Cifrado simétrico (GnuPG AES256) | TLS / SSH / GnuPG asimétrico |
| **Amenaza que cubre** | Acceso no autorizado a archivos almacenados o soporte físico robado | Intercepción, modificación e inspección del tráfico en red (*Eavesdropping* / MitM) |
| **Amenaza que no cubre** | Compromiso del equipo mientras está encendido y la clave cargada en memoria | Vulnerabilidades en los extremos (*endpoint*) o ingeniería social previa |

## Cuestiones resueltas

1. **¿Qué clave cifra y qué clave firma en asimétrico?**  
   Se cifra con la **clave pública del destinatario** para que solo él (poseedor de la privada) pueda descifrarlo; se firma con la **clave privada del emisor** para garantizar autenticidad e indiscutibilidad mediante la verificación pública con su clave.
2. **Riesgo de no verificar la huella en GnuPG o SSH:**  
   Riesgo de ataque *Man-in-the-Middle* (MitM), confiando en la clave de un suplantador y enviándole información confidencial cifrada.
3. **Diferencia observable entre HTTP y HTTPS en Wireshark:**  
   En HTTP se ven las cabeceras, peticiones, cookies y contraseñas en texto claro; en HTTPS solo se ven las direcciones IP de origen y destino, puerto y el SNI (nombre del servidor), permaneciendo el contenido cifrado.
4. **¿Por qué TLS combina cifrado asimétrico y simétrico?**  
   Usa cifrado asimétrico para la autenticación e intercambio seguro de una clave de sesión, y simétrico para la transferencia de datos por su mayor eficiencia y rendimiento computacional.
