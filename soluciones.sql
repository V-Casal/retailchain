-- ══════════════════════════════════════════
-- RetailChain — UNION y UNION ALL
-- Autor: Valentín Casal
-- Fecha: 07/08/2026
-- ══════════════════════════════════════════

-- ── CONSULTA 1: UNION ────────────────────
-- Reporte de Catálogo Unificado
-- Pregunta de negocio: ¿Qué productos únicos comercializa
-- la empresa en toda su red de sucursales?
-- Operador: UNION (elimina filas completamente duplicadas)

SELECT id_producto, nombre_producto, categoria FROM inventario_sucursal_norte -- muestro las columnas del ID del producto, el nombre y la categoria, de la tabla de la sucursal norte
UNION -- con el "UNION" NO se van a mostrar los productos que esten duplicados, es decir los que se comercializan en ambas sucursales
SELECT id_producto, nombre_producto, categoria FROM inventario_sucursal_sur -- muestro la misma informacion de la sucursal sur
ORDER BY id_producto; -- ordeno por el ID del producto
-- De esta manera solo me devuelve los productos únicos sin repetir los que estan en ambas sucursales (tenemos 11 filas)

-- ── CONSULTA 2: UNION ALL ────────────────
-- Auditoría de Stock Total
-- Pregunta de negocio: ¿Cuántos registros físicos de stock
-- existen en total entre ambas sucursales?
-- Operador: UNION ALL (mantiene todos los registros incluyendo duplicados)

SELECT id_producto, nombre_producto, categoria, 'Norte' AS sucursal FROM inventario_sucursal_norte -- muestro las columnas del ID del producto, el nombre y la categoria, de la tabla de la sucursal norte
UNION ALL -- con el "UNION ALL" se van a mostrar los productos que esten duplicados, es decir que vamos a tener el stock total que hay de productos sumando entre ambas sucursales
SELECT id_producto, nombre_producto, categoria, 'Sur' AS sucursal FROM inventario_sucursal_sur -- muestro la misma informacion de la sucursal sur
ORDER BY id_producto; -- ordeno por el ID del producto
-- De esta manera se muestran todos los productos, apareciendo repetidos los que se encuentran en los registros de ambas sucursales (tenemos 14 filas)
-- Ademas, en los "SELECT" agregué una columna llamada sucursal, que me indica a cual corresponde cada uno de los productos

-- ── CONSULTA 3: COMPARACIÓN DE RESULTADOS ─
-- Ejecutá estas dos consultas para comparar cuántas filas
-- devuelve cada operador y explicá la diferencia en tu README

SELECT COUNT(*) AS filas_union     FROM (SELECT id_producto, nombre_producto, categoria FROM inventario_sucursal_norte 
UNION 
SELECT id_producto, nombre_producto, categoria FROM inventario_sucursal_sur)     
AS resultado_union;
-- esta consulta devuelve 11 filas

SELECT COUNT(*) AS filas_union_all FROM (SELECT id_producto, nombre_producto, categoria, 'Norte' AS sucursal FROM inventario_sucursal_norte
UNION ALL 
SELECT id_producto, nombre_producto, categoria, 'Sur' AS sucursal FROM inventario_sucursal_sur) 
AS resultado_union_all;
-- esta consulta devuelve 14 filas
