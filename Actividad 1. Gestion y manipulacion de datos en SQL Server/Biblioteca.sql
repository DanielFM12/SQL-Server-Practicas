-- (1)

-- Nt: Cree la tabla Biblioteca
Create Database Biblioteca;

-- Nt: uso la BD Biblioteca
Use Biblioteca;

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
INSERT INTO Autores(Nombre, Apellido)
VALUES ('Gabriel','Garcia Marquez')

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
-- nt: pruebo el comando general para ver como funciona 
SELECT * FROM Libros;
-- nt: revise y me fije que no puse año_publicacion como campo en la tabla libros
-- nt: añado el campo año_publicacion
ALTER TABLE Libros
ADD Anio_Publicacion INT;

-- nt: agrego el valor de año a cada registro de Libros
UPDATE Libros
SET Anio_Publicacion = 1967
WHERE ID_Libro = 1;

UPDATE Libros
SET Anio_Publicacion = 1985
WHERE ID_Libro = 2;

UPDATE Libros
SET Anio_Publicacion = 1963
WHERE ID_Libro = 3;

UPDATE Libros
SET Anio_Publicacion = 1982
WHERE ID_Libro = 4;

UPDATE Libros
SET Anio_Publicacion = 2011
WHERE ID_Libro = 5;

UPDATE Libros
SET Anio_Publicacion = 1944
WHERE ID_Libro = 6;

UPDATE Libros
SET Anio_Publicacion = 2013
WHERE ID_Libro = 7;

UPDATE Libros
SET Anio_Publicacion = 1963
WHERE ID_Libro = 8;


-- nt: ordeno el listar para que muestre libros publicados > 2000 
SELECT * FROM Libros WHERE Anio_Publicacion > 2000;

-- nt: ordeno el listar pa que muestre prestamo == Null
SELECT * FROM Prestamos  WHERE Fecha_Devolucion IS NULL;

-- nt: ordeno el listar pa que muestre libros con nombre de autor.
SELECT Titulo, Nombre, Apellido FROM Libros, Autores WHERE Libros.ID_Autor = Autores.ID_Autor;

-- (3)


-- (4)
-- nt: muestro/listo el registro que voy a modificar.
SELECT * FROM Prestamos WHERE ID_Prestamo = 8;

--nt: utilizo update para modificar la fecha devolución de null a ese valor.
UPDATE Prestamos
SET Fecha_Devolucion = '20270105'
WHERE ID_Prestamo = 8; 

-- nt: mueetro el registro que modifique.
SELECT * FROM Prestamos WHERE ID_Prestamo = 8;
-- (4)


-- (5)
-- nt: muestro el registro que voy a eliminar
SELECT * FROM Autores WHERE ID_Autor = 5;

-- nt: elimino el registro con ID 5
DELETE FROM Autores WHERE ID_Autor = 5;

-- nt: compruebo que si consulto el id 5 no me aparezca nada.
SELECT * FROM Autores WHERE ID_Autor = 5;
-- (5)


-- (6)
-- ya les puse comentarios a cada script
-- (6)