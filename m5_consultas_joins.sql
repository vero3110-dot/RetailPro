--VERÓNICA TORRES- PRE- ENTREGA 5
--------------------------------------------------------------------------------------------------------------------------------------------------------
--Pre-entrega: Consultas con JOINs para el proyecto

--Título: Cruzando tablas para enriquecer el análisis

--Descripción: Las consultas de M4 trabajaban sobre tablas individuales. Ahora vas a cruzarlas para obtener la vista enriquecida que necesita Power BI: ventas con nombre de cliente, nombre de producto, categoría y región en una sola consulta. Esta vista es la materia prima del dashboard que vas a construir en M7.

--Contexto:El equipo de análisis de RetailPro necesita una vista única que cruce toda la información del negocio. Además, el área de CRM quiere saber qué clientes nunca compraron y el área de producto quiere identificar qué artículos del catálogo no tienen movimiento. Tu tarea es responder las tres preguntas con JOINs.
----------------------------------------------------------------------------------------------------------------------------------------------------------

--Consulta 1 — Vista base del proyecto (INNER JOIN)

--Trabajás sobre el esquema que creaste en el Checkpoint del Módulo 3. Combiná con INNER JOIN tu tabla de ventas con las tablas descriptivas que hayas modelado (clientes, productos y cualquier otra dimensión de tu caso de negocio) para obtener en una sola fila, como mínimo: fecha, identificación del cliente, descripción del producto, cantidad, precio unitario y total de venta.
--Sumá además las columnas descriptivas que existan en tu propio esquema (por ejemplo segmento de cliente, categoría de producto o región, si las modelaste). No es necesario que estén todas: la consulta se evalúa sobre las tablas que vos diseñaste, no sobre una lista fija.

--Si tu esquema no tiene ninguna dimensión geográfica ni de segmentación, agregala ahora al script del Módulo 3 con dos o tres registros de ejemplo. Esta consulta va a ser la fuente de datos principal en Power BI, así que conviene que tenga al menos una columna para agrupar y una para filtrar.


--Consulta 2 — Clientes sin ventas (LEFT JOIN) 
--Identificá clientes registrados que aún no han realizado ninguna compra. Mostrá su nombre, email y fecha de registro. Usá WHERE ... IS NULL para aislar los casos.

--Consulta 3 — Productos sin ventas (LEFT JOIN) Identificá productos del catálogo que no tienen ninguna venta registrada. Mostrá nombre del producto, categoría y precio. Usá WHERE ... IS NULL

--Consulta 4 — Consolidado por canal (UNION ALL)

--Importante: la columna canal no se consulta, se crea. No busques ese dato en tus tablas — lo generás vos dentro de cada SELECT como valor literal. Ese es el punto de este ejercicio.

--Escribí dos SELECT sobre tus ventas, separados por el criterio que corresponda a tu caso (por ejemplo, ventas de dos períodos, dos sucursales o dos orígenes distintos), y agregá en cada uno una columna de texto fija que identifique el origen. Unilos con UNION ALL y agrupá ese resultado por origen para obtener el total de cada uno.

La estructura es esta:

--sql


--SELECT canal, SUM(total) AS total_canal
--FROM (
  --  SELECT fecha_venta, cantidad * precio_unitario AS total, 'Online' AS canal
    --FROM ventas WHERE ...
    --UNION ALL
    --SELECT fecha_venta, cantidad * precio_unitario AS total, 'Presencial' AS canal
    --FROM ventas WHERE ...
--) AS consolidado
--GROUP BY canal;
--Las dos consultas tienen que devolver la misma cantidad de columnas, en el mismo orden y con tipos compatibles. Usamos UNION ALL y no UNION porque no queremos que se eliminen filas repetidas: cada venta debe contarse una sola vez, aunque coincida con otra en todos sus valores.

--Organización del archivo

-Antes de cada consulta, escribí un comentario que la identifique y diga para qué sirve. Debajo de cada consulta, sumá un comentario 
-- Hallazgo: de 1 o 2 líneas que lea el resultado en términos del negocio. No se trata de explicar qué hace la consulta, sino de decir qué te muestra el resultado: por ejemplo, cuántos clientes nunca compraron o qué canal vende más.


--CONSULTA 1: UNIR TABLA DE HECHOS CON TABLA DE DIMENSIONES


SELECT V.*,C.*,K.* from ventas AS V INNER JOIN productos P ON V.id_PRODUCTO=P.id_producto
-- JOIN DE LA TABLA VENTAS CON LA TABLA PRODUCTOS

INNER JOIN clientes C ON V.id_cliente=c.id_cliente
-- JOIN DE LA TABLA VENTAS CON LA TABLA CLIENTES

INNER JOIN categorias k ON P.id_CATEGORIA=k.id_categoria
-- JOIN DE LA TABLA PRODUCTOS CON LA TABLA CATEGORIA

--La consulta relaciona la tabla de hechos con las tablas de atributos


--CONSULTA2: CLIENTES SIN VENTAS
SELECT c.ID_CLIENTE, c.fecha_registro, c.nombre FROM clientes c LEFT JOIN VENTAS v ON c.id_cliente=v.id_cliente where v.id_cliente is null

--la consulta no arroja ningun cliente de la tabla clientes sin ventas.



--CONSULTA3:    PRODUCTOS SIN VENTAS
SELECT p.ID_producto, p.id_categoria ,p.precio, p.nombre_producto, k.nombre_CATEGORIA FROM productos p 
LEFT JOIN VENTAS v ON p.id_producto=v.id_producto 
LEFT JOIN categorias K ON P.ID_CATEGORIA=k.id_categoria 
where v.id_producto is null

--la consulta no arroja ningun producto de la tabla productos sin ventas.

select * from ventas



--CONSULTA 4 UNION ALL-
-- Consulta 1 MINORISTA
select V.*, 'MINORISTA' AS CANAL FROM ventas V
WHERE id_cliente=1 OR id_cliente=2
  UNION ALL
select V.*, 'MAYORISTA' AS CANAL FROM ventas V
WHERE id_cliente=3 OR id_cliente=4 OR id_cliente=5
 
 --La tabla muestra ahora las ventas con dato de canal por linea.