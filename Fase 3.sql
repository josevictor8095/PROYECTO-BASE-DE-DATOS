--Fase 3

--INGRESO DE DATOS A LA TABLA TB_Usuarios

INSERT INTO TB_Usuarios 
(Nombre, CorreoElectronico, Telefono)
VALUES 
('Jose Victor','v@msj.go.cr','25270000');

INSERT INTO TB_Usuarios 
(Nombre, CorreoElectronico, Telefono)
VALUES 
('Daniel','D@msj.go.cr','25270000');

INSERT INTO TB_Usuarios 
(Nombre, CorreoElectronico, Telefono)
VALUES 
('Josvy','j@msj.go.cr','25270000');

INSERT INTO TB_Usuarios 
(Nombre, CorreoElectronico, Telefono)
VALUES 
('Estiben','e@msj.go.cr','25270000');

INSERT INTO TB_Usuarios 
(Nombre, CorreoElectronico, Telefono)
VALUES 
('Steven','t@msj.go.cr','25270000');


--INGRESO DE DATOS A LA TABLA TB_Tecnicos

INSERT INTO TB_Tecnicos 
(Nombre, CorreoElectronico, Telefono)
VALUES
('Tecnico1','tec1@empresa.com','88888888');

INSERT INTO TB_Tecnicos 
(Nombre, CorreoElectronico, Telefono)
VALUES
('Tecnico2','tec2@empresa.com','88888888');

INSERT INTO TB_Tecnicos 
(Nombre, CorreoElectronico, Telefono)
VALUES
('Tecnico3','tec3@empresa.com','88888888');

INSERT INTO TB_Tecnicos 
(Nombre, CorreoElectronico, Telefono)
VALUES
('Tecnico4','tec4@empresa.com','88888888');

INSERT INTO TB_Tecnicos 
(Nombre, CorreoElectronico, Telefono)
VALUES
('Tecnico5','tec5@empresa.com','88888888');

--INGRESO DE DATOS A LA TABLA TB_Equipos

INSERT INTO TB_Equipos 
(TipoEquipo, Modelo, UsuarioID)
VALUES
('Laptop','precicion 1020',1);


INSERT INTO TB_Equipos 
(TipoEquipo, Modelo, UsuarioID)
VALUES
('Impresora','Epson l395',1);


INSERT INTO TB_Equipos 
(TipoEquipo, Modelo, UsuarioID)
VALUES
('Disco Duro','Sdd500',1);


INSERT INTO TB_Equipos 
(TipoEquipo, Modelo, UsuarioID)
VALUES
('Monitor','Samsung t205',1);


INSERT INTO TB_Equipos 
(TipoEquipo, Modelo, UsuarioID)
VALUES
('Mouse','Nulea110',1);

--INGRESO DE DATOS A LA TABLA TB_Reparaciones

INSERT INTO TB_Reparaciones 
(EquipoID, FechaSolicitud, Estado) --Aquí también podría crear otra tabla para estados
VALUES
(1,'2026-03-01','Pendiente');

INSERT INTO TB_Reparaciones 
(EquipoID, FechaSolicitud, Estado) 
VALUES
(1,'2026-03-01','Pendiente');

INSERT INTO TB_Reparaciones 
(EquipoID, FechaSolicitud, Estado) 
VALUES
(1,'2026-03-01','Pendiente');

INSERT INTO TB_Reparaciones 
(EquipoID, FechaSolicitud, Estado) 
VALUES
(1,'2026-03-01','Pendiente');

INSERT INTO TB_Reparaciones 
(EquipoID, FechaSolicitud, Estado) 
VALUES
(1,'2026-03-01','Pendiente');

--INGRESO DE DATOS A LA TABLA TB_DetalleReparacion

INSERT INTO TB_DetalleReparacion 
(ReparacionID, Descripcion, FechaInicio, FechaFin)
VALUES
(1,'No enciende el equipo','2026-03-01',NULL);

INSERT INTO TB_DetalleReparacion 
(ReparacionID, Descripcion, FechaInicio, FechaFin)
VALUES
(1,'No enciende el equipo','2026-03-01',NULL);

