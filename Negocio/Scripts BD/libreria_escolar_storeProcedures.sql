create procedure SP_AltaCliente
(
  @nombre varchar (100),
  @cuit varchar (20),
  @telefono varchar (20),
  @email varchar (100),
  @direccion varchar (200)
)
as
begin 
  insert into clientes (nombre, cuit, telefono, email, direccion, activo)
  values (@nombre, @cuit, @telefono, @email, @direccion, 1)
end

GO

create procedure SP_ModificarCliente
(
  @id_cliente int,
  @nombre varchar (100),
  @cuit varchar (20),
  @telefono varchar (20),
  @email varchar (100),
  @direccion varchar (200),
  @activo bit
)
as begin
update clientes
set nombre = @nombre,
    cuit = @cuit,
    telefono = @telefono,
    email = @email,
    direccion = @direccion,
    activo = @activo
    where id_cliente = @id_cliente
end

GO 

CREATE PROCEDURE SP_EliminarCliente
(
    @id_cliente INT
)
AS
BEGIN
    UPDATE clientes SET activo = 0 WHERE id_cliente = @id_cliente
END
GO

  create procedure SP_AltaProveedor
  (
    @nombre VARCHAR(150),
    @descripcion VARCHAR(300),
    @cuit VARCHAR(20),
    @telefono VARCHAR(50),
    @email VARCHAR(150),
    @activo bit
  )
  as BEGIN
  insert into proveedores (nombre,descripcion,cuit,telefono,email,activo)
  values (@nombre,@descripcion,@cuit,@telefono,@email,1)
END
GO

create procedure SP_ModificarProveedor
(
  @id_proveedor int,
  @nombre varchar (150),
  @descripcion varchar (300),
  @cuit varchar (20),
  @telefono varchar (50),
  @email varchar (150),
  @activo bit
)
as begin
update proveedores
  
set nombre = @nombre,
    descripcion = @descripcion,
    cuit = @cuit,
    telefono = @telefono,
    email = @email,
    activo = @activo
    where id_proveedor = @id_proveedor
  end

GO

CREATE PROCEDURE SP_EliminarProveedor
(
    @id_proveedor INT
)
AS
BEGIN
    UPDATE proveedores SET activo = 0 WHERE id_proveedor = @id_proveedor
END

GO

create procedure SP_AltaProducto 
  (
    @codigo VARCHAR(20),
    @nombre VARCHAR(150),
    @id_marca INT,
    @id_categoria INT,
    @id_tipo INT,
    @porcentaje_ganancia DECIMAL(5,2),
    @precio_compra_ultimo DECIMAL(10,2),
    @stock_actual INT,
    @stock_minimo INT,
    @activo BIT
  )
  as Begin
  insert into productos (codigo,nombre,id_marca,id_categoria,id_tipo,porcentaje_ganancia,precio_compra_ultimo,stock_actual,stock_minimo,activo)
  values(@codigo,@nombre,@id_marca,@id_categoria,@id_tipo,@porcentaje_ganancia,@precio_compra_ultimo,@stock_actual,@stock_minimo,1)
  End

GO

create procedure SP_ModificarProducto(
  @id_producto int,
  @codigo varchar (20),
  @nombre varchar (150),
  @id_marca int,
  @id_categoria int,
  @id_tipo int,
  @porcentaje_ganancia decimal(5,2),
  @precio_compra_ultimo decimal(10,2),
  @stock_actual int,
  @stock_minimo int,
  @activo bit
)
as begin
 update productos
 set codigo = @codigo,
     nombre = @nombre,
     id_marca = @id_marca,
     id_categoria = @id_categoria,
     id_tipo = @id_tipo,
     porcentaje_ganancia = @porcentaje_ganancia,
     precio_compra_ultimo = @precio_compra_ultimo,
     stock_actual = @stock_actual,
     stock_minimo = @stock_minimo,
     activo = @activo
     where id_producto = @id_producto
   end
GO



create procedure SP_EliminarProducto
(
    @id_producto INT
)
as begin

    update productos set activo = 0 where id_producto = @id_producto
end
Go

Create procedure SP_AltaImagen
(
    @id_producto int,
    @url varchar(500)
)
as begin

    insert into imagenes (id_producto, url)
    values (@id_producto, @url)
end
go

