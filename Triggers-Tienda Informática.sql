-- Triggers --
/*Voy a indicar en que momnto voy hacer una acción*/

/*Primero agregué el campo de fecha y hora a la tienda de informática*/
/*El siguiente trigger tiene como intenión agregar la hora en que se realizó el insert de la información*/
/*No comentar en el delimiter */
 /* SON IMPORTANTES ESTOS LOS  ESPACIOS DE LOS DELIMITERS*/

DELIMITER $$ 
CREATE TRIGGER productos_b_i /*El nombre de mi tabla a la que quiero hacer el trigger, la b de before y la i es de insert*/
BEFORE INSERT ON productos
for each row 
begin
set NEW.fecha_hora=
NOW();
end
$$ DELIMITER ;



 -- El siguiente trigger tiene como función evitar que se coloquen números negativos y los redondea a cero --
 DELIMITER $$
CREATE TRIGGER precio_error_insert
BEFORE INSERT ON productos
FOR EACH ROW
BEGIN
IF (NEW.precio < 0) THEN SET
NEW.precio = 0;
END IF;
END$$
DELIMITER ;

-- EJEMPLO DE LOG BORRADO --
/*Primero creamos la tabla donde se almacenarán los datos borrados */
CREATE TABLE registros_delete(
id_reg_del int primary key auto_increment unique,
usuario varchar (50),
fecha_hora_delete datetime
);
select * from registros_delete;

/*Creamos el trigger para almacenar los registros */
DELIMITER //
CREATE TRIGGER registros_delete_b_p
BEFORE DELETE ON productos
FOR EACH ROW
begin
INSERT INTO registros_delete(id_reg_del,usuario,fecha_hora_delete)
VALUES (id_reg_del,CURRENT_USER,NOW());
END
// DELIMITER ;





