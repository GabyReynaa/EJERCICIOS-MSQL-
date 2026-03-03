/*Clausulas like*/

SELECT * FROM clientes WHERE nombre LIKE 'M%'; /*Le pedimos con este like que busque los nombres que inicien con M*/
SELECT * FROM clientes WHERE nombre LIKE '%s'; /*Le pedimos con este like que busque los nombres que finalicen con s*/
SELECT * FROM clientes WHERE nombre LIKE '%Juan%'; /*Le pedimos con este like que busque Juan*/
SELECT * FROM clientes WHERE nombre LIKE '%_a__%'; /*Le pedimos nombres de 4 letras que el segundo carácter sea a*/

SELECT * FROM productos WHERE nombre LIKE 'J%' OR nombre LIKE 'A%'; /*Le pedimos con este like que busque los nombres que inicien con J o con A*/
SELECT * FROM clientes WHERE nombre LIKE 'J%' AND ciudad LIKE 'C%'; /*Le pedimos con este like que busque los nombres de clientes que inicien con J y los clientes que inicien con C*/
SELECT * FROM clientes WHERE nombre LIKE 'J%' AND ciudad LIKE 'G%'; /*Le pedimos con este like que busque los nombres de clientes que inicien con J y ciudad G */
SELECT * FROM clientes WHERE nombre LIKE '%López%'; /*Si quiero busar sólo por el apellido López */
SELECT * FROM clientes WHERE nombre NOT LIKE '%e%' ; /*Le pedimos clientes que no lleven nombres y apellidos la letra e, para eso sirve el NOT LIKE*/

/*Group by o agrupación*/
SELECT COUNT(id_producto), precio FROM productos GROUP BY precio;/*Si tengo productos que cuestan 1500 me va a contar todos esos productos y me va a mostrar el precio*/
SELECT precio, COUNT(id_producto)  FROM productos GROUP BY precio;/*Si quiero agruparlos por precio*/
SELECT nombre, COUNT(id_producto)  FROM productos GROUP BY nombre;/*Si quiero agruparlos por nombre de producto*/
/*ORDER BY*/
SELECT COUNT(id_producto), precio FROM productos GROUP BY precio order by precio desc;/*Si quiero agruparlos por el precio de manera descendente*/
SELECT COUNT(id_producto), precio FROM productos GROUP BY precio order by precio asc;/*Si quiero agruparlos por el precio de manera ascendente*/

/*HAVING*/
SELECT COUNT(id_producto), precio FROM productos GROUP BY precio HAVING COUNT(id_producto) >3;/*Si quiero agruparlos que me muestre los productos que son mayores a 3*/
SELECT COUNT(id_producto), nombre FROM productos GROUP BY nombre HAVING COUNT(id_producto) = 3;/*Si quiero agruparlos que me muestre los productos que son mayores a 3*/







