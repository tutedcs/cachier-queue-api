USE CASHIERQUEUE;
GO

-- Verificar si la columna Disponible ya existe
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'CAJAS' AND COLUMN_NAME = 'Disponible')
BEGIN
    ALTER TABLE CAJAS 
    ADD Disponible BIT NOT NULL DEFAULT 0;
END
GO

-- Actualizar todas las cajas existentes para que figuren como ocupadas
UPDATE CAJAS 
SET Disponible = 0;
GO

-- Crear tabla para logs de cambios de estado de cajas si no existe
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'CAJA_ESTADO_LOG')
BEGIN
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
END
GO

-- Insertar logs iniciales solo si la tabla está vacía
IF NOT EXISTS (SELECT 1 FROM CAJA_ESTADO_LOG)
BEGIN
    INSERT INTO CAJA_ESTADO_LOG (idCaja, estadoAnterior, estadoNuevo, tipoEvento, observaciones)
    SELECT idCaja, 1, 0, 'AUTOMATICO', 'Estado inicial - todas las cajas marcadas como ocupadas'
    FROM CAJAS;
END
GO

-- Verificar los cambios
SELECT 'Cajas con estado:' as Mensaje;
SELECT idCaja, nCaja, seccion, isLogged, Disponible FROM CAJAS;
GO

SELECT 'Logs iniciales:' as Mensaje;
SELECT TOP 5 * FROM CAJA_ESTADO_LOG ORDER BY fechaLog DESC;
GO