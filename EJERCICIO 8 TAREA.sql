-- EJERCICIO 8 DISPARADORES--
CREATE TABLE ALUMNOS(
id INT primary key auto_increment unique,
nombre varchar (100),
apellido1 varchar (50),
apellido2 varchar (50),
nota float
);
select * from ALUMNOS;

DELIMITER $$
CREATE TRIGGER trigger_check_nota_before_insert
BEFORE INSERT ON ALUMNOS
FOR EACH ROW
BEGIN 
IF (new.nota < 0) THEN SET
new.nota = 0;
end if;
IF (NEW.nota > 10) THEN SET
new.nota = 10;
end if;
end$$
DELIMITER ;