/* a) ¿Cuántas canciones ha compuesto “JUANES”? */
SELECT COUNT(DISTINCT cc.IdCancion) AS NumCancionesCompuestasPorJUANES
FROM Compositor c
JOIN CancionCompositor cc ON c.Id = cc.IdCompositor
WHERE CHARINDEX('JUANES', UPPER(c.Nombre)) > 0;

/* b) ¿Qué interpretaciones se tienen de la canción “Lluvia” y en qué ritmos? */
SELECT c.Titulo,
       i.Nombre AS Interprete,
       r.Ritmo
FROM Cancion c
JOIN Interpretacion intp ON intp.IdCancion = c.Id
JOIN Interprete i ON intp.IdInterprete = i.Id
JOIN Ritmo r ON intp.IdRitmo = r.Id
WHERE UPPER(c.Titulo) = 'LLUVIA';

/* c) Canciones con el mismo Intérprete y Compositor del ritmo “Balada” */
SELECT DISTINCT c.Titulo
FROM Cancion c
JOIN Interpretacion intp ON intp.IdCancion = c.Id
JOIN Ritmo r ON intp.IdRitmo = r.Id
JOIN Interprete i ON intp.IdInterprete = i.Id
JOIN Tipo t ON i.IdTipo = t.Id
JOIN CancionCompositor cc ON cc.IdCancion = c.Id
JOIN Compositor comp ON cc.IdCompositor = comp.Id
WHERE UPPER(r.Ritmo) = 'BALADA'
  AND UPPER(t.Tipo) = 'SOLISTA'
  AND CHARINDEX(UPPER(i.Nombre), UPPER(comp.Nombre)) > 0;

/* d) Países con grupos del ritmo “Salsa” */
SELECT DISTINCT p.Pais
FROM Interprete i
JOIN Tipo t ON i.IdTipo = t.Id
JOIN Pais p ON i.IdPais = p.Id
JOIN Interpretacion intp ON intp.IdInterprete = i.Id
JOIN Ritmo r ON intp.IdRitmo = r.Id
WHERE UPPER(t.Tipo) = 'GRUPO'
  AND UPPER(r.Ritmo) = 'SALSA';


/* e) ¿Quiénes interpretan las canciones “Candilejas” y “Malaguena”? */
SELECT UPPER(c.Titulo) AS Cancion,
       i.Nombre AS Interprete
FROM Cancion c
JOIN Interpretacion intp ON intp.IdCancion = c.Id
JOIN Interprete i ON intp.IdInterprete = i.Id
WHERE UPPER(c.Titulo) IN ('CANDILEJAS','MALAGUENA');

/* f) Artistas que son intérpretes y compositores a la vez */
SELECT i.Nombre AS Artista,
       COUNT(DISTINCT cc.IdCancion) AS CancionesCompuestas,
       COUNT(DISTINCT intp.IdCancion) AS CancionesInterpretadas
FROM Interprete i
JOIN Compositor comp ON CHARINDEX(UPPER(i.Nombre), UPPER(comp.Nombre)) > 0
LEFT JOIN CancionCompositor cc ON cc.IdCompositor = comp.Id
LEFT JOIN Interpretacion intp ON intp.IdInterprete = i.Id
GROUP BY i.Nombre
HAVING COUNT(DISTINCT cc.IdCancion) > 0
   AND COUNT(DISTINCT intp.IdCancion) > 0;
