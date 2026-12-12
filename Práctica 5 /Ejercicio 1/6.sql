/*
Cliente = (idCliente, nombre, apellido, DNI, telefono, direccion)
Factura = (nroTicket, total, fecha, hora, idCliente (fk))
Detalle = (nroTicket (fk), idProducto (fk), cantidad, preciounitario)
Producto = (idProducto, nombreP, descripcion, precio, stock)

6. Listar nombre, apellido, DNI, teléfono y dirección de clientes que compraron los productos con
nombre ‘prod1’ y ‘prod2’ pero nunca compraron el producto con nombre ‘prod3’.
*/

/*Con EXISTS*//*
SELECT nombre, apellido, DNI, telefono, direccion
FROM Cliente c
WHERE EXISTS (
SELECT *
FROM Factura f1 INNER JOIN Detalle d1 ON (f1.nroTicket=d1.nroTicket)
INNER JOIN Producto p1 ON (d1.idProducto=p1.idProducto)
WHERE c.idCliente=f1.idCliente AND p1.nombreP='prod1'
) AND EXISTS(
SELECT *
FROM Factura f2 INNER JOIN Detalle d2 ON (f2.nroTicket=d2.nroTicket)
INNER JOIN Producto p2 ON (d2.idProducto=p2.idProducto)
WHERE c.idCliente=f2.idCliente AND p2.nombreP='prod2'
) AND NOT EXISTS (
SELECT *
FROM Factura f3 INNER JOIN Detalle d3 ON (f3.nroTicket=d3.nroTicket)
INNER JOIN Producto p3 ON (d3.idProducto=p3.idProducto)
WHERE c.idCliente=f3.idCliente AND  p3.nombreP='prod3'
)*/

/*Con IN*/
SELECT nombre, apellido, DNI, telefono, direccion
FROM Cliente c
WHERE c.idCliente IN (
SELECT f1.idCliente
FROM Factura f1 INNER JOIN Detalle d1 ON (f1.nroTicket=d1.nroTicket)
INNER JOIN Producto p1 ON (d1.idProducto=p1.idProducto)
WHERE p1.nombreP='prod1'
) AND c.idCliente IN (
SELECT f2.idCliente
FROM Factura f2 INNER JOIN Detalle d2 ON (f2.nroTicket=d2.nroTicket)
INNER JOIN Producto p2 ON (d2.idProducto=p2.idProducto)
WHERE p2.nombreP='prod2'
) AND c.idCliente NOT IN (
SELECT f3.idCliente
FROM Factura f3 INNER JOIN Detalle d3 ON (f3.nroTicket=d3.nroTicket)
INNER JOIN Producto p3 ON (d3.idProducto=p3.idProducto)
WHERE p3.nombreP='prod3'
)

/*INTERSECT y EXCEPT*//*
SELECT nombre, apellido, DNI, telefono, direccion
FROM Cliente c1 INNER JOIN Factura f1 ON (c1.idCliente=f1.idCliente)
INNER JOIN Detalle d1 ON (f1.nroTicket=d1.nroTicket)
INNER JOIN Producto p1 ON (p1.idProducto=d1.idProducto)
WHERE p1.nombreP='prod1'
INTERSECT
SELECT nombre, apellido, DNI, telefono, direccion
FROM Cliente c2 INNER JOIN Factura f2 ON (c2.idCliente=f2.idCliente)
INNER JOIN Detalle d2 ON (f2.nroTicket=d2.nroTicket)
INNER JOIN Producto p2 ON (p2.idProducto=d2.idProducto)
WHERE p2.nombreP='prod2'
EXCEPT
SELECT nombre, apellido, DNI, telefono, direccion
FROM Cliente c3 INNER JOIN Factura f3 ON (c3.idCliente=f3.idCliente)
INNER JOIN Detalle d3 ON (f3.nroTicket=d3.nroTicket)
INNER JOIN Producto p3 ON (p3.idProducto=d3.idProducto)
WHERE p3.nombreP='prod3'*/
