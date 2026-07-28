-- Consultar productos con stock crítico (menor o igual a 10) para reabastecimiento urgente
SELECT nombre_producto, codigo_REM, cantidad_disponible 
FROM Productos 
WHERE cantidad_disponible <= 10;

-- Listar productos ordenados del precio de menudeo más alto al más bajo para identificar artículos de mayor valor
SELECT nombre_producto, precio_menudeo 
FROM Productos 
ORDER BY precio_menudeo DESC;

-- Buscar proveedores cuyo nombre incluya la palabra "Motos" para filtrar aliados comerciales especializados
SELECT nombre_proveedor, telefono, direccion 
FROM Proveedores 
WHERE nombre_proveedor LIKE '%Motos%';

-- Consultar productos con precio de menudeo accesible entre $100.00 y $500.00 para campañas económicas
SELECT nombre_producto, precio_menudeo 
FROM Productos 
WHERE precio_menudeo BETWEEN 100.00 AND 500.00;

-- Obtener productos exclusivos de las categorías Frenos (2), Suspensión (4) o Llantas (6) por seguridad vial
SELECT nombre_producto, id_categoria, precio_menudeo 
FROM Productos 
WHERE id_categoria IN (2, 4, 6);

-- Mostrar cada producto con su categoría y marca para verificar la correcta catalogación del inventario
SELECT p.nombre_producto, c.nombre_categoria, m.nombre_marca 
FROM Productos p
INNER JOIN Categorias c ON p.id_categoria = c.id_categoria
INNER JOIN Marcas m ON p.id_marca = m.id_marca;

-- Listar categorías y sus productos asociados mediante LEFT JOIN para detectar categorías vacías
SELECT c.nombre_categoria, p.nombre_producto 
FROM Categorias c
LEFT JOIN Productos p ON c.id_categoria = p.id_categoria;

-- Subconsulta: Obtener la información de los productos que han sido vendidos al menos una vez
SELECT nombre_producto, codigo_REM, precio_menudeo 
FROM Productos 
WHERE id_producto IN (
    SELECT DISTINCT id_producto 
    FROM Detalle_Venta
);

-- Contar cuántos productos diferentes existen por categoría para analizar la diversidad del catálogo
SELECT c.nombre_categoria, COUNT(p.id_producto) AS total_productos
FROM Categorias c
LEFT JOIN Productos p ON c.id_categoria = p.id_categoria
GROUP BY c.nombre_categoria;

-- Calcular el precio promedio de menudeo agrupado por marca para evaluar costos de proveedores
SELECT m.nombre_marca, AVG(p.precio_menudeo) AS promedio_precio_menudeo
FROM Marcas m
JOIN Productos p ON m.id_marca = p.id_marca
GROUP BY m.nombre_marca;

-- Obtener métricas financieras globales: valor total del inventario, precio máximo y precio mínimo
SELECT 
    SUM(precio_menudeo * cantidad_disponible) AS valor_total_inventario,
    MAX(precio_menudeo) AS precio_maximo,
    MIN(precio_menudeo) AS precio_minimo
FROM Productos;

-- Mostrar categorías que tienen un promedio de stock disponible superior a 20 unidades
SELECT c.nombre_categoria, AVG(p.cantidad_disponible) AS stock_promedio
FROM Categorias c
JOIN Productos p ON c.id_categoria = p.id_categoria
GROUP BY c.nombre_categoria
HAVING AVG(p.cantidad_disponible) > 20;

-- [UPDATE ANTES]: Consultar precios de la marca Italika (id_marca = 10) antes del incremento del 10%
SELECT id_producto, nombre_producto, id_marca, precio_menudeo 
FROM Productos 
WHERE id_marca = 10;

-- Aplicar incremento de precio del 10% a productos de la marca Italika por ajuste inflacionario
UPDATE Productos 
SET precio_menudeo = precio_menudeo * 1.10,
    precio_mayoreo = precio_mayoreo * 1.10
WHERE id_marca = 10;

-- [UPDATE DESPUÉS]: Verificar la actualización de precios en los productos de Italika
SELECT id_producto, nombre_producto, id_marca, precio_menudeo 
FROM Productos 
WHERE id_marca = 10;

-- [DELETE ANTES]: Consultar la venta y su detalle antes de eliminar el registro ID 3 por cancelación
SELECT * FROM Ventas WHERE id_venta = 3;
SELECT * FROM Detalle_Venta WHERE id_venta = 3;

-- Eliminar la venta ID 3 (el detalle se borra automáticamente por cascada o restricción)
DELETE FROM Ventas 
WHERE id_venta = 3;

-- [DELETE DESPUÉS]: Verificar que la venta y su detalle ya no existan en el sistema
SELECT * FROM Ventas WHERE id_venta = 3;
SELECT * FROM Detalle_Venta WHERE id_venta = 3;