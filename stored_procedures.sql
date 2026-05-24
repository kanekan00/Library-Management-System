-- =========================================
-- Stored Procedures
-- =========================================

USE BibliotecaDB;
GO

CREATE PROCEDURE sp_LibrosMasPrestados
AS
BEGIN

    SELECT
        L.Titulo,
        COUNT(*) AS VecesPrestado
    FROM Prestamos P
    INNER JOIN Libros L
        ON P.LibroID = L.LibroID
    GROUP BY L.Titulo
    ORDER BY VecesPrestado DESC;

END;
GO

EXEC sp_LibrosMasPrestados;
GO