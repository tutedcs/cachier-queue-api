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

INSERT INTO SECCION (nSeccion) VALUES (0);  -- Esta es la seccion para la "Caja" para los administradores y los usuarios deslogeados, tendria el idSeccion 1
GO

INSERT INTO SECCION (nSeccion, nombre) VALUES (1, 'Poker Room'); -- Seccion 1 o Poker Room
INSERT INTO SECCION (nSeccion, nombre) VALUES (2, 'Nucleo 1'); -- Seccion 2 o Nucleo 1
INSERT INTO SECCION (nSeccion, nombre) VALUES (3, 'Nucleo 2'); -- Seccion 3 o Nucleo 2
INSERT INTO SECCION (nSeccion, nombre) VALUES (4, 'Nucleo 3'); -- Seccion 4 o Nucleo 3
GO

CREATE TABLE CAJAS (
	idCaja INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	nCaja INT NOT NULL,
	seccion INT NOT NULL,
	isLogged BIT NOT NULL,
	FOREIGN KEY (seccion) REFERENCES SECCION(idSeccion)
);
GO

INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (1, 0, 0); -- Esta es la "Caja" para los administradores, tendria el idCaja 1
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (1, 0, 0); -- Esta es la "Caja" para los usuarios deslogeados, tendria el idCaja 2

