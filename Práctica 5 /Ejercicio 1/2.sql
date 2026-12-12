/*
Cliente = (idCliente, nombre, apellido, DNI, telefono, direccion)
Factura = (nroTicket, total, fecha, hora, idCliente (fk))
Detalle = (nroTicket (fk), idProducto (fk), cantidad, preciounitario)
Producto = (idProducto, nombreP, descripcion, precio, stock)

2. Listar nombre, apellido, DNI, teléfono y dirección de clientes que realizaron compras solamente
durante 2024.
*/

SELECT DISTINCT nombre, apellido, DNI, telefono, direccion
FROM Cliente c INNER JOIN Factura f ON (c.idCliente=f.idCliente)
WHERE f.fecha BETWEEN '2024-01-01' AND '2024-12-31'
AND NOT EXISTS(
SELECT *
FROM Factura f1
WHERE c.idCliente=f1.idCliente AND (fecha < '2024-01-01' OR fecha> '2024-12-31')
)
