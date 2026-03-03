/*Creacion de la base de datos con SQL utilizando sus comandos DDL */

create database Articulos_encargos;
use Articulos_encargos;
/*Creacion de la primera tabla con sus atributos*/
create table Cliente (
id_numero_cliente int primary key auto_increment,
saldo float,
limite_cliente float,
direccion varchar (50),
descuento int,
direccion_de_envio varchar (50)
);
select * from Cliente;



create table Fabrica(
id_numero_de_fabrica int primary key auto_increment not null,
num_art_prov tinyint,
telefono_contacto varchar (10)
);
select * from Fabrica;


create table Articulo(
id_numero_de_articulo int primary key auto_increment not null,
stock tinyint,
descripcion varchar (100),
id_numero_de_fabrica_fk int,
foreign key (id_numero_de_fabrica_fk) references Fabrica (id_numero_de_fabrica)
);
select * from Articulo;

create table Pedido(
id_pedido int primary key auto_increment not null,
cantidad double,
fecha_de_envio varchar (20),
direccion_de_envio varchar (50),
id_numero_cliente_fk int,
foreign key (id_numero_cliente_fk) references Cliente (id_numero_cliente),
id_numero_de_articulo_fk int,
foreign key (id_numero_de_articulo_fk)references Articulo (id_numero_de_articulo)
);
select *from Pedido;
show tables;

