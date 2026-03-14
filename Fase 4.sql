--Fase 4

--Informe de Asignaciones

-- Selecciona el nombre de la tabla usuarios,el modelo de la tabla equipos y el nombre del tecnico que tiene asignada la reparacion haciendo las debidas asociaciones con Inner Join entre las tablas mediante la validacion de llaves foraneas

SELECT 
    U.Nombre AS Usuario,
    E.Modelo AS ModeloEquipo,
    T.Nombre AS Tecnico
FROM TB_Usuarios U
INNER JOIN TB_Equipos E 
    ON U.UsuarioID = E.UsuarioID
INNER JOIN TB_Reparaciones R 
    ON E.EquipoID = R.EquipoID
INNER JOIN TB_Asignaciones A 
    ON R.ReparacionID = A.ReparacionID
INNER JOIN TB_Tecnicos T 
    ON A.TecnicoID = T.TecnicoID;


--Estadística de Carga de Trabajo
-- Asocia la tabla asignaciones con la tabla de tecnicos mediante el campo ReparacionID y cuenta cuantas reparaciones tiene cada tecnico asignadas,agrupando por el nombre del tecnico
SELECT 
    T.Nombre AS Tecnico,
    COUNT(A.ReparacionID) AS TotalReparaciones
FROM TB_Tecnicos T
INNER JOIN TB_Asignaciones A
    ON T.TecnicoID = A.TecnicoID
GROUP BY T.Nombre;


--Filtro de Seguridad
-- Se asocia la tabla equipos y reparaciones para revisar todas las reparaciones del ultimo mes con el metodo DATEADD y traerlas para un modelo especifico indicado en el WHERE 
SELECT 
    E.Modelo,
    R.FechaSolicitud
FROM TB_Equipos E
INNER JOIN TB_Reparaciones R
    ON E.EquipoID = R.EquipoID
WHERE E.Modelo = 'precicion 1020'
AND R.FechaSolicitud >= DATEADD(MONTH, -1, GETDATE());