create procedure SP_EliminarImagen
(
    @id_imagen int
)
as begin

    delete from imagenes where id_imagen = @id_imagen
end
go

CREATE PROCEDURE SP_ListarClientes
AS
BEGIN
    SELECT id_cliente, nombre, cuit, telefono, email, direccion, activo
    FROM clientes
    ORDER BY nombre
END
GO

CREATE PROCEDURE SP_ListarProveedores
AS
BEGIN
    SELECT id_proveedor, nombre, descripcion, cuit, telefono, email, activo
    FROM proveedores
    ORDER BY nombre
END
GO

CREATE PROCEDURE SP_ListarMarcas
AS
BEGIN
    SELECT id_marca, descripcion, activo
    FROM marcas
    ORDER BY descripcion
END
GO

CREATE PROCEDURE SP_ListarCategorias
AS
BEGIN
    SELECT id_categoria, descripcion, activo
    FROM categorias
    ORDER BY descripcion
END
GO

CREATE PROCEDURE SP_ListarTipos
AS
BEGIN
    SELECT id_tipo, descripcion, activo
    FROM tipos
    ORDER BY descripcion
END
GO

CREATE PROCEDURE SP_ListarUsuarios
AS
BEGIN
    SELECT id_usuario, usuario, rol, activo
    FROM usuarios
    ORDER BY usuario
END
GO

CREATE PROCEDURE SP_ListarProductos
AS
BEGIN
    SELECT
        p.id_producto,
        p.codigo,
        p.nombre,
        p.id_marca,
        m.descripcion  AS marca,
        p.id_categoria,
        c.descripcion  AS categoria,
        p.id_tipo,
        t.descripcion  AS tipo,
        p.porcentaje_ganancia,
        p.precio_compra_ultimo,
        p.stock_actual,
        p.stock_minimo,
        p.activo
    FROM productos p
    INNER JOIN marcas     m ON m.id_marca     = p.id_marca
    INNER JOIN categorias c ON c.id_categoria = p.id_categoria
    INNER JOIN tipos      t ON t.id_tipo      = p.id_tipo
    ORDER BY p.nombre
END
GO

CREATE PROCEDURE SP_ListarVentas
AS
BEGIN
    SELECT
        v.id_venta,
        v.fecha,
        v.id_cliente,
        cl.nombre       AS cliente,
        v.id_usuario,
        u.usuario       AS vendedor,
        v.estado,
        v.total,
        v.metodo_pago
    FROM ventas v
    INNER JOIN clientes cl ON cl.id_cliente = v.id_cliente
    INNER JOIN usuarios u  ON u.id_usuario  = v.id_usuario
    ORDER BY v.fecha DESC
END
GO

CREATE PROCEDURE SP_ListarCompras
AS
BEGIN
    SELECT
        c.id_compra,
        c.fecha,
        c.id_proveedor,
        p.nombre        AS proveedor,
        c.id_usuario,
        u.usuario       AS usuario,
        c.numero_factura,
        c.total,
        c.estado
    FROM compras c
    INNER JOIN proveedores p ON p.id_proveedor = c.id_proveedor
    INNER JOIN usuarios u    ON u.id_usuario   = c.id_usuario
    ORDER BY c.fecha DESC
END
GO

--Se agrega el campo estado a la lista de compras

ALTER PROCEDURE SP_ListarCompras
AS
BEGIN
    SELECT
        c.id_compra,
        c.fecha,
        c.fecha_remito,
        c.id_proveedor,
        p.nombre        AS proveedor,
        c.id_usuario,
        u.usuario       AS usuario,
        c.tipo_factura,
        c.numero_factura,
        c.total,
        c.estado
    FROM compras c
    INNER JOIN proveedores p ON p.id_proveedor = c.id_proveedor
    INNER JOIN usuarios u    ON u.id_usuario   = c.id_usuario
    ORDER BY c.id_compra DESC;
END
GO
--------------------------------------------------------------------------------------------------
CREATE PROCEDURE SP_ObtenerCliente
(
    @id_cliente INT
)
AS
BEGIN
    SELECT id_cliente, nombre, cuit, telefono, email, direccion, activo
    FROM clientes
    WHERE id_cliente = @id_cliente
END
GO

