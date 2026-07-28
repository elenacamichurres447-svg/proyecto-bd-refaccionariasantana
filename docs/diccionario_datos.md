# Diccionario de Datos - Refaccionaria Santana

Este documento detalla la estructura lógica de las tablas, sus campos, tipos de datos y restricciones implementadas en la base de datos relacional de la refaccionaria.

---

## 1. Tabla: Categorias
Almacena las clasificaciones principales para agrupar las refacciones y autopartes.
* **`id_categoria`** (INT, PK): Identificador único de la categoría.
* **`nombre_categoria`** (VARCHAR): Nombre descriptivo de la categoría (ej. Frenos, Suspensión).
* **`descripcion_categoria`** (TEXT): Detalle o alcance de los productos que abarca la categoría.

## 2. Tabla: Marcas
Registra los fabricantes o marcas comerciales de las refacciones disponibles.
* **`id_marca`** (INT, PK): Identificador único de la marca.
* **`nombre_marca`** (VARCHAR): Nombre comercial del fabricante (ej. Italika, Bajaj).
* **`tipo_productos`** (VARCHAR): Sector o tipo de refacciones asociadas a la marca.

## 3. Tabla: Proveedores
Contiene la información de contacto y localización de los proveedores o aliados comerciales.
* **`id_proveedor`** (INT, PK): Identificador único del proveedor.
* **`nombre_proveedor`** (VARCHAR): Razón social o nombre del proveedor.
* **`telefono`** (VARCHAR): Número telefónico de contacto comercial.
* **`direccion`** (VARCHAR): Ubicación fiscal o sucursal del proveedor.

## 4. Tabla: Productos
Es la entidad central del inventario que almacena las refacciones físicas en existencia.
* **`id_producto`** (INT, PK): Identificador único del producto.
* **`nombre_producto`** (VARCHAR): Nombre comercial de la refacción.
* **`codigo_REM`** (VARCHAR, UNIQUE): Código de referencia o inventario interno único.
* **`precio_mayoreo`** (DECIMAL): Costo unitario del producto en compras por volumen.
* **`precio_menudeo`** (DECIMAL): Costo unitario del producto al público general.
* **`cantidad_disponible`** (INT): Stock actual o unidades físicas disponibles en tienda.
* **`descripcion`** (TEXT): Especificaciones técnicas o compatibilidad de la refacción.
* **`id_categoria`** (INT, FK): Llave foránea vinculada a la tabla `Categorias`.
* **`id_marca`** (INT, FK): Llave foránea vinculada a la tabla `Marcas`.

## 5. Tabla: Proveedor_Producto
Tabla intermedia para gestionar la relación de muchos a many (N:M) entre proveedores y los productos que suministran.
* **`id_proveedor`** (INT, PK/FK): Referencia al proveedor.
* **`id_producto`** (INT, PK/FK): Referencia al producto suministrado.

## 6. Tabla: Ventas
Registra las transacciones globales de venta realizadas en el establecimiento.
* **`id_venta`** (INT, PK): Identificador único de la venta.
* **`fecha`** (DATETIME): Fecha y hora exacta en que se ejecutó la transacción.
* **`total`** (DECIMAL): Monto monetario acumulado total de la venta.

## 7. Tabla: Detalle_Venta
Desglosa los productos específicos y cantidades involucradas en cada transacción de venta registrada.
* **`id_detalle_venta`** (INT, PK): Identificador único del renglón de detalle.
* **`id_venta`** (INT, FK): Llave foránea vinculada a la venta principal.
* **`id_producto`** (INT, FK): Llave foránea del producto vendido.
* **`cantidad_vendida`** (INT): Unidades despachadas del producto en esa venta.
* **`precio_venta`** (DECIMAL): Precio unitario fijado al momento de la transacción.