-- Seccion 1 o Poker Room
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (2, 1, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (2, 2, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (2, 3, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (2, 4, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (2, 5, 0);

-- Seccion 2 o Nucleo 1
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (3, 1, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (3, 2, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (3, 3, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (3, 4, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (3, 5, 0);

-- Seccion 3 o Nucleo 2
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (4, 1, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (4, 2, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (4, 3, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (4, 4, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (4, 5, 0);

-- Seccion 4 o Nucleo 3
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (5, 1, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (5, 2, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (5, 3, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (5, 4, 0);
INSERT INTO CAJAS (seccion, nCaja, isLogged) VALUES (5, 5, 0);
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

--- Administradores

---- Administrador maximo, cualquier otro tendra que ser declarado abajo
---- se tendria que deshabilitar, una vez seteado los usuarios no?
INSERT INTO USUARIO (nombre, apellido, usuario, passwordHash, rol, caja) VALUES ('admin', '#0', 'admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 1, 1);  


--Datos para prueba

-- Por default, todos tendrian el idCaja 2
-- Al logear se le asignaria una caja hasta deslogear

----- Seccion 1 o Poker Room
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Tomas Bautista', 'Raris', '000010', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Joaquin', 'Garay', '000011', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Sofia', 'Ojeda', '000012', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Federico', 'Sosa', '000013', 2, 2);

----- Seccion 2 o Nucleo 1
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Ezequiel', 'Robles', '000020', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Elias', 'Ferreyra', '000021', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Luciano', 'Cayssals', '000022', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Lara', 'Molina', '000023', 2, 2);

----- Seccion 3 o Nucleo 2
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Thomas', 'Alvares', '000030', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Mateo', 'Tomas', '000031', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Geronimo', 'Ramos', '000032', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Tomas', 'Montejano', '000033', 2, 2);

----- Seccion 4 o Nucleo 3
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Martin', 'Jerez', '000040', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Jeronimo', 'ConJota', '000041', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Mauro', 'Tolaba', '000042', 2, 2);
--INSERT INTO USUARIO (nombre, apellido, usuario, rol, caja) VALUES ('Ernesto', 'Medina', '000043', 2, 2);



---- Registros de prueba
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 3, '2025-03-01 10:37:38.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 10, '2025-03-02 22:02:12.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 17, '2025-03-03 02:34:50.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 22, '2025-03-04 13:15:48.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 4, '2025-03-05 02:03:27.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 11, '2025-03-06 06:15:34.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 15, '2025-03-07 13:03:15.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 18, '2025-03-08 08:07:18.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 7, '2025-03-09 14:33:31.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 8, '2025-03-10 00:02:39.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 13, '2025-03-11 09:33:33.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 19, '2025-03-12 08:32:44.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 4, '2025-03-13 09:25:15.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 11, '2025-03-14 15:47:04.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 13, '2025-03-15 06:36:47.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 19, '2025-03-16 14:16:26.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 5, '2025-03-17 19:26:00.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 10, '2025-03-18 13:13:30.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 16, '2025-03-19 16:42:36.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (6, 22, '2025-03-20 06:52:36.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 3, '2025-03-21 03:44:13.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 12, '2025-03-22 09:09:26.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 17, '2025-03-23 22:37:31.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (3, 21, '2025-03-24 23:08:48.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 7, '2025-03-25 08:50:53.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 12, '2025-03-26 15:30:06.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 14, '2025-03-27 00:55:46.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 22, '2025-03-28 04:51:51.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 3, '2025-03-29 17:23:43.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 11, '2025-03-30 23:52:43.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 14, '2025-03-31 01:52:42.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 19, '2025-04-01 00:12:09.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 6, '2025-04-02 00:34:30.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 8, '2025-04-03 15:24:04.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 14, '2025-04-04 21:37:05.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 20, '2025-04-05 09:26:42.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 7, '2025-04-06 17:03:33.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (17, 9, '2025-04-07 07:20:21.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 15, '2025-04-08 06:49:49.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 22, '2025-04-09 02:29:55.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 7, '2025-04-10 14:45:10.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 8, '2025-04-11 07:40:54.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (17, 16, '2025-04-12 08:07:04.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 22, '2025-04-13 15:26:17.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 5, '2025-04-14 11:26:56.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 12, '2025-04-15 23:51:38.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 14, '2025-04-16 15:20:06.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 21, '2025-04-17 04:05:21.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 3, '2025-04-18 02:06:31.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 11, '2025-04-19 13:28:01.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 15, '2025-04-20 04:25:51.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (6, 21, '2025-04-21 15:58:41.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (3, 7, '2025-04-22 21:30:42.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 8, '2025-04-23 12:31:43.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (17, 14, '2025-04-24 04:05:18.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 22, '2025-04-25 14:07:57.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 7, '2025-04-26 04:17:13.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 8, '2025-04-27 00:42:03.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 13, '2025-04-28 23:40:09.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 21, '2025-04-29 07:31:20.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 7, '2025-04-30 20:54:56.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (6, 11, '2025-05-01 14:08:28.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 13, '2025-05-02 22:31:16.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 22, '2025-05-03 16:05:32.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (2, 3, '2025-05-04 13:59:36.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 10, '2025-05-05 09:37:01.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 14, '2025-05-06 04:36:53.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (17, 21, '2025-05-07 23:22:36.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 7, '2025-05-08 02:56:35.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 9, '2025-05-09 21:32:07.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 14, '2025-05-10 04:29:21.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (3, 18, '2025-05-11 16:44:53.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 7, '2025-05-12 01:22:31.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 10, '2025-05-13 09:15:16.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 16, '2025-05-14 02:17:55.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 22, '2025-05-15 05:55:56.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 4, '2025-05-16 07:46:57.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 12, '2025-05-17 07:24:57.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 16, '2025-05-18 20:44:32.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 22, '2025-05-19 05:17:45.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 7, '2025-05-20 11:33:00.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 11, '2025-05-21 09:12:13.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 14, '2025-05-22 06:03:14.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 21, '2025-05-23 00:43:11.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 7, '2025-05-24 15:11:17.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (17, 8, '2025-05-25 13:48:51.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 15, '2025-05-26 12:35:14.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (3, 19, '2025-05-27 19:53:04.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 6, '2025-05-28 07:04:14.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (6, 9, '2025-05-29 00:20:20.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 13, '2025-05-30 20:57:52.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 19, '2025-05-31 21:04:40.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 6, '2025-06-01 13:08:22.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 12, '2025-06-02 01:05:04.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 16, '2025-06-03 03:45:17.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 19, '2025-06-04 14:34:06.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (2, 3, '2025-06-05 08:37:12.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 10, '2025-06-06 23:21:26.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 14, '2025-06-07 12:28:12.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 18, '2025-06-08 15:33:30.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 3, '2025-06-09 00:29:31.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 9, '2025-06-10 01:49:16.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 16, '2025-06-11 21:30:45.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 19, '2025-06-12 11:08:06.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 7, '2025-06-13 10:32:27.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 11, '2025-06-14 16:53:52.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (14, 15, '2025-06-15 18:55:00.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 22, '2025-06-16 17:47:31.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (2, 5, '2025-06-17 08:39:58.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 10, '2025-06-18 22:43:34.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (2, 15, '2025-06-19 11:36:12.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 22, '2025-06-20 09:47:40.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 7, '2025-06-21 04:37:55.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 8, '2025-06-22 18:21:25.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 17, '2025-06-23 10:30:27.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 18, '2025-06-24 07:57:38.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (17, 4, '2025-06-25 15:53:27.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 12, '2025-06-26 11:41:20.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 15, '2025-06-27 00:22:39.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 22, '2025-06-28 14:27:33.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 5, '2025-06-29 17:49:32.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 10, '2025-06-30 20:35:19.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (6, 15, '2025-07-01 10:13:11.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 22, '2025-07-02 19:22:04.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 4, '2025-07-03 07:11:19.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (3, 9, '2025-07-04 08:06:56.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 13, '2025-07-05 09:02:10.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 18, '2025-07-06 01:58:40.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 6, '2025-07-07 08:25:44.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (12, 10, '2025-07-08 03:01:43.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 14, '2025-07-09 16:19:42.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 22, '2025-07-10 23:44:39.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 7, '2025-07-11 09:19:30.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 12, '2025-07-12 15:25:03.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 17, '2025-07-13 08:36:59.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 22, '2025-07-14 12:22:55.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 6, '2025-07-15 19:43:14.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (9, 9, '2025-07-16 03:15:09.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 16, '2025-07-17 04:38:40.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (13, 22, '2025-07-18 13:43:35.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (3, 6, '2025-07-19 23:48:37.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (8, 12, '2025-07-20 06:08:54.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (10, 13, '2025-07-21 00:43:58.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (3, 19, '2025-07-22 00:53:46.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (4, 5, '2025-07-23 01:41:31.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (11, 11, '2025-07-24 07:30:17.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (16, 17, '2025-07-25 02:46:21.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (7, 22, '2025-07-26 09:19:54.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (5, 4, '2025-07-27 17:50:21.000');
--INSERT INTO SESIONLOG (idUsuario, idCaja, fechaLog) VALUES (15, 11, '2025-07-28 04:58:25.000');