# P4 · Recuperación de credenciales: por qué la longitud importa (CE g)

> **Ámbito:** Trabajo autónomo guiado exclusivamente en máquinas virtuales propias del laboratorio.

## Objetivo
Evidenciar la debilidad de contraseñas cortas/simples frente a ataques con tablas *rainbow* o diccionario, y la fortaleza de contraseñas largas y complejas.

---

## A) Windows 7 — Ophcrack (LiveCD, tablas rainbow)

1. En una VM de Windows 7, configurar contraseñas cortas y simples a los usuarios y apagar la VM.
2. Arrancar desde el LiveCD de Ophcrack (`ophcrack.sourceforge.net`) en modo gráfico automático. Ophcrack lee los hashes de `C:\Windows\System32\Config` y los ataca con tablas rainbow y diccionario.
3. Repetir cambiando una contraseña recuperada por otra larga, con espacios y caracteres especiales, y comparar el resultado.

---

## B) Linux — John the Ripper sobre `/etc/shadow`

1. Revisar `/etc/shadow` (como `root`). La 2.ª columna contiene el hash; el prefijo indica el algoritmo:
   - `$1$` = MD5
   - `$5$` = SHA-256
   - `$6$` = SHA-512
   - `$y$` = yescrypt
2. Combinar `passwd` y `shadow`:
   ```bash
   sudo unshadow /etc/passwd /etc/shadow > crackme.txt
   ```
3. Ejecutar ataques progresivos y mostrar resultados:
   ```bash
   john --single crackme.txt                                   # reglas simples + nombre
   john --wordlist=/usr/share/wordlists/rockyou.txt crackme.txt # diccionario
   john --incremental crackme.txt                              # fuerza bruta
   john --show crackme.txt                                     # ver resultados
   ```

## Conclusión
Documentar el tiempo que tarda cada tipo de contraseña en ser recuperada y justificar por qué la **longitud** y la **entropía** son determinantes frente a ataques offline.
