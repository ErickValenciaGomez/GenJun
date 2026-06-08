USE GenJun
GO

-- ===============================================
-- Autor: Erick Eduardo Valencia Gómez
-- Creación: 20260603
-- Descripción: Este SP obtiene clientes por ID
-- P01R01_BD_EEVG: 4 Scripts
-- ==============================================

CREATE OR ALTER PROCEDURE spObtenerClientePorID
	@ClienteID INT
AS
BEGIN
	SELECT
	  ClienteID,
	  Nombre,
	  Email,
	  Telefono
	FROM Clientes
	WHERE ClienteID = @ClienteID
END
GO

-- ==============================================
-- Descripción: Este SP registra un nuevo pedido
-- ==============================================

CREATE OR ALTER PROCEDURE spInsertPedido
	@ClienteID INT,
	@Total DECIMAL (10,2),
	@Estado NVARCHAR (20) = 'Pendiente',
	@NuevoPedidoID INT OUTPUT
AS
BEGIN
	INSERT INTO Pedidos (ClienteID, Total, Estado, Fecha)
	VALUES (@ClienteID, @Total, @Estado, GETDATE());

	-- Obtener el ID del pedido recién creado
	SET @NuevoPedidoID = SCOPE_IDENTITY();

	SELECT @NuevoPedidoID AS PedidoCreado;
END
GO