INSERT INTO TB_DetalleReparacion 
(ReparacionID, Descripcion, FechaInicio, FechaFin)
VALUES
(1,'No enciende el equipo','2026-03-01',NULL);

INSERT INTO TB_DetalleReparacion 
(ReparacionID, Descripcion, FechaInicio, FechaFin)
VALUES
(1,'No enciende el equipo','2026-03-01',NULL);

INSERT INTO TB_DetalleReparacion 
(ReparacionID, Descripcion, FechaInicio, FechaFin)
VALUES
(1,'No enciende el equipo','2026-03-01',NULL);

--INGRESO DE DATOS A LA TABLA TB_Asignaciones


INSERT INTO TB_Asignaciones 
(ReparacionID, TecnicoID, FechaAsignacion)
VALUES
(1,1,'2026-03-01');

INSERT INTO TB_Asignaciones 
(ReparacionID, TecnicoID, FechaAsignacion)
VALUES
(1,1,'2026-03-01');

INSERT INTO TB_Asignaciones 
(ReparacionID, TecnicoID, FechaAsignacion)
VALUES
(1,1,'2026-03-01');

INSERT INTO TB_Asignaciones 
(ReparacionID, TecnicoID, FechaAsignacion)
VALUES
(1,1,'2026-03-01');

INSERT INTO TB_Asignaciones 
(ReparacionID, TecnicoID, FechaAsignacion)
VALUES
(1,1,'2026-03-01');


--PROCEDIMIENTOS

--CReacion de procedimiento almacenado sp_RegistrarReparacion

CREATE PROCEDURE sp_RegistrarReparacion
--Parametros de ingreso
    @EquipoID INT,                      
    @FechaSolicitud DATETIME
AS
BEGIN
-- Ingresa una nueva fila con los valoares de los parametros  a la tabla reparacion
    INSERT INTO TB_Reparaciones (EquipoID, FechaSolicitud, Estado) 
    VALUES (@EquipoID, @FechaSolicitud, 'Pendiente');

END

--CReacion de procedimiento almacenado sp_AsignarTecnico

CREATE PROCEDURE sp_AsignarTecnico
--Parametros de ingreso
    @ReparacionID INT,
    @TecnicoID INT
AS
BEGIN

    IF NOT EXISTS (SELECT 1 FROM TB_Reparaciones WHERE ReparacionID = @ReparacionID) --Valida que el valor @ReparacionID exista dentro de TB_Reparaciones
    BEGIN
        PRINT 'La reparación no existe';
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM TB_Tecnicos WHERE TecnicoID = @TecnicoID) --Valida que el valor @TecnicoID exista dentro de la tabla TB_Tecnicos
    BEGIN
        PRINT 'El técnico no existe';
        RETURN;
    END
    -- Agrega una nueva fila con los valores de los parametros asociando una reparacion a un tecnico
    INSERT INTO TB_Asignaciones 
	(ReparacionID, TecnicoID, FechaAsignacion)
    VALUES 
	(@ReparacionID, @TecnicoID, GETDATE()); -- El "GETDATE" obtiene la fecha del dia.

END




--Ejecucion del procedimiento 

EXEC sp_AsignarTecnico 
    @ReparacionID = 1,
    @TecnicoID = 1;


--Creacion de Trigger 

CREATE TRIGGER trg_FinalizarReparacion
-- cada vez se  hara una actualizacion en esta tabla
ON TB_DetalleReparacion
AFTER UPDATE
AS
BEGIN
-- Se asocia la tabla de reparaciones con la tabla de detalle de reparacion por medio del ReparacionID cuando sea el mismo en ambas cambia automaticamente el estado de la reparacion de pendiente a completado
    UPDATE R
    SET Estado = 'Completado' 
    FROM TB_Reparaciones R
    INNER JOIN inserted DR
        ON R.ReparacionID = DR.ReparacionID
    WHERE DR.FechaFin IS NOT NULL
    AND R.Estado = 'Pendiente';

END

--Prueba haciendo update para validar el Trigger
UPDATE TB_DetalleReparacion
SET FechaFin = GETDATE() -- Se puede indicar la fecha manualmente
WHERE DetalleID = 1;
