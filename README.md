RetailChain — Ejercicio de UNION y UNION ALL

Este ejercicio practica los operadores UNION y UNION ALL sobre el inventario de dos sucursales de una cadena de tiendas de tecnología ficticia llamada RetailChain.

PREGUNTA 1: ¿Cuántas filas devuelve cada consulta y por qué son distintas? Explicá con ejemplos concretos de los datos qué filas se eliminaron con UNION.
RESPUESTA 1: 
UNION ALL devuelve 14 filas: 7 de la sucursal Norte + 7 de la sucursal Sur.
UNION devuelve 11 filas: elimina solo las 3 filas completamente idénticas en todas sus columnas:
Producto 103 (Monitor 4K 27")
Producto 104 (Teclado Mecánico)
Producto 106 (SSD Externo 1TB)
La Webcam HD 1080p no se elimina aunque el nombre sea igual, porque tiene id_producto distinto (107 en Norte vs 111 en Sur) — para UNION son filas diferentes porque no coinciden en todas sus columnas.

PREGUNTA 2: ¿Por qué UNION ALL es más eficiente que UNION? ¿Qué operación adicional realiza UNION internamente que consume más recursos?
RESPUESTA 2: UNION ALL es más eficiente porque simplemente concatena los resultados de ambas consultas sin ningún procesamiento adicional. UNION en cambio realiza una operación adicional internamente: después de combinar los resultados, ordena todas las filas para poder compararlas y detectar duplicados, y luego elimina las repetidas. Esta operación de ordenamiento y comparación consume más memoria y tiempo de procesamiento, especialmente cuando las tablas tienen muchos registros.
En tablas con millones de filas, la diferencia de rendimiento entre UNION y UNION ALL puede ser significativa. Por eso la regla general es: si sabés que no va a haber duplicados o no te importa que aparezcan, siempre usá UNION ALL.

PREGUNTA 3: ¿En qué casos de negocio usarías cada uno? Dá al menos dos ejemplos reales distintos a los del ejercicio.
RESPUESTA 3: 
UNION — cuando necesito eliminar duplicados:

->Listado de clientes únicos: si tengo una tabla de clientes que compraron en tienda física y otra de clientes que compraron online, y quiero obtener un listado único de todos los clientes sin repetir los que compraron por ambos canales.
->Catálogo consolidado de productos: si tengo el catálogo de dos proveedores distintos y quiero ver qué productos únicos puedo ofrecer, sin repetir los que ambos proveedores tienen en común.

UNION ALL — cuando necesito todos los registros sin excepción:

->Registro histórico de transacciones: si quiero combinar las ventas de dos períodos distintos (enero y febrero) en un solo reporte, necesito todas las transacciones incluyendo las del mismo producto vendido en ambos meses.
->Consolidación de logs: si tengo logs de errores de dos servidores distintos y quiero analizarlos todos juntos, no tiene sentido eliminar errores duplicados — cada ocurrencia es un evento distinto que debe registrarse.

PREGUNTA 4: ¿Qué pasa si las columnas de ambas consultas no coinciden en número o tipo? ¿Qué error genera SQL?
RESPUESTA 4: SQL Server genera un error y no ejecuta la consulta. Hay dos casos: Si las columnas no coinciden en numero tenemos un error, y si las columnas no coinciden en tipo de dato SQL Server intenta convertir los tipos automáticamente.