CREATE PROCEDURE SP_AltaMarca
(
    @descripcion VARCHAR(100)
)
AS
BEGIN
    INSERT INTO marcas (descripcion, activo)
    VALUES (@descripcion, 1)
END
GO

CREATE PROCEDURE SP_ModificarMarca
(
    @id_marca    INT,
    @descripcion VARCHAR(100),
    @activo      BIT
)
AS
BEGIN
    UPDATE marcas
    SET descripcion = @descripcion,
        activo = @activo
    WHERE id_marca = @id_marca
END
GO

CREATE PROCEDURE SP_EliminarMarca
(
    @id_marca INT
)
AS
BEGIN
    UPDATE marcas SET activo = 0 WHERE id_marca = @id_marca
END
GO

CREATE PROCEDURE SP_ObtenerMarca
(
    @id_marca INT
)
AS
BEGIN
    SELECT id_marca, descripcion, activo
    FROM marcas
    WHERE id_marca = @id_marca
END
GO


CREATE PROCEDURE SP_AltaCategoria
(
    @descripcion VARCHAR(100)
)
AS
BEGIN
    INSERT INTO categorias (descripcion, activo)
    VALUES (@descripcion, 1)
END
GO

CREATE PROCEDURE SP_ModificarCategoria
(
    @id_categoria INT,
    @descripcion  VARCHAR(100),
    @activo       BIT
)
AS
BEGIN
    UPDATE categorias
    SET descripcion = @descripcion,
        activo = @activo
    WHERE id_categoria = @id_categoria
END
GO

CREATE PROCEDURE SP_EliminarCategoria
(
    @id_categoria INT
)
AS
BEGIN
    UPDATE categorias SET activo = 0 WHERE id_categoria = @id_categoria
END
GO

CREATE PROCEDURE SP_ObtenerCategoria
(
    @id_categoria INT
)
AS
BEGIN
    SELECT id_categoria, descripcion, activo
    FROM categorias
    WHERE id_categoria = @id_categoria
END
GO


CREATE PROCEDURE SP_AltaTipo
(
    @descripcion VARCHAR(100)
)
AS
BEGIN
    INSERT INTO tipos (descripcion, activo)
    VALUES (@descripcion, 1)
END
GO

CREATE PROCEDURE SP_ModificarTipo
(
    @id_tipo     INT,
    @descripcion VARCHAR(100),
    @activo      BIT
)
AS
BEGIN
    UPDATE tipos
    SET descripcion = @descripcion,
        activo = @activo
    WHERE id_tipo = @id_tipo
END
GO

CREATE PROCEDURE SP_EliminarTipo
(
    @id_tipo INT
)
AS
BEGIN
    UPDATE tipos SET activo = 0 WHERE id_tipo = @id_tipo
END
GO

CREATE PROCEDURE SP_ObtenerTipo
(
    @id_tipo INT
)
AS
BEGIN
    SELECT id_tipo, descripcion, activo
    FROM tipos
    WHERE id_tipo = @id_tipo
END
GO

CREATE PROCEDURE SP_AltaUsuario
(
    @usuario  VARCHAR(50),
    @password VARCHAR(255),
    @rol      VARCHAR(20)
)
AS
BEGIN
    INSERT INTO usuarios (usuario, password, rol, activo)
    VALUES (@usuario, @password, @rol, 1)
END
GO

CREATE PROCEDURE SP_ModificarUsuario
(
    @id_usuario INT,
    @usuario    VARCHAR(50),
    @password   VARCHAR(255),
    @rol        VARCHAR(20),
    @activo     BIT
)
AS
BEGIN
    -- Si @password llega NULL o vac o, se mantiene la contrase a anterior.
    -- Si llega un hash nuevo, se actualiza.
    UPDATE usuarios
    SET usuario  = @usuario,
        password = CASE
                       WHEN @password IS NULL OR @password = ''
                       THEN password
                       ELSE @password
                   END,
        rol      = @rol,
        activo   = @activo
    WHERE id_usuario = @id_usuario
END
GO

CREATE PROCEDURE SP_EliminarUsuario
(
    @id_usuario INT
)
AS
BEGIN
    UPDATE usuarios SET activo = 0 WHERE id_usuario = @id_usuario
END
GO

