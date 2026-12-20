# buscar-aplicacion.sh

Script Bash de diagnóstico para averiguar **dónde está instalada una aplicación en Linux y con qué sistema se instaló**. Busca coincidencias en el `PATH`, en los gestores de paquetes más habituales y en algunas carpetas comunes.

**Solo consulta información: no instala, no desinstala y no modifica ningún archivo.**

Forma parte del artículo [Cómo encontrar y desinstalar cualquier aplicación en Linux (Guía definitiva)](https://www.enfaseterminal.com/2026/12/localizar-desinstalar-aplicaciones-linux.html) del blog [EnFaseTerminal](https://www.enfaseterminal.com/).

## Qué comprueba

| Nº | Origen | Herramienta consultada |
|----|--------|------------------------|
| 1 | Ejecutables en el `PATH` | `type -P -a` |
| 2 | Paquetes DEB (Debian, Ubuntu, Linux Mint) | `dpkg-query` |
| 3 | Paquetes RPM (Fedora, RHEL, openSUSE) | `rpm` |
| 4 | Paquetes de Arch Linux y Manjaro | `pacman` |
| 5 | Paquetes de Alpine Linux | `apk` |
| 6 | Aplicaciones Snap | `snap list` |
| 7 | Aplicaciones Flatpak (usuario y sistema) | `flatpak list` |
| 8 | Archivos AppImage | `find` en carpetas habituales del usuario |

Si una herramienta no está instalada en tu equipo, el script lo indica y sigue con la siguiente.

## Requisitos

- Bash (el script usa `#!/usr/bin/env bash`).
- No necesita permisos de administrador para las consultas habituales.
- En **Alpine Linux** Bash no viene instalado de serie: `apk add bash`.

## Uso

1. Descarga [`buscar-aplicacion.sh`](./buscar-aplicacion.sh).
2. Dale permisos de ejecución:

   ```bash
   chmod +x buscar-aplicacion.sh
   ```

3. Ejecútalo con el nombre de la aplicación:

   ```bash
   ./buscar-aplicacion.sh firefox
   ```

   O sin argumentos, y el script te preguntará el nombre:

   ```bash
   ./buscar-aplicacion.sh
   ```

La búsqueda no distingue mayúsculas de minúsculas y detecta coincidencias parciales: buscar `fire` puede mostrar paquetes que no sean Firefox. Comprueba siempre el nombre exacto.

## Carpetas revisadas para AppImage

- `~/Aplicaciones`
- `~/Applications`
- `~/Descargas`
- `~/.local/bin`

## Limitaciones

- Es un punto de partida, **no un inventario completo del sistema**.
- Las instalaciones manuales (scripts del fabricante, archivos comprimidos copiados a `/opt`, etc.) solo se detectan si el ejecutable está en el `PATH` o si es un AppImage en las carpetas anteriores.
- El script detecta paquetes RPM, pero no decide si se desinstalan con `dnf`, `yum` o `zypper`: depende de tu distribución.
- Una aplicación puede ejecutarse con un nombre distinto al de su paquete.
- Una ruta en el `PATH` no demuestra cómo se instaló la aplicación (por ejemplo, un paquete DEB puede instalar un lanzador que conduce a un Snap).

## Antes de desinstalar

Confirma el origen con el gestor correspondiente, revisa el nombre exacto del paquete o identificador y lee la lista de operaciones que propone el gestor antes de aceptar. No borres manualmente archivos de `/usr`, `/opt` o de directorios del sistema si no sabes qué función cumplen.

## Licencia

Este script se distribuye bajo la licencia GNU GPLv3, como el resto de herramientas del repositorio. Consulta el archivo [`LICENSE`](./LICENSE) de esta carpeta.
