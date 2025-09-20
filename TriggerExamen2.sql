-- Tabla de log
CREATE TABLE LogCanciones (
    IdLog INT PRIMARY KEY IDENTITY,
    Fecha DATETIME DEFAULT GETDATE(),
    Accion NVARCHAR(50),
    IdCancion INT,
    Titulo NVARCHAR(150)
);
GO

-- Trigger
CREATE TRIGGER trg_AfterInsertCancion
ON Cancion
AFTER INSERT
AS
BEGIN
    INSERT INTO LogCanciones (Accion, IdCancion, Titulo)
    SELECT 'INSERT', i.Id, i.Titulo
    FROM inserted i;
END;
GO
