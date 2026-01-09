CREATE TRIGGER trg_MantenimientoStock
ON DetalleVenta
AFTER INSERT, DELETE, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT * FROM inserted) AND NOT EXISTS (SELECT * FROM deleted)
    BEGIN
        UPDATE Producto
        SET Stock = Stock - (
            SELECT SUM(i.Cantidad)
            FROM inserted i
            WHERE i.ProductoID = Producto.ProductoID
        )
        WHERE ProductoID IN (SELECT ProductoID FROM inserted);
    END

    IF NOT EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
    BEGIN
        UPDATE Producto
        SET Stock = Stock + (
            SELECT SUM(d.Cantidad)
            FROM deleted d
            WHERE d.ProductoID = Producto.ProductoID
        )
        WHERE ProductoID IN (SELECT ProductoID FROM deleted);
    END

    IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
    BEGIN
        UPDATE Producto
        SET Stock = Stock - (
            SELECT SUM(i.Cantidad) - SUM(d.Cantidad)
            FROM inserted i
            INNER JOIN deleted d ON i.DetalleID = d.DetalleID
            WHERE i.ProductoID = Producto.ProductoID)
        WHERE ProductoID IN (SELECT DISTINCT i.ProductoID FROM inserted i);
    END

    IF EXISTS (
        SELECT 1
        FROM Producto p
        WHERE p.Stock < 5
          AND p.ProductoID IN (SELECT ProductoID FROM inserted)
    )
    BEGIN
        RAISERROR('ALERTA: Un producto quedo con stock menor a 5 unidades.', 10, 1);
    END

END;


CREATE TRIGGER trg_PreventDeleteTurnoAtendido
ON Turno
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1
               FROM deleted d
               INNER JOIN Consulta c ON c.TurnoID = d.TurnoID)
    BEGIN
        INSERT INTO AuditoriaTurnosCancelados (TurnoID,PacienteID,ProfesionalID,Motivo)
        SELECT  d.TurnoID,d.PacienteID,d.ProfesionalID,'Intento de eliminar un turno con consulta asociada.'
        FROM deleted d
        INNER JOIN Consulta c ON c.TurnoID = d.TurnoID;
        RAISERROR('No se puede eliminar un turno que ya tiene una consulta asociada.', 16, 1);
        RETURN;
    END
    DELETE FROM Turno
    WHERE TurnoID IN (SELECT TurnoID FROM deleted);

END;