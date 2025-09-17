-- 1)
SELECT fecha FROM compras AS c JOIN productos AS p ON p.id = c.producto WHERE p.descripcion = 'Birome azul';
-- 2)
SELECT SUM(cant) AS cant_biromes_azules FROM compras AS c JOIN productos AS p ON p.id = c.producto WHERE p.descripcion = 'Birome azul';
-- 3)
SELECT c.id, fecha, cant * p.precio AS total
FROM compras AS c
  JOIN productos AS p ON p.id = c.producto;
-- 4)
SELECT region, SUM(poblacion) AS poblacion
FROM provincias
GROUP BY region
HAVING poblacion < 3000000;
-- 5)
SELECT m.nombre
FROM notas AS n
  JOIN alumnos AS a ON n.alumno = a.id 
  JOIN materias AS m ON n.materia = m.id
WHERE a.nombre = 'Pedro' AND a.apellido = 'Garcia'
  AND n.nota < 6 AND m.cant_horas > 3;