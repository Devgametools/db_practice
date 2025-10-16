SELECT * FROM biblioteca.libros li
WHERE li.año_publicación < 1980;


SELECT 
u.id_usuario,
p.id_persona,
p.documento,
p.nombres,
p.apellidos,
u.tipo_usuario,
p.estado,
COUNT(pr.id_prestamo) AS cantidad_prestamos
FROM biblioteca.usuario u
INNER JOIN biblioteca.persona p
LEFT JOIN biblioteca.prestamo pr ON u.id_usuario = pr.usuario_id_usuario
WHERE p.id_persona = u.persona_id_persona
GROUP BY u.id_usuario
ORDER BY cantidad_prestamos DESC;

