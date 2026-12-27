-- SBD1
-- Backend 06 | Permisos para el usuario de la API

--- Crear un usuario para la API y conceder permisos de lectura y ejecución (Tiene que hacerlo ADMIN o SYSTEM)
CREATE USER techstore_api IDENTIFIED BY "password123";
GRANT CREATE SESSION TO techstore_api;

-- LAB_DB1 (propietario de TechStore): conceder lectura
GRANT SELECT ON producto TO techstore_api;
GRANT SELECT ON categoria TO techstore_api;
GRANT SELECT ON inventario TO techstore_api;
GRANT SELECT ON pedido TO techstore_api;
GRANT SELECT ON detalle_pedido TO techstore_api;

GRANT SELECT ON vw_pedido_cliente TO techstore_api;
GRANT SELECT ON vw_backend_productos TO techstore_api;
GRANT SELECT ON vw_backend_totales TO techstore_api;


-- Conceder ejecución de funciones y procedimientos
GRANT EXECUTE ON fn_backend_total_pedido TO techstore_api;
GRANT EXECUTE ON fn_backend_stock TO techstore_api;
GRANT EXECUTE ON sp_backend_categoria TO techstore_api;
GRANT EXECUTE ON sp_backend_venta TO techstore_api;
GRANT UPDATE, DELETE ON categoria TO techstore_api;

-- Permitir registrar un detalle directamente.
-- El trigger descuenta el stock sin conceder UPDATE sobre inventario.
GRANT INSERT ON detalle_pedido TO techstore_api;


-- TECHSTORE_API (usando ese usuario probar permisos)
SELECT * FROM producto;
SELECT * FROM vw_backend_productos;
SELECT fn_backend_total_pedido('PED01') FROM dual;

-- Aceptado: ejecutar el procedimiento sin permiso INSERT sobre categoria
BEGIN
    sp_backend_categoria('CAT99', 'Accesorios');
END;

ROLLBACK;

-- Rechazado: no se concedió permiso de inserción sobre categoria.
INSERT INTO categoria (id_categoria, nombre)
     VALUES ('CAT99', 'Accesorios');
