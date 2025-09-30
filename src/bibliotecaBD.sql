git remote add origin TU_URL_DEL_REPOSITORIO
SELECT 
    l.titulo,
    a.nombre AS nombre_autor,
    l.anio_publicacion
FROM Libro l
INNER JOIN Autor a ON l.id_autor = a.id_autor;


SELECT 
    p.id_prestamo,
    u.nombre AS usuario,
    l.titulo AS titulo_libro,
    p.fecha_prestamo,
    p.fecha_devolucion_max,
    p.estado
FROM Prestamo p
INNER JOIN Usuario u ON p.id_usuario = u.id_usuario
INNER JOIN Libro l ON p.id_libro = l.id_libro
WHERE p.estado = 'ABIERTO';


SELECT 
    l.titulo AS titulo_libro,
    p.fecha_prestamo,
    p.fecha_devuelto,
    p.estado
FROM Prestamo p
INNER JOIN Usuario u ON p.id_usuario = u.id_usuario
INNER JOIN Libro l ON p.id_libro = l.id_libro
WHERE u.documento = '1001'; 


SELECT 
    titulo,
    stock
FROM Libro
WHERE stock = 0;


SELECT 
    l.titulo,
    u.nombre AS usuario,
    p.fecha_prestamo,
    p.fecha_devolucion_max
FROM Prestamo p
INNER JOIN Usuario u ON p.id_usuario = u.id_usuario
INNER JOIN Libro l ON p.id_libro = l.id_libro
WHERE p.estado = 'ABIERTO';


SELECT 
    l.titulo, 
    a.nombre AS autor, 
    l.anio_publicacion
FROM Libro l
INNER JOIN Autor a ON l.id_autor = a.id_autor
WHERE 
    LOWER(l.titulo) LIKE LOWER('%el%') OR LOWER(a.nombre) LIKE LOWER('%el%'); 


SELECT 
    u.nombre AS usuario,
    l.titulo,
    DATEDIFF(CURDATE(), p.fecha_devolucion_max) AS dias_atraso
FROM Prestamo p
INNER JOIN Usuario u ON p.id_usuario = u.id_usuario
INNER JOIN Libro l ON p.id_libro = l.id_libro
WHERE 
    CURDATE() > p.fecha_devolucion_max 
    AND p.estado = 'ABIERTO';


SELECT 
    a.nombre AS autor,
    COUNT(l.id_libro) AS cantidad_libros
FROM Autor a
INNER JOIN Libro l ON a.id_autor = l.id_autor
GROUP BY a.nombre
ORDER BY cantidad_libros DESC;


SELECT 
    u.nombre AS usuario,
    COUNT(p.id_prestamo) AS prestamos_abiertos
FROM Usuario u
INNER JOIN Prestamo p ON u.id_usuario = p.id_usuario
WHERE p.estado = 'ABIERTO'
GROUP BY u.nombre
ORDER BY prestamos_abiertos DESC;


SELECT 
    (FLOOR(anio_publicacion / 10) * 10) AS decada, 
    COUNT(id_libro) AS cantidad_libros
FROM Libro
GROUP BY decada
ORDER BY decada DESC;