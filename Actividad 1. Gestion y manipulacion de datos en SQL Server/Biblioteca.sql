-- (1)

-- Nt: Cree la tabla Biblioteca
-- Create Database Biblioteca;

-- Nt: uso la BD Biblioteca
-- Use Biblioteca;

-- Nt: Creo las 3 tablas con sus campos, sus tipos de datos y propiedades
CREATE TABLE Autores (
    ID_Autor INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL
);

CREATE TABLE Libros (
    ID_Libro INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Titulo VARCHAR(50) NOT NULL,
    ID_Autor INT NOT NULL,
    FOREIGN KEY (ID_Autor) REFERENCES Autores(ID_Autor)
);

CREATE TABLE Prestamos (
    ID_Prestamo INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    ID_Libro INT NOT NULL,
    Fecha_Prestamo DATETIME NOT NULL,
    Fecha_Devolucion DATETIME NOT NULL,
    FOREIGN KEY (ID_Libro) REFERENCES Libros(ID_Libro)
);
-- (1)

-- (2)
-- Nt: Pruebo el insertar datos con solo 1 registro
-- INSERT INTO Autores(Nombre, Apellido)
-- VALUES ('Gabriel','Garcia Marquez')

-- Nt: Ingreso varios registros para cada tabla en una sola ejecucion
INSERT INTO Autores(Nombre, Apellido) VALUES
('Julio', 'Cortazar'),
('Isabel', 'Allende'),
('Jorge Luis', 'Borges'),
('Laura', 'Fernandez'),
('Mario', 'Vargas Llosa')

INSERT INTO Libros(Titulo, ID_Autor) VALUES
('Cien años de soledad', 1),
('El amor en los tiempos del colera', 1),
('Rayuela', 2),
('La casa de los espiritus', 3),
('El cuaderno de Maya', 3),
('Ficciones', 4),
('El heroe discreto', 6),
('La ciudad y los perros', 6)

-- Nt: Corrijo el campo Fecha_Devolucion de Prestamos, ya que le puse Not Null y deberia ser NULL
ALTER TABLE Prestamos
ALTER COLUMN Fecha_Devolucion DATETIME NULL

INSERT INTO Prestamos(ID_Libro, Fecha_Prestamo, Fecha_Devolucion) VALUES
(1, '20261101', '20261115'),
(3, '20261110', NULL),
(5, '20261120', '20261202'),
(7, '20261201', NULL),
(2, '20261203', '20261210'),
(8, '20261205', NULL)

-- (2)

-- (3)