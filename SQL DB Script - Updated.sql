CREATE DATABASE CASHIERQUEUE;
GO

USE CASHIERQUEUE;
GO

CREATE TABLE ROL (
	idRol INT IDENTITY PRIMARY KEY NOT NULL,
	nombre VARCHAR(20) NOT NULL
);
GO

INSERT INTO ROL (nombre) VALUES ('ADMINISTRADOR');
INSERT INTO ROL (nombre) VALUES ('USUARIO');
GO

CREATE TABLE SECCION (
	idSeccion INT IDENTITY PRIMARY KEY NOT NULL,
	nSeccion INT NOT NULL,
	nombre VARCHAR(20) NULL
);
GO

INSERT INTO SECCION (nSeccion) VALUES (0);
GO

INSERT INTO SECCION (nSeccion, nombre) VALUES (1, 'Poker Room');
INSERT INTO SECCION (nSeccion, nombre) VALUES (2, 'Nucleo 1');
INSERT INTO SECCION (nSeccion, nombre) VALUES (3, 'Nucleo 2');
INSERT INTO SECCION (nSeccion, nombre) VALUES (4, 'Nucleo 3');
GO

CREATE TABLE CAJAS (
	idCaja INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	nCaja INT NOT NULL,
	seccion INT NOT NULL,
	isLogged BIT NOT NULL,
	Disponible BIT NOT NULL,
	FOREIGN KEY (seccion) REFERENCES SECCION(idSeccion)
);
GO

-- Agregar sección 5 que falta
INSERT INTO SECCION (nSeccion, nombre) VALUES (5, 'Nucleo 4');
GO

-- Insertar cajas con estado inicial ocupado (Disponible = 0)
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (1, 0, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (1, 0, 0, 0);

INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (2, 1, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (2, 2, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (2, 3, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (2, 4, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (2, 5, 0, 0);

INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (3, 1, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (3, 2, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (3, 3, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (3, 4, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (3, 5, 0, 0);

INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (4, 1, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (4, 2, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (4, 3, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (4, 4, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (4, 5, 0, 0);

INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (5, 1, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (5, 2, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (5, 3, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (5, 4, 0, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged, Disponible) VALUES (5, 5, 0, 0);
GO

CREATE TABLE USUARIO (
	idUsuario INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	nombre VARCHAR(20) NOT NULL,
	apellido VARCHAR(20) NOT NULL,
	usuario VARCHAR(20) UNIQUE NOT NULL,
	passwordHash VARCHAR(64) NULL,
	rol INT NOT NULL,
	caja INT NOT NULL,
	FOREIGN KEY (rol) REFERENCES ROL(idRol),
	FOREIGN KEY (caja) REFERENCES CAJAS(idCaja)
);
GO

CREATE TABLE SESIONLOG (
	idLog INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	idUsuario INT FOREIGN KEY REFERENCES USUARIO(idUsuario),
	idCaja INT FOREIGN KEY REFERENCES CAJAS(idCaja),
	fechaLog DATETIME NOT NULL
);
GO

INSERT INTO USUARIO (nombre, apellido, usuario, passwordHash, rol, caja) VALUES ('admin', '#0', 'admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 1, 1);
INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('soporte', '1', '01', NULL, 2, 3);
GO

-- Actualizar todas las cajas existentes para que figuren como ocupadas (Disponible = 0)
UPDATE CAJAS 
SET Disponible = 0;
GO

-- Crear tabla para logs de cambios de estado de cajas
CREATE TABLE CAJA_ESTADO_LOG (
    idLog INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
    idCaja INT NOT NULL,
    idUsuario INT NULL, -- Puede ser NULL si el cambio es automático
    estadoAnterior BIT NOT NULL, -- 0 = Ocupado, 1 = Disponible
    estadoNuevo BIT NOT NULL,    -- 0 = Ocupado, 1 = Disponible
    tipoEvento VARCHAR(20) NOT NULL, -- 'MANUAL', 'LOGIN', 'LOGOUT', 'AUTOMATICO'
    fechaLog DATETIME NOT NULL DEFAULT GETDATE(),
    observaciones VARCHAR(100) NULL,
    FOREIGN KEY (idCaja) REFERENCES CAJAS(idCaja),
    FOREIGN KEY (idUsuario) REFERENCES USUARIO(idUsuario)
);
GO

-- Insertar logs iniciales para el estado actual de las cajas
INSERT INTO CAJA_ESTADO_LOG (idCaja, estadoAnterior, estadoNuevo, tipoEvento, observaciones)
SELECT idCaja, 1, 0, 'AUTOMATICO', 'Estado inicial - todas las cajas marcadas como ocupadas'
FROM CAJAS;
GO