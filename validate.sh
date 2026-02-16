#!/bin/bash
# ==============================================
# Validacion - Lab: Consultas SELECT
# ==============================================

PASS=0
FAIL=0
TOTAL=5

DB="lab_select"
PSQL="psql -U postgres -h localhost -d $DB -tAc"

print_result() {
  if [ "$1" -eq 0 ]; then
    echo "  PASS: $2"
    PASS=$((PASS + 1))
  else
    echo "  FAIL: $2"
    FAIL=$((FAIL + 1))
  fi
}

echo "=============================================="
echo " Validando: Consultas SELECT"
echo "=============================================="
echo ""

# Verificar que la base de datos existe
DB_EXISTS=$(psql -U postgres -h localhost -tAc "SELECT 1 FROM pg_database WHERE datname = '$DB';" 2>/dev/null)
if [ "$DB_EXISTS" != "1" ]; then
  echo "  ERROR: Base de datos '$DB' no encontrada. Ejecuta init.sql primero."
  exit 1
fi

# Test 1: SELECT all products (should return 20 rows)
echo "--- Ejercicio 1: SELECT todos los productos ---"
QUERY1=$($PSQL "SELECT count(*) FROM productos;" 2>/dev/null)
if [ "$QUERY1" = "20" ]; then
  print_result 0 "La tabla tiene 20 productos disponibles"
else
  print_result 1 "Se esperaban 20 productos, se encontraron: $QUERY1"
fi

# Test 2: SELECT nombre, precio WHERE activo = true (should return 15 rows)
echo ""
echo "--- Ejercicio 2: SELECT nombre, precio de productos activos ---"
QUERY2=$($PSQL "SELECT count(*) FROM productos WHERE activo = true;" 2>/dev/null)
if [ "$QUERY2" = "15" ]; then
  print_result 0 "Hay 15 productos activos"
else
  print_result 1 "Se esperaban 15 productos activos, se encontraron: $QUERY2"
fi

# Test 3: SELECT DISTINCT categorias (should return 4)
echo ""
echo "--- Ejercicio 3: SELECT DISTINCT categorias ---"
QUERY3=$($PSQL "SELECT count(DISTINCT categoria) FROM productos;" 2>/dev/null)
if [ "$QUERY3" = "4" ]; then
  print_result 0 "Hay 4 categorias unicas (Electronica, Ropa, Alimentos, Libros)"
else
  print_result 1 "Se esperaban 4 categorias unicas, se encontraron: $QUERY3"
fi

# Test 4: Verificar que el estudiante puede usar aliases
echo ""
echo "--- Ejercicio 4: Aliases de columnas ---"
QUERY4=$($PSQL "SELECT precio AS precio_unitario FROM productos LIMIT 1;" 2>/dev/null)
if [ -n "$QUERY4" ]; then
  print_result 0 "Aliases de columnas funcionan correctamente"
else
  print_result 1 "Error al usar aliases de columnas"
fi

# Test 5: Expresiones calculadas (precio * stock)
echo ""
echo "--- Ejercicio 5: Expresiones calculadas ---"
QUERY5=$($PSQL "SELECT (precio * stock) AS valor_inventario FROM productos WHERE nombre = 'Laptop HP Pavilion';" 2>/dev/null)
EXPECTED="37499.85"
if [ "$QUERY5" = "$EXPECTED" ]; then
  print_result 0 "Valor inventario de Laptop HP Pavilion = $EXPECTED"
else
  print_result 1 "Valor inventario incorrecto. Esperado: $EXPECTED, Obtenido: $QUERY5"
fi

echo ""
echo "=============================================="
echo " Resultado: $PASS/$TOTAL pruebas pasaron"
if [ "$FAIL" -eq 0 ]; then
  echo " Excelente! Todos los ejercicios completados!"
else
  echo " Revisa los ejercicios marcados como FAIL"
fi
echo "=============================================="
