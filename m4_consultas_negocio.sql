
--**********************************************
--EJERCICIO Pre-entrega: Consultas SQL de negocio
-- VERONICA TORRES
--13-10-2026
--**********************************************

USE Ventas_Tech_DB;
SELECT * FROM VENTAS;

--Consulta 1 — Resumen ejecutivo mensual: Total facturado, cantidad de pedidos y ticket promedio, agrupados por mes.

SELECT 
SUM(PRECIO_UNITARIO*CANTIDAD) AS TOTAL_FACTURADO,
COUNT(CANTIDAD) AS CANTIDAD_DE_PEDIDOS,
AVG(PRECIO_UNITARIO*CANTIDAD) AS TICKET_PROMEDIO,
MONTH(FECHA_VENTA) AS MES
FROM VENTAS 
GROUP BY MONTH(FECHA_VENTA);


--Consulta 2 — Ranking de productos Top 5 de id_producto por total facturado, mostrando las unidades vendidas (SUM(cantidad)) y el total generado. 
--Usá GROUP BY id_producto, ORDER BY y TOP 5.

SELECT TOP 5
ID_PRODUCTO,
SUM(PRECIO_UNITARIO*CANTIDAD) AS TOTAL_FACTURADO,
SUM(CANTIDAD) AS CANTIDADES_VENDIDAS
FROM VENTAS
GROUP BY ID_PRODUCTO
ORDER BY TOTAL_FACTURADO DESC;

--Consulta 3 — Clientes recurrentes id_cliente que hayan realizado más de un pedido, 
--mostrando la cantidad de pedidos y el total gastado. Usá GROUP BY id_cliente y HAVING COUNT(*) > 1

SELECT
ID_CLIENTE,
SUM(PRECIO_UNITARIO*CANTIDAD) AS TOTAL_GASTADO,
COUNT(ID_VENTA) AS CANTIDAD_PEDIDOS
FROM VENTAS
GROUP BY ID_CLIENTE
HAVING COUNT(ID_VENTA)>1
ORDER BY SUM(PRECIO_UNITARIO*CANTIDAD) DESC

--Consulta 4 — Meses por encima/por debajo del promedio Total facturado por mes, 
--con una columna adicional que etiquete con CASE WHEN si ese mes quedó 'Por encima' o 'Por debajo' del promedio mensual general.

SELECT 
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    CASE 
        WHEN SUM(cantidad * precio_unitario) >= (

SELECT AVG (TOTAL_MES)
FROM( 
SELECT SUM(cantidad * precio_unitario) AS total_mes 
FROM VENTAS
GROUP BY MONTH(fecha_venta)) AS SUB)
THEN 'Por encima' ELSE 'Por debajo'
    END AS comparativa_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

--Bloque de cierre Al final del archivo agregá un bloque de comentarios -- con 3 hallazgos concretos que encontraste al revisar los resultados.

-- Hay 10 pedidos en el mes de marzo, no hay ventas en otros meses, el total facturado es 6444 y el ticket promedio es de 644,40
--El producto 1 concentra la mayor facturación pero el 2 es el que tiene mayores cantidades vendidas.
--No hay clientes con mayor cantidad de pedidos, todos tienen la misma cantidad en el mes aunque el cliente 1 y 5 concentran el % mayor de facturación.
--Al ser un unico mes la consulta 4 no nos brinda información util hasta el momento.
