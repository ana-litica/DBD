/*
Cliente = (idCliente, nombre, apellido, DNI, telefono, direccion)
Factura = (nroTicket, total, fecha, hora, idCliente (fk))
Detalle = (nroTicket (fk), idProducto (fk), cantidad, preciounitario)
Producto = (idProducto, nombreP, descripcion, precio, stock)

9. Listar nroTicket, total, fecha, hora para las facturas del cliente  ́Jorge Pérez ́ donde no haya
comprado el producto  ́Z ́.
*/

/*Con IN*/
/*
SELECT f.nroTicket, f.total, f.fecha, f.hora
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
WHERE c.nombre='Jorge' AND c.apellido='Perez' AND f.nroTicket NOT IN (
SELECT d.nroTicket
FROM Detalle d INNER JOIN Producto p ON (d.idProducto=p.idProducto)
WHERE p.nombreP='Z'
)*/

/*Con EXISTS*/
SELECT f.nroTicket, f.total, f.fecha, f.hora
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
WHERE c.nombre='Jorge' AND c.apellido='Perez' AND NOT EXISTS(
SELECT *
FROM Detalle d INNER JOIN Producto p ON (d.idProducto=p.idProducto)
WHERE f.nroTicket=d.nroTicket AND p.nombreP='Z'
)

/*Con EXCEPT*//*
SELECT f.nroTicket, f.total, f.fecha, f.hora
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
WHERE c.nombre='Jorge' AND c.apellido='Perez'
EXCEPT
SELECT f.nroTicket, f.total, f.fecha, f.hora
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
INNER JOIN Detalle d ON (d.nroTicket=f.nroTicket)
INNER JOIN Producto p ON (p.idProducto=d.idProducto)
WHERE c.nombre='Jorge' AND c.apellido='Perez' AND p.nombreP='Z'
*/
