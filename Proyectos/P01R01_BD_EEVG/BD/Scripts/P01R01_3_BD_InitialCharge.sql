USE [GenJun]
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260602
-- Descripción: Insert Into
-- P01R01_BD_EEVG: 3 Scripts
-- ===============================================

INSERT INTO Productos (Nombre, Categoria, Precio, Stock)
VALUES
	('Café Americano', 'Bebidas', 35.00, 100),
	('Cappucino', 'Bebidas', 45.00, 100),
	('Croissant', 'Bebidas', 25.00, 500)
GO


INSERT INTO Clientes (Nombre, Email, Telefono)
VALUES
	('Juan Pérez', 'juan@email.com', '5551234567')
GO

INSERT INTO Pedidos (ClienteID, Total, Estado)
VALUES
	(1, 125.50, 'Completado')
GO


-- TAREA
INSERT INTO Productos (Nombre, Categoria, Precio, Stock)
VALUES
    ('Café Latte', 'Bebidas', 42.00, 80),
    ('Espresso Doble', 'Bebidas', 30.00, 120),
    ('Té Verde Matcha', 'Bebidas', 50.00, 60),
    ('Muffin de Arándanos', 'Panadería', 28.00, 45),
    ('Rebanada de Pastel de Chocolate', 'Postres', 55.00, 30),
    ('Cheesecake de Fresa', 'Postres', 58.00, 25),
    ('Sandwich Jamón y Queso', 'Snacks', 65.00, 40),
    ('Panini de Pollo', 'Snacks', 75.00, 35),
    ('Galleta de Chispas de Chocolate', 'Panadería', 18.00, 150),
    ('Jugo de Naranja Natural', 'Bebidas', 32.00, 50);
GO

-- TAREA
INSERT INTO Clientes (Nombre, Email, Telefono)
VALUES
    ('María Rodríguez', 'maria.rod@email.com', '5552345678'),
    ('Carlos López', 'carlos.l@email.com', '5553456789'),
    ('Ana Martínez', 'ana.mtz@email.com', '5554567890'),
    ('Luis García', 'luis.g@email.com', '5555678901'),
    ('Sofía Hernández', 'sofia.h@email.com', '5556789012'),
    ('Diego Sánchez', 'diego.s@email.com', '5557890123'),
    ('Laura Gómez', 'laura.g@email.com', '5558901234'),
    ('Pedro Ramírez', 'pedro.r@email.com', '5559012345'),
    ('Lucía Torres', 'lucia.t@email.com', '5550123456'),
    ('Alejandro Flores', 'alejandro.f@email.com', '5551122334');
GO

-- TAREA
INSERT INTO Pedidos (ClienteID, Total, Estado)
VALUES
    (2, 42.00, 'Completado'),
    (3, 113.00, 'Completado'),
    (4, 28.00, 'Pendiente'),
    (5, 178.00, 'Completado'),
    (6, 55.00, 'Cancelado'),
    (7, 97.00, 'Completado'),
    (8, 18.00, 'Pendiente'),
    (9, 140.00, 'Completado'),
    (10, 32.00, 'Completado'),
    (11, 215.00, 'Completado');
GO



/*
INSERT INTO DetallesPedido(PedidoID, ProductoID, Cantidad, PrecioUnitario)
VALUES
   (1, 1, 1, '35.00'),
   (1, 2, 1, '45.00'),
   (1, 3, 2, '25.00')
GO
*/