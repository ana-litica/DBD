/*
Cliente = (idCliente, nombre, apellido, DNI, telefono, direccion)
Factura = (nroTicket, total, fecha, hora, idCliente (fk))
Detalle = (nroTicket (fk), idProducto (fk), cantidad, preciounitario)
Producto = (idProducto, nombreP, descripcion, precio, stock)

3. Listar nombre, descripción, precio y stock de productos vendidos al cliente con DNI 45789456,
pero que no fueron vendidos a clientes de apellido ‘Garcia’.
*/

SELECT nombreP, descripcion, precio, stock
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
INNER JOIN Detalle d ON (f.nroTicket=d.nroTicket)
INNER JOIN Producto p ON (d.idProducto=p.idProducto)
WHERE DNI=45789456 AND NOT EXISTS (
SELECT *
FROM Cliente c2 INNER JOIN Factura f2 ON (c2.idCliente=f2.idCliente)
INNER JOIN Detalle d2 ON (f2.nroTicket=d2.nroTicket)
WHERE d2.idProducto=p.idProducto AND c2.apellido LIKE 'Garcia'
)
