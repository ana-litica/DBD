/*
Localidad = (codigoPostal, nombreL, descripcion, nroHabitantes)
Arbol = (nroArbol, especie, anios, calle, nro, codigoPostal(fk))
Podador = (DNI, nombre, apellido, telefono, fnac, codigoPostalVive(fk))
Poda = (codPoda, fecha, DNI(fk), nroArbol(fk))

1. Listar especie, años, calle, nro y localidad de árboles podados por el podador ‘Juan Perez’ y por
el podador ‘Jose Garcia’.
*/

/*Con IN*/
SELECT a.especie, a.anios, a.calle, a.nro, l.nombreL
FROM Arbol a INNER JOIN Localidad l ON (a.codigoPostal=l.codigoPostal)
WHERE a.nroArbol IN (
SELECT pod.nroArbol
FROM Podador p INNER JOIN Poda pod ON (p.DNI=pod.DNI)
WHERE p.nombre='Juan' AND p.apellido='Perez'
)
AND a.nroArbol IN(
SELECT pod.nroArbol
FROM Podador p INNER JOIN Poda pod ON (p.DNI=pod.DNI)
WHERE p.nombre='Jose' AND p.apellido='Garcia'
)

/*Con EXISTS*//*
SELECT a.especie, a.anios, a.calle, a.nro, l.nombreL
FROM Arbol a INNER JOIN Localidad l ON (a.codigoPostal=l.codigoPostal)
WHERE EXISTS (
SELECT *
FROM Podador p1 INNER JOIN Poda pod1 ON (p1.DNI=pod1.DNI)
WHERE a.nroArbol=pod1.nroArbol AND p1.nombre='Juan' AND p1.apellido='Perez'
) AND EXISTS(
SELECT *
FROM Podador p2 INNER JOIN Poda pod2 ON (p2.DNI=pod2.DNI)
WHERE a.nroArbol=pod2.nroArbol AND p2.nombre='Jose' AND p2.apellido='Garcia'
)*/