CREATE PROCEDURE SP_ObtenerUsuario
(
    @id_usuario INT
)
AS
BEGIN
    -- No devuelve password (ni el hash) por seguridad.
    SELECT id_usuario, usuario, rol, activo
    FROM usuarios
    WHERE id_usuario = @id_usuario
END
GO

CREATE PROCEDURE SP_ObtenerProveedor
(
    @id_proveedor INT
)
AS
BEGIN
    SELECT id_proveedor, nombre, descripcion, cuit, telefono, email, activo
    FROM proveedores
    WHERE id_proveedor = @id_proveedor
END
GO

CREATE PROCEDURE SP_Login
(
    @usuario VARCHAR(50)
)
AS
BEGIN
    SELECT id_usuario, usuario, password, rol, activo
    FROM usuarios
    WHERE usuario = @usuario
END
GO

create procedure SP_BuscarProductoPorID
(
    @id_producto int
)
as begin
    select * from productos where id_producto = @id_producto
end
go

create procedure SP_ModificarImagen
(
    @id_producto int,
    @url varchar(500)
)
as begin

    update imagenes set url = @url where id_producto = @id_producto
end
GO

ALTER PROCEDURE SP_ModificarImagen
    @id_producto int,
    @url varchar(500)
as
BEGIN
    
    IF EXISTS (SELECT 1 FROM IMAGENES WHERE id_producto = @id_producto)
    begin
    
        update IMAGENES 
        set url = @url 
        where id_producto = @id_producto;
    end
    else
    begin
        
        insert into IMAGENES (id_producto, url) 
        values (@id_producto, @url);
    end
end

go


Create Procedure SP_ListarImagenesPorProducto
(
    @id_producto int
)
as
begin
    select * from imagenes where id_producto = @id_producto
end
GO

create Procedure SP_VerificarCodigoProducto
(
    @codigo varchar(20)
)
as
begin 
    select * from productos where codigo = @codigo
end
go

create procedure SP_ExisteCuitProveedores
    (
        @cuit varchar(20)
    )
    as
    Begin
        select * from proveedores where cuit = @cuit
    end
go

create procedure SP_ExisteCuitClientes
    (
        @cuit varchar(20)
    )
    as
    Begin
        select * from clientes where cuit = @cuit
    end
GO

-- =========================================================
-- ALTA DE VENTA 
-- =========================================================
CREATE PROCEDURE SP_AltaVenta
(
    @id_cliente  INT,
    @id_usuario  INT,
    @metodo_pago VARCHAR(30),
    @total       DECIMAL(14,2)
)
AS
BEGIN
    INSERT INTO ventas (id_cliente, id_usuario, fecha, estado, total, metodo_pago)
    VALUES (@id_cliente, @id_usuario, GETDATE(), 'CONFIRMADA', @total, @metodo_pago);

    SELECT CAST(SCOPE_IDENTITY() AS INT);
END
GO

-- =========================================================
-- ALTA DE LINEA DE DETALLE
-- =========================================================
CREATE PROCEDURE SP_AltaVentaDetalle
(
    @id_venta                     INT,
    @id_producto                  INT,
    @cantidad                     INT,
    @precio_compra_aplicado       DECIMAL(12,2),
    @porcentaje_ganancia_aplicado DECIMAL(5,2),
    @precio_unitario              DECIMAL(12,2),
    @subtotal                     DECIMAL(14,2)
)
AS
BEGIN
    INSERT INTO venta_detalle 
    (id_venta, id_producto, cantidad, precio_compra_aplicado, porcentaje_ganancia_aplicado, precio_unitario, subtotal)
    VALUES 
    (@id_venta, @id_producto, @cantidad, @precio_compra_aplicado, @porcentaje_ganancia_aplicado, @precio_unitario, @subtotal);
END
GO

-- =========================================================
-- DESCONTAR STOCK (con validacion)
-- =========================================================
CREATE PROCEDURE SP_DescontarStockVenta
(
    @id_producto INT,
    @cantidad    INT
)
AS
BEGIN
    UPDATE productos
    SET stock_actual = stock_actual - @cantidad
    WHERE id_producto = @id_producto
      AND stock_actual >= @cantidad;

    IF @@ROWCOUNT = 0
    BEGIN
        DECLARE @nombre VARCHAR(150);
        SELECT @nombre = nombre FROM productos WHERE id_producto = @id_producto;
        RAISERROR('Stock insuficiente para el producto: %s', 16, 1, @nombre);
    END
