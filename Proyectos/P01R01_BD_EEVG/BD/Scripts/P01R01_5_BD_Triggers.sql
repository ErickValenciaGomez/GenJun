USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripción: Triggers de la tabla Productos
-- P01R01_BD_EEVG: 5 Scripts
-- ==============================================

-- AFTER UPDATE
CREATE OR ALTER TRIGGER trg_AfterUpdate_AuditarCambioPrecio
ON Productos
AFTER UPDATE
AS
BEGIN
	IF UPDATE(Precio)
	BEGIN
		INSERT INTO AuditoriaProductos
			(ProductoID, Accion, PrecioAnterior, PrecioNuevo, Usuario)
		SELECT
			d.ProductoID,
			'AFTER UPDATE',
			d.Precio,
			i.Precio,
			SYSTEM_USER
		FROM deleted d
		INNER JOIN inserted i
			ON d.ProductoID = i.ProductoID;
	END
END
GO


-- AFTER INSERT 
CREATE OR ALTER TRIGGER trg_AfterInsert_Producto
ON Productos
AFTER INSERT
AS
BEGIN

		INSERT INTO AuditoriaProductos
			(ProductoID, Accion, PrecioNuevo, Usuario)
		SELECT
			ProductoID,
			'AFTER INSERT',
			Precio,
			SYSTEM_USER
		FROM inserted i 
END
GO

-- AFTER DELETE
CREATE OR ALTER TRIGGER trg_AfterDelete_Producto
ON Productos
AFTER DELETE
AS
BEGIN

		INSERT INTO AuditoriaProductos
			(ProductoID, Accion, PrecioAnterior, Usuario)
		SELECT
			ProductoID,
			'AFTER DELETE',
			Precio,
			SYSTEM_USER
		FROM deleted 
END
GO

-- NO EXISTE BEFORE UPDATE EN SQL, ESO SOLO EXISTE EN MYSQL Y ORACLE

-- INSTEAD OF DELETE
CREATE OR ALTER TRIGGER trg_InsteadOfUpdate_Producto
ON Productos
INSTEAD OF UPDATE -- Esto remplaza al BEFORE UPDATE
AS
BEGIN
	-- Aquí puedes auditar ANTES de que el cambio ocurra
	INSERT INTO AuditoriaProductos
		(ProductoID, Accion, PrecioNuevo, Usuario)
	SELECT 
		ProductoID,
		'INSTEAD OF UPDATE',
		Precio,
		SYSTEM_USER
	FROM inserted;

	UPDATE prod
	SET
		prod.Nombre = i.Nombre,
		prod.Categoria = i.Categoria,
		prod.Precio = i.Precio,
		prod.Stock = i.Stock
	FROM Productos AS prod
	INNER JOIN inserted AS i
		ON prod.ProductoID = i.ProductoID
END
GO


-- INSTEAD OF INSERT
CREATE OR ALTER TRIGGER trg_InsteadOfInsert_Producto
ON Productos
INSTEAD OF INSERT -- Esto remplaza al BEFORE INSERT
AS
BEGIN
	-- Aquí puedes auditar ANTES de que el cambio ocurra
	INSERT INTO AuditoriaProductos
		(ProductoID, Accion, PrecioNuevo, Usuario)
	SELECT 
		ProductoID,
		'INSTEAD OF INSERT',
		Precio,
		SYSTEM_USER
	FROM inserted;

	INSERT INTO Productos 
		(Nombre, Categoria, Precio, Stock)
	SELECT
		Nombre,
		Categoria,
		Precio,
		Stock
	FROM inserted
END
GO


-- INSTEAD OF DELETE
CREATE OR ALTER TRIGGER trg_InsteadOfDelete_Producto
ON Productos
INSTEAD OF DELETE -- Esto remplaza al BEFORE DELETE
AS
BEGIN
	-- Aquí puedes auditar ANTES de que el cambio ocurra
	INSERT INTO AuditoriaProductos
		(ProductoID, Accion, PrecioAnterior, Usuario)
	SELECT 
		ProductoID,
		'INSTEAD OF DELETE',
		Precio,
		SYSTEM_USER
	FROM deleted;

	DELETE prod
	FROM Productos AS prod
	INNER JOIN deleted AS d
		ON prod.ProductoID = d.ProductoID
END
GO

