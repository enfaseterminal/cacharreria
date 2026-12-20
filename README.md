# Cacharrería

Colección de aplicaciones pequeñas, widgets, ejemplos y proyectos de código de EnFaseTerminal.

**Página principal:** [cacharreria.enfaseterminal.com](http://cacharreria.enfaseterminal.com/)

**URL anterior de GitHub Pages:** [enfaseterminal.github.io/cacharreria/](https://enfaseterminal.github.io/cacharreria/)

**Repositorio:** [github.com/enfaseterminal/cacharreria](https://github.com/enfaseterminal/cacharreria)

La página principal enlaza a las aplicaciones publicadas. Sus rutas son relativas, así que funcionan tanto en el subdominio como en la URL anterior de GitHub Pages.

## Proyectos y recursos

### Arduino Flowchart

Editor web educativo para analizar sketches Arduino, generar diagramas de flujo y simular su ejecución. Este proyecto se ha trasladado a un repositorio independiente.

- **Aplicación:** [Abrir Arduino Flowchart](https://enfaseterminal.github.io/arduino-flujo/)
- **Repositorio y documentación:** [github.com/enfaseterminal/arduino-flujo](https://github.com/enfaseterminal/arduino-flujo)

### Alias en castellano

Hoja rápida de referencia de alias en español.

- **Aplicación:** [Abrir la hoja de referencia](./alias/alias-referencia-rapida.html)
- **Recurso:** `alias/alias-referencia-rapida.html`

### Buscar aplicación en Linux

Script Bash de diagnóstico para averiguar dónde está instalada una aplicación en Linux y con qué sistema se instaló (APT/DPKG, RPM, Pacman, APK, Snap, Flatpak y AppImage). Solo consulta información: no instala ni desinstala nada.

- **Documentación y descarga:** [Abrir la página del proyecto](./desinstalar_aplicaciones/)
- **Recursos:** `desinstalar_aplicaciones/buscar-aplicacion.sh` y `desinstalar_aplicaciones/README.md`.
- **Artículo del blog:** [Cómo encontrar y desinstalar cualquier aplicación en Linux (Guía definitiva)](https://www.enfaseterminal.com/2026/12/localizar-desinstalar-aplicaciones-linux.html)

### Generador de publicaciones sociales

Herramienta web para preparar publicaciones para redes sociales.

- **Aplicación:** [Abrir Social Poster Hub](./generar_social/)
- **Recursos:** `generar_social/index.html` y `generar_social/script.js`

### Guerra de barcos

Juego de Batalla Naval para MS-DOS, escrito en C.

- **Documentación:** [Leer instrucciones y estado del proyecto](./guerra_barcos_c/README.md)
- **Fuentes y ejecutable:** `ALEA.C`, `BARCOS.C`, `BARCOS.H`, `pchun.C` y `BARCOS.EXE`.
- El ejecutable está destinado a MS-DOS y puede probarse con DOSBox. La documentación detalla que faltan módulos necesarios para recompilarlo.

### Previsualizador de enlaces

Widget para mostrar previsualizaciones de enlaces al hacer clic o al pasar el cursor.

- **Aplicación:** [Abrir el previsualizador](./preview-enlace/)
- **Recursos:** `preview-enlace/index.html`, `preview-enlace/widget.html`, `preview-enlace/hover-preview.js`, `preview-enlace/ejemplo-hover.html`, `preview-enlace/ejemplo-completo.html`, `preview-enlace/ejemplo-insercion.html` y `preview-enlace/README.md`.

### Widget QR de página

Genera un código QR para compartir la URL de una página.

- **Versión independiente:** [Abrir el generador QR](./qr-pagina/standalone.html)
- **Widget para insertar:** [`widget.html`](./qr-pagina/widget.html) o [`widget-script.js`](./qr-pagina/widget-script.js)
- **Ejemplos y guía:** [`ejemplo-insercion.html`](./qr-pagina/ejemplo-insercion.html) y [`README.md`](./qr-pagina/README.md)

### Generador QR WiFi

Genera códigos QR para compartir redes WiFi con seguridad WPA, WEP o sin contraseña.

- **Versión independiente:** [Abrir el generador QR WiFi](./qr-wifi/standalone.html)
- **Versión con archivos separados:** [`index.html`](./qr-wifi/)
- **Widget para insertar:** [`widget-embebible.html`](./qr-wifi/widget-embebible.html)
- **Ejemplos, estilos, lógica y guía:** `qr-wifi/ejemplo-insercion.html`, `qr-wifi/styles.css`, `qr-wifi/script.js` y `qr-wifi/README.md`.

### Validador del algoritmo de Luhn

Recurso interactivo que explica y valida números de ejemplo con el algoritmo de Luhn.

- **Aplicación:** [Abrir el validador](./validador-numero-tarjeta-credito/luhn_interactive_validator.html)
- **Recurso:** `validador-numero-tarjeta-credito/luhn_interactive_validator.html`

## Publicación

GitHub Pages publica este repositorio en `http://cacharreria.enfaseterminal.com/`; la URL anterior de `enfaseterminal.github.io` redirige al subdominio. Arduino Flowchart se publica por separado desde [su propio repositorio](https://github.com/enfaseterminal/arduino-flujo).

Para que GitHub use ese artefacto, la fuente de publicación de Pages debe estar configurada como **GitHub Actions** en **Settings → Pages → Build and deployment → Source**. En la comprobación actual, HTTP funciona, pero HTTPS presenta un error de certificado para el subdominio; activa HTTPS en GitHub Pages una vez que el certificado del dominio esté listo.

## Licencia

Todas las herramientas de este repositorio, incluida QR WiFi, se distribuyen bajo la licencia GNU GPLv3. Consulta [`LICENSE`](./LICENSE); cada herramienta incluye una copia de la licencia en su carpeta.
