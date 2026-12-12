/*
Cliente = (idCliente, nombre, apellido, DNI, telefono, direccion)
Factura = (nroTicket, total, fecha, hora, idCliente (fk))
Detalle = (nroTicket (fk), idProducto (fk), cantidad, preciounitario)
Producto = (idProducto, nombreP, descripcion, precio, stock)

7. Listar nroTicket, total, fecha, hora y DNI del cliente, de aquellas facturas donde se haya
comprado el producto ‘prod38’ o la factura tenga fecha de 2023.
*/

/*Con EXISTS*/
SELECT f.nroTicket, f.total, f.fecha, f.hora, c.DNI
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
WHERE YEAR(f.fecha)='2023' OR EXISTS(
SELECT *
FROM Detalle d INNER JOIN Producto p ON (d.idProducto=p.idProducto)
WHERE f.nroTicket=d.nroTicket AND p.nombreP='prod38'
)

/*Con IN*//*
SELECT f.nroTicket, f.total, f.fecha, f.hora, c.DNI
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
WHERE YEAR(f.fecha)='2023' OR f.nroTicket IN (
SELECT d.nroTicket
FROM Detalle d INNER JOIN Producto p ON (d.idProducto=p.idProducto)
WHERE p.nombreP='prod38'
)*/
