/*CONSULTAS INNER JOIN*/

select*from clientes inner join ventas
on ventas.id_cliente=clientes.id_cliente; /*Aqui hago referencia a la tabla que estoy usando y estoy buscando las coincidencias de ambos campos*/
