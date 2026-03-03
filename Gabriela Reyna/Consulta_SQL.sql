/*Consultas SQL*/
select * from Cliente;

/*Si solo quiero ver la direcccion del cliente*/
select direccion_de_envio from Cliente;
select saldo, descuento from Cliente; /*Si solo quiero ver dos columnas */

/*Eliminar base de datos*/
drop database tienda_informatica;
