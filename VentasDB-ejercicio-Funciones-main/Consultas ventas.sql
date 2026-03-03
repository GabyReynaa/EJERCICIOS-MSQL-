select * from clientes;
select * from productos;
select * from ventas;

select sum(precio)
as 'total de precio de los productos'
from productos;

select avg (precio)
as 'promedio de los precios'
from productos;


select count(precio)
as 'el número de productos'
from productos;

select max(precio)
as 'el precio más alto es'
from productos;

select min(precio)
as 'el precio más bajo'
from productos;

select ucase(nombre)
from clientes;

select lcase(nombre)
from clientes;

select length(nombre) from productos; /*Solo si quiero saber una longitud de caracteres*/

select nombre, length(nombre) as 'Cantidad de caráctres del nombre'
from productos; /*Si quiero consultar el dato y su longitud de caráteres*/

select ucase(nombre) as 'Nombre cliente', 
length(nombre) as 'Cantidad de caráctres del nombre'
from clientes; /*Si quiero poner en mayusculas los nombres y ver los caractéres*/

select ucase(nombre) as 'Nombre cliente',
length(nombre) as 'Cantidad de caráctres del nombre',
now() as 'fecha y hora de consulta' 
from clientes; /*Si quiero ver la fecha y hora de la consulta*/

select nombre,precio from productos; /*Solo el nombre y precio*/

select nombre,precio from productos
where precio<(select avg(precio) from productos); /*aqui me muestra el menor promedio del precio de los productos*/

select nombre,precio from productos
where precio>(select avg(precio) from productos); /*aqui me muestra el mayor promedio del precio de los productos*/

 /*Tabla de  productos distitos*/
 select count(distinct nombre) from productos; /*numero de productos distintos*/
 
 select count(distinct clientes.nombre) from clientes; /*numero de clientes distintos*/
 
  select count(distinct clientes.ciudad) as 'numero de ciudades distintas de los clientes' from clientes; /*numero de ciudades distintas*/
  
  
  select *, nombre from clientes;/*aqui estoy consultando todas los encabezados de las columnas , más el nombre*/
  
  select ciudad, id_cliente, nombre from clientes; /*Aquí estoy consultando que columnas quiero ver*/
  
  select nombre, ciudad from clientes
  where ciudad='CDMX'; /*Pido que me diga el nombre y la ciudad de los clientes de la CDMX*/
  
  select nombre from clientes
  where id_cliente=10;/*Aqui especificamos que quiero ver el ID del cliente número 10, el id es el identificador único*/
  
  /*Recordar que siempre debemos de utilizar use, cuando abrimos nuevamente nuestra base de datos*/
  select max(precio), min(precio), sum(precio) from productos;
  
   select concat('$', max(precio)) as 'Precio Máximo' ,
   concat('$', min(precio)) as 'Precio Mínimo',
   concat('$', sum(precio)) as 'Precio Mínimo'
   

   from productos;/*Para agregar el signo de precio debemos de poner el concat o concatenar*/

  
  


