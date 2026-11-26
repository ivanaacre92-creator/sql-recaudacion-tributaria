--Trabajo Final Curso SQL 2026
-- ACRE, IVANA NOELIA
CREATE DATABASE TrabajoFinal_UNC;
GO

USE TrabajoFinal_UNC;
GO

--Consulta 1. Mostrar razón social y actividad de los contribuyentes del departamento Capital.
SELECT
Razon_Social,
Actividad
FROM dbo.contribuyentes
WHERE Departamento = 'Capital';

--Consulta 2. Mostrar los contribuyentes que sean personas jurídicas y estén en Las Heras o en Maipu, ordenados por razón social.
SELECT
ID_Contribuyente,
Razon_Social,
Departamento
FROM dbo.contribuyentes
WHERE Tipo_Persona = 'Juridica' AND (Departamento = 'Las Heras' OR Departamento = 'Maipu')
ORDER BY Razon_Social;

--Consulta 3. Mostrar los 5 pagos de mayor monto.
SELECT TOP (5)
ID_Pago,
Monto
FROM dbo.pagos
ORDER BY Monto DESC;

--Consulta 4. Mostrar los contribuyentes cuya razón social termina en “S.A.”.
SELECT
ID_Contribuyente,
Razon_Social,
Tipo_Persona
FROM dbo.contribuyentes
WHERE Razon_Social LIKE '%S.A.';

--Consulta 5. Cantidad de contribuyentes por departamento.
SELECT
Departamento,
COUNT (*) AS Cantidad_de_Contribuyentes
FROM dbo.contribuyentes
GROUP BY Departamento;

--Consulta 6. Monto total, promedio, mínimo y máximo de todos los pagos.
SELECT
SUM(Monto) AS Monto_Total,
AVG(Monto) AS Monto_Promedio,
MIN(Monto) AS Monto_Minimo,
MAX(Monto) AS Monto_Maximo
FROM dbo.pagos;

--Consulta 7. Departamentos que tengan más de 4 contribuyentes.
SELECT
Departamento,
COUNT(*) AS Cantidad_de_Contribuyentes
FROM dbo.contribuyentes
GROUP BY Departamento
HAVING COUNT(*) > 4;

--Consulta 8. Total recaudado por impuesto (con el nombre del impuesto), solo de pagos en estado Pagado, de mayor a menor.
SELECT
I.Nombre_Impuesto,
SUM(P.Monto) AS Total_Recaudado
FROM dbo.pagos AS P
INNER JOIN dbo.impuestos AS I
ON P.ID_Impuesto = I.ID_Impuesto
WHERE P.Estado = 'Pagado'
GROUP BY I.Nombre_Impuesto
ORDER BY Total_Recaudado DESC;

--Consulta 9. Contribuyentes que nunca realizaron ningún pago.
SELECT
C.ID_Contribuyente,
C.Razon_Social
FROM dbo.contribuyentes AS C
LEFT JOIN dbo.pagos AS P
ON C.ID_Contribuyente = P.ID_Contribuyente
WHERE P.ID_Pago IS NULL;

--Consulta 10. Razón social, nombre del impuesto, período y monto de los pagos vencidos.
SELECT
C.Razon_Social,
I.Nombre_Impuesto,
P.Periodo,
P.Monto
FROM dbo.pagos AS P
INNER JOIN dbo.contribuyentes AS C
ON P.ID_Contribuyente = C.ID_Contribuyente
INNER JOIN dbo.impuestos AS I
ON P.ID_Impuesto = I.ID_Impuesto
WHERE P.Estado = 'Vencido';

