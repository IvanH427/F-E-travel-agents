-- =====================================================
-- PROYECTO: AGENT TOURS
-- SEGUNDO AVANCE - SEGURIDAD
-- Oracle Autonomous Database
-- =====================================================

-- PRUEBA 8
-- Verificación de la encriptación del tablespace DATA.
-- Usuario: SUPERVISOR

SELECT TABLESPACE_NAME,
       STATUS,
       CONTENTS,
       ENCRYPTED
FROM USER_TABLESPACES
WHERE TABLESPACE_NAME = 'DATA';


-- PRUEBA 9
-- Verificación de las tablas protegidas mediante TDE.
-- Usuario: SUPERVISOR

SELECT T.TABLE_NAME,
       T.TABLESPACE_NAME,
       TS.ENCRYPTED
FROM ALL_TABLES T
INNER JOIN USER_TABLESPACES TS
    ON T.TABLESPACE_NAME = TS.TABLESPACE_NAME
WHERE T.OWNER = 'ADMINISTRADOR'
ORDER BY T.TABLE_NAME;


-- PRUEBAS 10, 11 Y 12
-- Verificación de conexiones seguras.
-- Ejecutar con SUPERVISOR, ALUMNO1 y AGENTE_VIAJES.

SELECT
    CAST(USER AS VARCHAR2(20)) AS USUARIO,
    CAST(
        SYS_CONTEXT('USERENV', 'NETWORK_PROTOCOL')
        AS VARCHAR2(10)
    ) AS PROTOCOLO,
    CAST(
        SYS_CONTEXT('USERENV', 'AUTHENTICATION_METHOD')
        AS VARCHAR2(20)
    ) AS AUTENTICACION
FROM DUAL;


-- PRUEBA 13
-- Validación del acceso autorizado a datos sensibles.
-- Usuario: AGENTE_VIAJES

SELECT
    COUNT(*) AS TOTAL_CLIENTES,
    COUNT(PASAPORTE) AS PASAPORTES_REGISTRADOS,
    COUNT(CORREO) AS CORREOS_REGISTRADOS
FROM ADMINISTRADOR.CLIENTE;


-- PRUEBA 14
-- Restricción de acceso al historial de auditoría.
-- Usuario: AGENTE_VIAJES
-- Resultado obtenido: ORA-00942.

SELECT COUNT(*) AS REGISTROS_AUDITORIA
FROM UNIFIED_AUDIT_TRAIL;


-- =====================================================
-- FIN DE LAS PRUEBAS DE SEGURIDAD
-- =====================================================