END
GO

-- =========================================================
-- OBTENER VENTA
-- =========================================================
CREATE PROCEDURE SP_ObtenerVenta
(
    @id_venta INT
)
AS
BEGIN
    SELECT 
        v.id_venta,
        v.fecha,
        v.id_cliente,
        c.nombre AS cliente,
        v.id_usuario,
        u.usuario AS vendedor,
        v.estado,
        v.total,
        v.metodo_pago
    FROM ventas v
    INNER JOIN clientes c ON c.id_cliente = v.id_cliente
    INNER JOIN usuarios u ON u.id_usuario = v.id_usuario
    WHERE v.id_venta = @id_venta;
END
GO

-- =========================================================
-- LISTAR DETALLE DE UNA VENTA
-- =========================================================
CREATE PROCEDURE SP_ListarVentaDetalle
(
    @id_venta INT
)
AS
BEGIN
    SELECT 
        vd.id_venta_detalle,
        vd.id_producto,
        p.codigo,
        p.nombre AS producto,
        vd.cantidad,
        vd.precio_compra_aplicado,
        vd.porcentaje_ganancia_aplicado,
        vd.precio_unitario,
        vd.subtotal
    FROM venta_detalle vd
    INNER JOIN productos p ON p.id_producto = vd.id_producto
    WHERE vd.id_venta = @id_venta
    ORDER BY vd.id_venta_detalle;
END
GO

-- =========================================================
-- CANCELAR VENTA (baja logica + restaurar stock)
-- =========================================================
CREATE PROCEDURE SP_CancelarVenta
(
    @id_venta INT
)
AS
BEGIN
    IF EXISTS (SELECT 1 FROM ventas WHERE id_venta = @id_venta AND estado = 'CANCELADA')
    BEGIN
        RAISERROR('La venta ya está cancelada.', 16, 1);
        RETURN;
    END

    UPDATE p
    SET p.stock_actual = p.stock_actual + vd.cantidad
    FROM productos p
    INNER JOIN venta_detalle vd ON vd.id_producto = p.id_producto
    WHERE vd.id_venta = @id_venta;

    UPDATE ventas SET estado = 'CANCELADA' WHERE id_venta = @id_venta;
END
GO

Create Procedure SP_CancelarCompra
(
    @id_compra INT
)
as
Begin
update compras set estado = 0 where id_compra = @id_compra
END
GO

--- lista proveedores por producto para la compra
Create Procedure SP_ListarProveedorPorProducto
(
    @id_producto INT
)
as 
Begin
    select pv.id_proveedor, pv.nombre from proveedores pv
    inner join producto_proveedor pp on pp.id_proveedor = pv.id_proveedor
    inner join productos p on p.id_producto = pp.id_producto
    where p.id_producto = @id_producto
end
go

-------agregar compra

Create Procedure SP_AgregarCompra
(
    @id_proveedor INT,
    @id_usuario INT,
    @numero_factura VARCHAR(50),
    @total DECIMAL(14,2)
)
as
begin
    insert into compras (id_proveedor, id_usuario, fecha, numero_factura, total, estado)
    values (@id_proveedor, @id_usuario, GETDATE(), @numero_factura, @total, 1);

    select SCOPE_IDENTITY() as id_compra;
end 
go

ALTER Procedure SP_AgregarCompra
(
    @id_proveedor INT,
    @id_usuario INT,
    @tipo_factura char(1),
    @numero_factura VARCHAR(50),
    @fecha_remito datetime,
    @total DECIMAL(14,2)
)
as
begin
    insert into compras (id_proveedor, id_usuario,tipo_factura, fecha, fecha_remito, numero_factura, total, estado)
    values (@id_proveedor, @id_usuario,@tipo_factura, GETDATE() ,@fecha_remito, @numero_factura, @total, 1);

    select SCOPE_IDENTITY() as id_compra;
end 
go



Create PRocedure SP_ObtenerCompra
(
    @id_compra INT
)
as
begin
    select * from compras where id_compra = @id_compra
