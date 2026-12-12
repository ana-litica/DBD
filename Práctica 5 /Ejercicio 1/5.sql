/*
Cliente = (idCliente, nombre, apellido, DNI, telefono, direccion)
Factura = (nroTicket, total, fecha, hora, idCliente (fk))
Detalle = (nroTicket (fk), idProducto (fk), cantidad, preciounitario)
Producto = (idProducto, nombreP, descripcion, precio, stock)

5. Listar para cada producto nombre, descripción, precio y cuantas veces fue vendido. Tenga en
cuenta que puede no haberse vendido nunca el producto.
*/

SELECT nombreP, descripcion, precio, COUNT(d.idProducto) AS vendidos
FROM Producto p LEFT JOIN Detalle d ON (p.idProducto=d.idProducto)
GROUP BY p.idProducto, nombreP, descripcion, precio
