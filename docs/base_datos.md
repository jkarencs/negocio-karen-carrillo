# Base de datos del negocio

## Descripcion

Se diseño una base de datos para administrar categorias, productos, clientes y pedidos.

## Tablas creadas

### categorias
Almacena las categorias de los productos.

Campos:
- id: clave primaria.
- nombre: nombre de categoria unico.

### productos
Almacena los productos del negocio.

Campos:
- id: clave primaria.
- nombre: nombre del producto.
- categoria_id: clave foranea.
- precio: precio del producto.
- stock: cantidad disponible.

### clientes
Almacena los datos de los clientes.

Campos:
- id: clave primaria.
- nombre.
- telefono.
- email: unico.

### pedidos
Almacena los pedidos realizados por los clientes.

Campos:
- id: clave primaria.
- cliente_id: clave foranea.
- fecha.
- estado.

### detalle_pedido
Relaciona los pedidos con los productos.

Campos:
- id: clave primaria.
- pedido_id: clave foranea.
- producto_id: clave foranea.
- cantidad.
- precio_unitario.

## Relaciones

- Una categoria tiene muchos productos.
- Un producto pertenece a una categoria.
- Un cliente puede tener muchos pedidos.
- Un pedido pertenece a un cliente.
- Detalle_pedido relaciona pedidos y productos.

## Datos iniciales

Se insertaron:
- 3 categorias.
- 12 productos.
- 6 clientes.
- 10 pedidos.
- 25 lineas de detalle.

## Consultas

Se realizaron consultas con JOIN, WHERE, ORDER BY, AVG, GROUP BY, SUM y HAVING.

Tambien se incluyo una consulta DELETE para eliminar un cliente sin pedidos.