end
go
------------------------------------------------------------------------------
------------------Alter con actualizacion---------------------------
-------nombre proveedor, cuil, email y telefono------------
ALter PRocedure SP_ObtenerCompra
(
    @id_compra INT
)
as
begin
    select 
        c.id_compra,
        c.id_proveedor,
        p.cuit,
        p.nombre as nombre_proveedor,
        c.fecha,
        c.fecha_remito,
        c.tipo_factura,
        c.numero_factura,
        c.total,
        c.estado
    from compras c
    inner join proveedores p on p.id_proveedor = c.id_proveedor
    where c.id_compra = @id_compra
end
go

---------- listar el detalle de la compra
Create procedure SP_ListarDetalleCompra
(
    @id_compra INT
)
as
begin
    select 
        dc.id_compra_detalle,
        dc.id_compra,
        dc.id_producto,
        p.precio_compra_ultimo,
        p.codigo,
        p.nombre as nombre_producto,
        dc.cantidad,
        dc.precio_unitario,
        dc.subtotal
    from compra_detalle dc
    inner join productos p on p.id_producto = dc.id_producto
    where dc.id_compra = @id_compra
end
go

CREATE PROCEDURE SP_AgregarDetalleCompra
(
    @id_compra INT,
    @id_producto INT,
    @cantidad INT,
    @precio_unitario DECIMAL(12,2),
    @subtotal DECIMAL(14,2)
)
AS
BEGIN
    INSERT INTO compra_detalle (id_compra, id_producto, cantidad, precio_unitario, subtotal)
    VALUES (@id_compra, @id_producto, @cantidad, @precio_unitario, @subtotal);
END
GO

CREATE PROCEDURE SP_ActualizarStock
(
    @id_producto  INT,
    @stock_actual INT,
    @stock_minimo INT
)
AS
BEGIN
    UPDATE productos
    SET stock_actual = @stock_actual,
        stock_minimo = @stock_minimo
    WHERE id_producto = @id_producto;
END
GO


ALTER PROCEDURE SP_AltaProducto
(
    @codigo VARCHAR(20),
    @nombre VARCHAR(150),
    @id_marca INT,
    @id_categoria INT,
    @id_tipo INT,
    @porcentaje_ganancia DECIMAL(5,2),
    @precio_compra_ultimo DECIMAL(10,2),
    @stock_actual INT,
    @stock_minimo INT
)
AS
BEGIN
    INSERT INTO productos 
    (codigo, nombre, id_marca, id_categoria, id_tipo, 
     porcentaje_ganancia, precio_compra_ultimo, stock_actual, stock_minimo, activo)
    VALUES 
    (@codigo, @nombre, @id_marca, @id_categoria, @id_tipo, 
     @porcentaje_ganancia, @precio_compra_ultimo, @stock_actual, @stock_minimo, 1);
END

go

CREATE PROCEDURE SP_AsociarProductoProveedor
    @idProducto INT,
    @idProveedor INT
AS
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM producto_proveedor
        WHERE id_producto = @idProducto
          AND id_proveedor = @idProveedor
    )
    BEGIN
        INSERT INTO producto_proveedor (id_producto, id_proveedor)
        VALUES (@idProducto, @idProveedor);
    END
END;
GO

Create Procedure SP_SumarStockProducto
(
    @IDProducto int,
    @Cantidad int
)
as 
BEGIN
    update Productos
    set stock_actual = ISNULL(stock_actual,0) + @Cantidad
    where id_producto = @IDProducto;
END
GO
create Procedure SP_ActualizarPrecioProducto
(
    @IDProducto int,
    @PrecioCompra DECIMAL (12,2),
    @PorcentajeGanancia DECIMAL(5,2)
)
AS
BEGIN

    Update productos
    set precio_compra_ultimo = @PrecioCompra,
    porcentaje_ganancia = ISNULL(@PorcentajeGanancia, porcentaje_ganancia)
    where id_producto = @IDProducto
END
GO

-- para compras forms, lista las categorias que tiene un proveedor

CREATE PROCEDURE SP_ListarCategoriaPorProveedor
    @id_proveedor INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT DISTINCT
        c.id_categoria,
        c.descripcion
    FROM producto_proveedor pp
    INNER JOIN productos p
        ON p.id_producto = pp.id_producto
    INNER JOIN categorias c
        ON c.id_categoria = p.id_categoria
    WHERE pp.id_proveedor = @id_proveedor
      AND p.activo = 1
      AND c.activo = 1
    ORDER BY c.descripcion;
END
GO

