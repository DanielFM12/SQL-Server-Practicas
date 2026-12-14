¡Te damos la bienvenida a la Actividad 1! Crearás una base de datos y practicarás las operaciones básicas de manipulación de datos.

Caso práctico. 
Vas a construir la base de datos Biblioteca para gestionar libros, autores y préstamos. Tendrá tres tablas:
A) Autores: ID_Autor (clave primaria), Nombre y Apellido.
B) Libros: ID_Libro (clave primaria), Titulo, ID_Autor (clave foránea) y Año_Publicacion.
C) Prestamos: ID_Prestamo (clave primaria), ID_Libro (clave foránea), Fecha_Prestamo y Fecha_Devolucion.

Tu reto: crea la base de datos y demuestra que sabes consultar, actualizar y eliminar datos sin romper la integridad referencial.

Pasos
1) Crea la base de datos Biblioteca y sus tres tablas, con las relaciones de clave foránea entre Libros y Autores, y entre Prestamos y Libros.
2) Inserta registros con INSERT. Incluye al menos un libro publicado después del 2000, un préstamo sin devolver y un autor sin libros, para poder probar los pasos siguientes.
3) Escribe consultas para listar los libros publicados después del 2000, los préstamos que aún no se han devuelto y los libros con el nombre de su autor.
4) Actualiza la fecha de devolución de un préstamo específico.
5) Elimina un autor que no tenga libros asociados.
6) Agrega un comentario a cada bloque del script que explique qué hace.

Entrega: pega tu script completo, con sus comentarios, en el recuadro de texto de esta actividad.


Opciones alternativas de desarrollo
Si tienes dificultades, puedes optar por una de estas alternativas:
A) Si prefieres, sube tu script como archivo .sql (o un .zip si usaste varios archivos).
B) Si no puedes instalar SQL Server, trabaja en un entorno en línea compatible con SQL Server, como db<>fiddle, y pega ahí mismo tu script en el recuadro.

Rúbrica de evaluación
Funcional. Base de datos, tablas, relaciones y operaciones correctas y funcionando. 40%
Estilo. Código ordenado y comentado, con explicaciones claras. 25%
Ética. Trabajo propio, sin copiar soluciones de terceros. 20%
Participación y actitud. Script completo, del primer al último paso. 15%

Una base de datos bien relacionada desde el inicio evita errores en todo lo que construyas después.