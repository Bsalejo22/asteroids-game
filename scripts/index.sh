#!/usr/bin/env bash
# Despliegue simulado con validaciones reales
set -u

BASE="${1:-Yanez-Mario}"
CARPETAS=(controladores modelos servicios)
ARCHIVOS=(
  controladores/principal.md controladores/secundario.md
  modelos/nave.md modelos/asteroide.md
  servicios/puntuacion.md servicios/sonido.md
)
ERRORES=0

echo "== Comprobación 1: existencia de las 3 carpetas =="
for c in "${CARPETAS[@]}"; do
  if [ -d "$BASE/$c" ]; then echo "  [OK]   $BASE/$c"
  else echo "  [FAIL] $BASE/$c no existe"; ERRORES=$((ERRORES+1)); fi
done

echo "== Comprobación 2: existencia de los 6 archivos .md =="
for a in "${ARCHIVOS[@]}"; do
  if [ -f "$BASE/$a" ]; then echo "  [OK]   $BASE/$a"
  else echo "  [FAIL] $BASE/$a no existe"; ERRORES=$((ERRORES+1)); fi
done

echo "== Comprobación 3: Bash y acceso al directorio =="
if command -v bash >/dev/null 2>&1; then
  echo "  [OK]   Bash disponible: $(bash --version | head -n1)"
else
  echo "  [FAIL] Bash no disponible"; ERRORES=$((ERRORES+1))
fi
if [ -r "$BASE" ] && [ -x "$BASE" ] && cd "$BASE"; then
  echo "  [OK]   Acceso al directorio: $(pwd)"
else
  echo "  [FAIL] Sin acceso a $BASE"; ERRORES=$((ERRORES+1))
fi

echo "== Resultado final =="
if [ "$ERRORES" -eq 0 ]; then
  echo "DESPLIEGUE SIMULADO EXITOSO (0 errores)"; exit 0
else
  echo "DESPLIEGUE FALLIDO ($ERRORES errores)"; exit 1
fi