CREATE PROCEDURE SP_AltaMovimientoStockManual
(
    @id_producto          INT,
    @id_usuario           INT,
    @stock_actual_antes   INT,
    @stock_actual_despues INT,
    @stock_minimo_antes   INT,
    @stock_minimo_despues INT,
    @motivo               VARCHAR(300)
)
AS
BEGIN
    INSERT INTO movimientos_stock_manuales
    (id_producto, id_usuario, fecha,
     stock_actual_antes, stock_actual_despues,
     stock_minimo_antes, stock_minimo_despues,
     motivo)
    VALUES
    (@id_producto, @id_usuario, GETDATE(),
     @stock_actual_antes, @stock_actual_despues,
     @stock_minimo_antes, @stock_minimo_despues,
     @motivo);
END
GO

CREATE PROCEDURE SP_ListarMovimientosStockManuales
(
    @top INT = 50
)
AS
BEGIN
    SELECT TOP (@top)
        m.id_movimiento,
        m.fecha,
        p.codigo        AS codigo_producto,
        p.nombre        AS nombre_producto,
        u.usuario       AS usuario,
        m.stock_actual_antes,
        m.stock_actual_despues,
        m.stock_minimo_antes,
        m.stock_minimo_despues,
        m.motivo
    FROM movimientos_stock_manuales m
    INNER JOIN productos p ON p.id_producto = m.id_producto
    INNER JOIN usuarios  u ON u.id_usuario  = m.id_usuario
    ORDER BY m.fecha DESC;
END
GO

ALTER PROCEDURE SP_CancelarVenta
(
    @id_venta   INT,
    @id_usuario INT,
    @motivo     VARCHAR(300)
)
AS
BEGIN
    IF EXISTS (SELECT 1 FROM ventas WHERE id_venta = @id_venta AND estado = 'CANCELADA')
    BEGIN
        RAISERROR('La venta ya está cancelada.', 16, 1);
        RETURN;
    END

    DECLARE @total DECIMAL(14,2);
    SELECT @total = total FROM ventas WHERE id_venta = @id_venta;

    BEGIN TRANSACTION;

    BEGIN TRY
        UPDATE p
        SET p.stock_actual = p.stock_actual + vd.cantidad
        FROM productos p
        INNER JOIN venta_detalle vd ON vd.id_producto = p.id_producto
        WHERE vd.id_venta = @id_venta;

        UPDATE ventas SET estado = 'CANCELADA' WHERE id_venta = @id_venta;

        INSERT INTO cancelaciones (tipo, id_referencia, id_usuario, fecha, motivo, total_afectado)
        VALUES ('VENTA', @id_venta, @id_usuario, GETDATE(), @motivo, @total);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO


CREATE PROCEDURE SP_ListarCancelaciones
(
    @tipo VARCHAR(10) = NULL,
    @top  INT = 50
)
AS
BEGIN
    SELECT TOP (@top)
        c.id_cancelacion,
        c.tipo,
        c.id_referencia,
        c.fecha,
        u.usuario AS usuario,
        c.motivo,
        c.total_afectado
    FROM cancelaciones c
    INNER JOIN usuarios u ON u.id_usuario = c.id_usuario
    WHERE (@tipo IS NULL OR c.tipo = @tipo)
    ORDER BY c.fecha DESC;
END
GO

CREATE PROCEDURE SP_ListarVentasCanceladas
(
    @top INT = 100
)
AS
BEGIN
    SELECT TOP (@top)
        c.id_cancelacion,
        c.fecha                AS fecha_cancelacion,
        c.id_referencia        AS id_venta,
        v.fecha                AS fecha_venta,
        cl.nombre              AS cliente,
        u_venta.usuario        AS vendedor_original,
        c.total_afectado,
        c.motivo,
        u_cancel.usuario       AS cancelada_por
    FROM cancelaciones c
    INNER JOIN ventas v         ON v.id_venta = c.id_referencia
    INNER JOIN clientes cl      ON cl.id_cliente = v.id_cliente
    INNER JOIN usuarios u_venta ON u_venta.id_usuario = v.id_usuario
    INNER JOIN usuarios u_cancel ON u_cancel.id_usuario = c.id_usuario
    WHERE c.tipo = 'VENTA'
    ORDER BY c.fecha DESC;
END
GO