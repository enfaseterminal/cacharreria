#!/usr/bin/env bash

# Busca posibles instalaciones de una aplicación en Linux.
# Solo consulta información: no instala ni desinstala nada.

set -u

termino="${1:-}"

if [[ -z "$termino" ]]; then
    read -r -p "Nombre de la aplicación que quieres buscar: " termino
fi

if [[ -z "$termino" ]]; then
    echo "No has indicado ningún nombre."
    exit 1
fi

echo
echo "=========================================="
echo " Búsqueda de: $termino"
echo "=========================================="

# 1. Ejecutables disponibles en el PATH (Bash).
echo
echo "[1] Ejecutables en el PATH"
if ! type -P -a -- "$termino" 2>/dev/null; then
    echo "No se ha encontrado un ejecutable con ese nombre en el PATH."
fi

# 2. Paquetes DEB (Debian, Ubuntu y derivados).
echo
echo "[2] Paquetes DEB (DPKG)"
if command -v dpkg-query >/dev/null 2>&1; then
    dpkg-query -W -f='${db:Status-Abbrev}\t${binary:Package}\n' 2>/dev/null |
        awk -F'\t' -v q="$termino" '
            $1 ~ /^ii/ && index(tolower($2), tolower(q)) { print $2; n++ }
            END { exit !n }
        ' || echo "No se encontraron coincidencias."
else
    echo "DPKG no está disponible."
fi

# 3. Paquetes RPM (Fedora, RHEL, openSUSE y derivados).
echo
echo "[3] Paquetes RPM"
if command -v rpm >/dev/null 2>&1; then
    rpm -qa --qf '%{NAME}\n' 2>/dev/null |
        grep -iF -- "$termino" || echo "No se encontraron coincidencias."
else
    echo "RPM no está disponible."
fi

# 4. Paquetes Pacman (Arch y derivados).
echo
echo "[4] Paquetes Pacman"
if command -v pacman >/dev/null 2>&1; then
    pacman -Q 2>/dev/null |
        grep -iF -- "$termino" || echo "No se encontraron coincidencias."
else
    echo "Pacman no está disponible."
fi

# 5. Paquetes APK (Alpine).
echo
echo "[5] Paquetes APK"
if command -v apk >/dev/null 2>&1; then
    apk info 2>/dev/null |
        grep -iF -- "$termino" || echo "No se encontraron coincidencias."
else
    echo "APK no está disponible."
fi

# 6. Paquetes Snap.
echo
echo "[6] Aplicaciones Snap"
if command -v snap >/dev/null 2>&1; then
    snap list 2>/dev/null |
        awk -v q="$termino" '
            NR == 1 { cab = $0; next }
            index(tolower($1), tolower(q)) {
                if (cab != "") { print cab; cab = "" }
                print; n++
            }
            END { exit !n }
        ' || echo "No se encontraron coincidencias."
else
    echo "Snap no está disponible."
fi

# 7. Aplicaciones Flatpak: usuario y sistema.
echo
echo "[7] Aplicaciones Flatpak"
if command -v flatpak >/dev/null 2>&1; then
    for ambito in --user --system; do
        echo "  Instalación $ambito:"
        flatpak list "$ambito" --app \
            --columns=application,name 2>/dev/null |
            grep -iF -- "$termino" || echo "  Sin coincidencias."
    done
else
    echo "Flatpak no está disponible."
fi

# 8. Archivos AppImage en ubicaciones habituales del usuario.
echo
echo "[8] Archivos AppImage"
directorios=(
    "$HOME/Aplicaciones"
    "$HOME/Applications"
    "$HOME/Descargas"
    "$HOME/.local/bin"
)

encontrado=0
for directorio in "${directorios[@]}"; do
    if [[ -d "$directorio" ]]; then
        while IFS= read -r -d '' archivo; do
            encontrado=1
            printf '%s\n' "$archivo"
        done < <(
            find "$directorio" -type f -iname "*${termino}*.AppImage" -print0 2>/dev/null
        )
    fi
done

if [[ "$encontrado" -eq 0 ]]; then
    echo "No se encontraron AppImage con ese nombre en las carpetas revisadas."
fi

echo
echo "=========================================="
echo " Búsqueda finalizada"
echo "=========================================="
echo "Revisa las coincidencias y confirma el origen"
echo "antes de utilizar cualquier comando de eliminación."
