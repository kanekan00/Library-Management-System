USE BibliotecaDB;
GO

-- =========================================
-- CONSULTA 1
-- TODOS LOS PRESTAMOS
-- ALL LOANS
-- =========================================

SELECT
    P.PrestamoID,
    M.Nombre AS Miembro,
    L.Titulo,
    P.FechaPrestamo,
    P.Estado
FROM Prestamos P
INNER JOIN Miembros M
    ON P.MiembroID = M.MiembroID
INNER JOIN Libros L
    ON P.LibroID = L.LibroID;

	
-- =========================================
-- CONSULTA 2
-- LIBROS MAS PRESTADOS
-- MOST BORROWED BOOKS
-- =========================================

SELECT
    L.Titulo,
    COUNT(*) AS VecesPrestado
FROM Prestamos P
INNER JOIN Libros L
    ON P.LibroID = L.LibroID
GROUP BY L.Titulo
ORDER BY VecesPrestado DESC;


-- =========================================
-- CONSULTA 4
-- PRESTAMOS POR CIUDAD
-- LOANS BY CITY
-- =========================================

SELECT
    M.Ciudad,
    COUNT(*) AS TotalPrestamos
FROM Prestamos P
INNER JOIN Miembros M
    ON P.MiembroID = M.MiembroID
GROUP BY M.Ciudad;


-- =========================================
-- CONSULTA 5
-- USO DE CTE
-- USE OF CTE
-- =========================================

WITH PrestamosActivos AS (
    SELECT
        M.Nombre,
        L.Titulo,
        P.FechaPrestamo
    FROM Prestamos P
    INNER JOIN Miembros M
        ON P.MiembroID = M.MiembroID
    INNER JOIN Libros L
        ON P.LibroID = L.LibroID
    WHERE Estado = 'Pendiente'
)

SELECT *
FROM PrestamosActivos;