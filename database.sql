CREATE DATABASE BibliotecaDB;
GO

USE BibliotecaDB;
GO

-- =========================================
-- TABLA LIBROS
-- =========================================

CREATE TABLE Libros (
    LibroID INT PRIMARY KEY IDENTITY(1,1),
    Titulo VARCHAR(100),
    Autor VARCHAR(100),
    Stock INT
);

-- =========================================
-- TABLA MIEMBROS
-- =========================================

CREATE TABLE Miembros (
    MiembroID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(55),
    Ciudad VARCHAR(50)
);

-- =========================================
-- TABLA PRESTAMOS
-- =========================================

CREATE TABLE Prestamos (
    PrestamoID INT PRIMARY KEY IDENTITY(1,1),
    LibroID INT,
    MiembroID INT,
    FechaPrestamo DATE,
    FechaDevolucion DATE,
    Estado VARCHAR(20),

    FOREIGN KEY (LibroID)
    REFERENCES Libros(LibroID),

    FOREIGN KEY (MiembroID)
    REFERENCES Miembros(MiembroID)
);

-- =========================================
-- INSERTAR LIBROS
-- =========================================

INSERT INTO Libros (Titulo, Autor, Stock)
VALUES
('Clean Code', 'Robert Martin', 5),
('The Pragmatic Programmer', 'Andrew Hunt', 4),
('SQL Server Fundamentals', 'John Smith', 7),
('Introduction to Algorithms', 'Thomas H. Cormen', 6),
('Refactoring', 'Martin Fowler', 8),
('The Mythical Man-Month', 'Frederick P. Brooks Jr.', 2);


-- =========================================
-- INSERTAR MIEMBROS
-- =========================================

INSERT INTO Miembros (Nombre, Ciudad)
VALUES
('Carlos Soto', 'Lima'),
('Ana Torres', 'Arequipa'),
('Luis Perez', 'Cusco'),
('María Fernández', 'Trujillo'),
('Jorge Ramírez', 'Chiclayo'),
('Sofía Vargas', 'Piura');


-- =========================================
-- INSERTAR PRESTAMOS
-- =========================================

INSERT INTO Prestamos
(LibroID, MiembroID, FechaPrestamo, FechaDevolucion, Estado)
VALUES
(1, 1, '2026-05-01', '2026-05-10', 'Devuelto'),
(2, 2, '2026-05-03', '2026-05-12', 'Pendiente'),
(1, 3, '2026-05-05', '2026-05-13', 'Pendiente'),
(3, 4, '2026-05-08', '2026-05-18', 'Devuelto'),
(4, 5, '2026-05-15', '2026-05-25', 'Pendiente'),
(6, 2, '2026-05-20', '2026-05-19', 'Pendiente'),
(1, 4, '2026-05-21', '2026-05-18', 'Devuelto'); 