
CREATE PROCEDURE SP_Registro_Ventas_Devoluciones
@ID_producto varchar(20) OUTPUT,
@CantidadUnidades int OUTPUT,
@Operacion varchar (20) OUTPUT
as
BEGIN
DECLARE @Montofinal int
DECLARE @Mensaje varchar(50)
 BEGIN TRY
 IF @Operacion = 'Venta'
 BEGIN
  IF (SELECT Stock FROM Producto WHERE ProductoID = @ID_producto) < @CantidadUnidades

 SELECT @Mensaje = 'La venta no se realizo porque no hay stock suficiente'
 
  IF (SELECT Stock FROM Producto WHERE ProductoID = @ID_producto) >= @CantidadUnidades
 BEGIN

  UPDATE Producto
  SET Stock = Stock - @CantidadUnidades
  WHERE Producto.ProductoID = @ID_producto and
        Stock >= @CantidadUnidades


  SELECT @Montofinal = p.Stock
  FROM Producto p
  WHERE p.ProductoID = @ID_producto

  SELECT  @Mensaje = 'La venta se realizo correctamente. El producto ' + @ID_producto + ' quedo con stock: ' + trim(str(@Montofinal))

  IF (SELECT Stock FROM Producto WHERE ProductoID = @ID_producto) = 0

 SELECT @Mensaje = 'La venta se realizo correctamente y el stock quedo en 0'
 END
 END

 IF @Operacion = 'Devolucion'
 BEGIN
 UPDATE Producto
  SET Stock = Stock + @CantidadUnidades
  WHERE Producto.ProductoID = @ID_producto

  SELECT @Montofinal = p.Stock
  FROM Producto p
  WHERE p.ProductoID = @ID_producto

  SELECT  @Mensaje ='La devolucion se realizo correctamente. El producto ' + @ID_producto + ' quedo con stock: ' + trim(str(@Montofinal))
  END
 END TRY
 BEGIN CATCH
 SELECT @Mensaje = 'La venta no se pudo realizar.'
 END CATCH
END