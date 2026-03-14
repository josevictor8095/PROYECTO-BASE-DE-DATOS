--Fase 2

CREATE DATABASE SistemaReparaciones;-- creacion de la base de datos

USE SistemaReparaciones;


-- Tabla Usuarios

CREATE TABLE TB_Usuarios (                     -- creacion de tabla de Tb_usuarios,con sus tipos de datos,campos oblitarios y llave primaria 
    UsuarioID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(150) NOT NULL,
    CorreoElectronico VARCHAR(150) NOT NULL UNIQUE, -- correo deben ser unicos para evitar duplicacion de datos
    Telefono VARCHAR(20) NULL
);

-- Tabla Técnicos

CREATE TABLE TB_Tecnicos (                    
    TecnicoID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(150) NOT NULL,
    CorreoElectronico VARCHAR(150) NOT NULL UNIQUE,
    Telefono VARCHAR(8) NULL
);

-- Tabla Equipos

CREATE TABLE TB_Equipos (
    EquipoID INT IDENTITY(1,1) PRIMARY KEY,
    TipoEquipo VARCHAR(100) NOT NULL,
    Modelo VARCHAR(100) NOT NULL,
    UsuarioID INT NOT NULL,         -- solo se pueden incluir valores existen en el campo UsuarioID de la tabla usuarios

    CONSTRAINT FK_Equipos_Usuarios -- llave foranea que asocia el campo UsuarioID de la tabla equipo con la tabla usuarios
    FOREIGN KEY (UsuarioID)
    REFERENCES TB_Usuarios(UsuarioID)
);



-- Tabla Reparaciones

CREATE TABLE TB_Reparaciones (
    ReparacionID INT IDENTITY(1,1) PRIMARY KEY,
    EquipoID INT NOT NULL,
    FechaSolicitud DATETIME NOT NULL DEFAULT GETDATE(), -- en el GETDATE obtiene la fecha al día
    Estado VARCHAR(50) NOT NULL,

    CONSTRAINT FK_Reparaciones_Equipos
    FOREIGN KEY (EquipoID)
    REFERENCES TB_Equipos(EquipoID)
);


-- Tabla Detalle Reparación

CREATE TABLE TB_DetalleReparacion (
    DetalleID INT IDENTITY(1,1) PRIMARY KEY,
    ReparacionID INT NOT NULL,
    Descripcion VARCHAR(500) NOT NULL,
    FechaInicio DATETIME NOT NULL,
    FechaFin DATETIME NULL,

    CONSTRAINT FK_Detalle_Reparacion
    FOREIGN KEY (ReparacionID)
    REFERENCES TB_Reparaciones(ReparacionID)
);


-- Tabla Asignaciones

CREATE TABLE TB_Asignaciones (
    AsignacionID INT IDENTITY(1,1) PRIMARY KEY,
    ReparacionID INT NOT NULL,
    TecnicoID INT NOT NULL,
    FechaAsignacion DATETIME NOT NULL DEFAULT GETDATE(),
                                                           -- Incluye dos llaves foraneas una para trabajar con la informacion de reparaciones  y otra para informacion de los tecnicos
    CONSTRAINT FK_Asignaciones_Reparaciones
    FOREIGN KEY (ReparacionID)
    REFERENCES TB_Reparaciones(ReparacionID),

    CONSTRAINT FK_Asignaciones_Tecnicos
    FOREIGN KEY (TecnicoID)
    REFERENCES TB_Tecnicos(TecnicoID)
);