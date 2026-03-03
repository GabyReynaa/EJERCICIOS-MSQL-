/*Creacion base de datos*/
create database Sistema_ventas;
use Sistema_ventas;
create table Proveedor ( 
id_proveedor int primary key auto_increment not null,
nombre varchar(40),
direccion varchar(40),
telefono varchar(10),
pagina_web varchar (30)
);
select * from Proveedor;

create table Categoria(
id_catrgoria int primary key auto_increment not null,
nombre varchar (40),
descripcion varchar (100)
);

select * from Categoria;

create table Clientes(
id_cliente int primary key auto_increment not null,
nombre varchar (40),
descripcion varchar (60),
telefono varchar (10)
);

select * from Clientes;
show tables;

/*Tabla con llave foranea*/
create table Ventas(
id_ventas int primary key auto_increment not null,
 fecha datetime,
descuento tinyint,
monto_final double,
id_cliente_fk int,
foreign key (id_cliente_fk) references Clientes(id_cliente)
);

select * from Ventas;

/*Tabla con más de una llave foranea*/
create table Producto (
id_producto int primary key auto_increment not null,
nombre varchar(40),
precio_actual float,
stock smallint,
id_proveedor_fk int,
foreign key (id_proveedor_fk) references Proveedor (id_proveedor),
id_catrgoria_fk int,
foreign key (id_catrgoria_fk) references Categoria (id_catrgoria),
id_ventas_fk int,
foreign key (id_ventas_fk) references Ventas (id_ventas)

);

select * from Producto