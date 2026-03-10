-- Ejercicio 7 --
-- Contar el número total de productos de la tabla productos --
use tienda_informática;
select count(id_código) from productos;


select fabricante.nombre, count(id_Codigo) from fabricante 
left join productos 
on fabricante.id_Codigo=productos.id_código
group by nombre
order by count(id_Codigo) DESC; 


-- 3 --

select fabricante.nombre, max(precio), min(precio), avg(precio)
from fabricante
inner join productos
on fabricante.id_Codigo=productos.id_código
group by nombre;

-- 4 -- 
select fabricante.nombre, max(precio), min(precio), avg(precio), count(*)
from fabricante
inner join productos
on fabricante.id_Codigo=productos.id_código
group by nombre
having avg(precio)>200;

