USE negocio;

-- 3 categorias
INSERT INTO categorias (nombre) VALUES
('Electronica'),
('Ropa'),
('Hogar');

-- 12 productos
INSERT INTO productos (nombre, categoria_id, precio, stock) VALUES
('Mouse', 1, 80.00, 10),
('Teclado', 1, 120.00, 4),
('Monitor', 1, 950.00, 3),
('Audifonos', 1, 150.00, 8),
('USB', 1, 45.00, 20),
('Webcam', 1, 220.00, 6),
('Polera', 2, 70.00, 15),
('Pantalon', 2, 160.00, 3),
('Chaqueta', 2, 280.00, 7),
('Gorra', 2, 50.00, 12),
('Taza', 3, 35.00, 18),
('Lampara', 3, 110.00, 4);

-- 6 clientes
INSERT INTO clientes (nombre, telefono, email) VALUES
('Ana Perez', '70000001', 'ana@gmail.com'),
('Luis Flores', '70000002', 'luis@gmail.com'),
('Maria Lopez', '70000003', 'maria@gmail.com'),
('Carlos Rojas', '70000004', 'carlos@gmail.com'),
('Sofia Vargas', '70000005', 'sofia@gmail.com'),
('Pedro Quispe', '70000006', 'pedro@gmail.com');

-- 10 pedidos
-- El cliente 6 no tiene pedidos
INSERT INTO pedidos (cliente_id, fecha, estado) VALUES
(1, '2026-10-01', 'Entregado'),
(1, '2026-10-03', 'Entregado'),
(1, '2026-10-05', 'Pendiente'),
(2, '2026-10-02', 'Entregado'),
(2, '2026-10-06', 'Pendiente'),
(3, '2026-10-04', 'Entregado'),
(3, '2026-10-07', 'Pendiente'),
(4, '2026-10-08', 'Entregado'),
(5, '2026-10-09', 'Pendiente'),
(5, '2026-10-10', 'Entregado');

-- 25 lineas de detalle
INSERT INTO detalle_pedido
(pedido_id, producto_id, cantidad, precio_unitario) VALUES
(1, 1, 2, 80.00),
(1, 5, 1, 45.00),
(1, 11, 2, 35.00),

(2, 2, 1, 120.00),
(2, 4, 2, 150.00),

(3, 3, 1, 950.00),
(3, 6, 1, 220.00),

(4, 7, 2, 70.00),
(4, 10, 1, 50.00),

(5, 8, 1, 160.00),
(5, 9, 1, 280.00),

(6, 1, 1, 80.00),
(6, 2, 1, 120.00),
(6, 5, 3, 45.00),

(7, 12, 2, 110.00),
(7, 11, 1, 35.00),

(8, 3, 1, 950.00),
(8, 4, 1, 150.00),
(8, 6, 2, 220.00),

(9, 7, 1, 70.00),
(9, 8, 2, 160.00),
(9, 10, 2, 50.00),

(10, 9, 1, 280.00),
(10, 12, 1, 110.00),
(10, 5, 2, 45.00);