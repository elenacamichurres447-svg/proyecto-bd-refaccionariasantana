# Sistema de Gestión para Refaccionaria Santana

## 1. Nombre del proyecto y descripción del caso de negocio
* **Nombre del proyecto:** Base de Datos Relacional para la Refaccionaria Santana.
* **Descripción:** Sistema diseñado para automatizar y administrar el inventario, las marcas, los proveedores, la relación de productos y el registro de ventas de una refaccionaria especializada en motocicletas. Permite llevar un control riguroso de stock crítico, precios de mayoreo y menudeo, y transacciones diarias.

## 2. Objetivos
* **Objetivo General:** Desarrollar e implementar una base de datos relacional robusta que optimice el control de refacciones, compras a proveedores y el flujo de ventas.
* **Objetivos Específicos:**
  * Controlar el inventario de productos por categorías y marcas para evitar desabastecimientos.
  * Mantener una bitácora de ventas y detalles de transacciones para análisis financiero.
  * Facilitar la consulta rápida de datos mediante sentencias SQL estructuradas.

## 3. Análisis de requerimientos
* **Requerimientos Funcionales:**
  * Registrar, actualizar y eliminar productos, marcas, categorías y proveedores.
  * Registrar ventas y desglosar el detalle de los productos vendidos afectando el histórico.
  * Consultar stock crítico, precios y reportes agrupados por categorías o marcas.
* **Requerimientos No Funcionales:**
  * Integridad referencial estricta mediante llaves foráneas (`FOREIGN KEY`) para evitar datos huérfanos.
  * Uso del motor de almacenamiento **InnoDB** en MySQL para soportar transacciones y seguridad de datos.

## 4. Modelo Entidad-Relación (imagen embebida)
![Diagrama Entidad-Relación](docs/modelo_ER.png)

## 5. Modelo Relacional / diccionario de datos
![Modelo Relacional](docs/modelo_relacional.png)

* **Diccionario de datos resumido:**
  * **Categorias:** `id_categoria` (PK), `nombre_categoria`, `descripcion_categoria`.
  * **Marcas:** `id_marca` (PK), `nombre_marca`, `tipo_productos`.
  * **Proveedores:** `id_proveedor` (PK), `nombre_proveedor`, `telefono`, `direccion`.
  * **Productos:** `id_producto` (PK), `nombre_producto`, `codigo_REM` (UQ), `precio_mayoreo`, `precio_menudeo`, `cantidad_disponible`, `descripcion`, `id_categoria` (FK), `id_marca` (FK).
  * **Proveedor_Producto:** `id_proveedor` (PK/FK), `id_producto` (PK/FK) [Tabla intermedia N:M].
  * **Ventas:** `id_venta` (PK), `fecha`, `total`.
  * **Detalle_Venta:** `id_detalle_venta` (PK), `id_venta` (FK), `id_producto` (FK), `cantidad_vendida`, `precio_venta`.

## 6. Justificación de normalización
La base de datos se encuentra normalizada hasta la **Tercera Forma Normal (3FN)**:
* **1FN:** Todos los atributos contienen valores atómicos y se definieron llaves primarias claras sin grupos repetitivos.
* **2FN:** Se eliminaron las dependencias parciales separando las tablas maestras (`Marcas`, `Categorias`, `Proveedores`) de la tabla transaccional (`Productos`).
* **3FN:** Se eliminaron las dependencias transitivas. Los atributos no clave dependen directamente de la llave primaria de su respectiva tabla.

## 7. Instrucciones para ejecutar los scripts (orden: DDL → DML → consultas)
Para desplegar y probar la base de datos de forma correcta en tu gestor SQL, ejecuta los scripts siguiendo estrictamente este orden:

1. **DDL (Estructura):** Ejecuta primero `01_ddl_create_database.sql` para crear la base de datos y sus tablas con restricciones.
2. **DML (Datos):** Ejecuta en segundo lugar `02_dml_insert_data.sql` para poblar el sistema con registros realistas.
3. **Consultas:** Finalmente, ejecuta `03_consultas.sql` para probar las operaciones de selección, uniones, resúmenes y modificaciones.

## 8. Ejemplos de consultas relevantes con su propósito
* **Control de stock crítico:** Permite identificar los productos con menor o igual a 10 unidades disponibles para reabastecimiento urgente (`WHERE cantidad_disponible <= 10`).
* **Catálogo completo cruzado:** Une productos con sus respectivas marcas y categorías mediante `INNER JOIN` para verificar la correcta catalogación del inventario.
* **Métricas financieras:** Calcula el valor total monetario de todo el inventario actual utilizando funciones de resumen (`SUM`, `MAX`, `MIN`).

## 9. Conclusiones / aprendizajes
* El modelado relacional correcto previene la duplicidad de datos y asegura la consistencia operativa del negocio de refacciones.
* El uso de restricciones como llaves foráneas garantiza la integridad referencial al momento de relacionar ventas, inventarios y proveedores.

## 10. Referencias y fuentes
* Documentación oficial de MySQL.
* Guías de diseño de bases de datos relacionales y normalización de la currícula académica.