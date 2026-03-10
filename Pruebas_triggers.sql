USE tienda_informática;

-- Prubas triggers --
insert into productos (nombre,precio,id_Codigo_fabricante) values ('Tarjeta RX6600', 400, 7);
insert into productos (nombre,precio,id_Codigo_fabricante) values ('Memoria 1TB', -100, 5);
SELECT * FROM productos;

DELETE FROM productos where id_código=13;

select * from registros_delete;