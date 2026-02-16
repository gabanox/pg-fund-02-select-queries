# Consultas SELECT

## Descripcion
Aprende a consultar datos con SELECT, seleccionar columnas especificas, usar aliases y eliminar duplicados con DISTINCT.

## Instrucciones

### Conexion a PostgreSQL
```bash
psql -U postgres -h localhost -d lab_select
# Password: postgres
```

### Ejercicios

1. **Seleccionar todos los productos**: Escribe una consulta que muestre todas las columnas de todos los productos de la tabla `productos`.

2. **Seleccionar columnas especificas**: Muestra solo el `nombre` y `precio` de los productos que estan activos (`activo = true`).

3. **Categorias unicas**: Usa `DISTINCT` para mostrar las categorias sin repetir.

4. **Aliases de columnas**: Muestra `nombre`, `precio` como `precio_unitario` y `stock` como `unidades_disponibles`.

5. **Expresiones calculadas**: Muestra `nombre`, `precio`, `stock` y una columna calculada llamada `valor_inventario` que sea el resultado de `precio * stock`.

### Conceptos clave
- `SELECT *` selecciona todas las columnas
- `SELECT col1, col2` selecciona columnas especificas
- `DISTINCT` elimina filas duplicadas
- `AS` define un alias (nombre alternativo) para una columna
- Las expresiones aritmeticas se pueden usar directamente en SELECT

## Validacion
```bash
./validate.sh
```

## Estructura
```
├── init.sql          # Setup inicial de la base de datos
├── src/
│   └── queries.sql   # Escribe tus queries aqui
├── validate.sh       # Validacion automatica
└── README.md
```
