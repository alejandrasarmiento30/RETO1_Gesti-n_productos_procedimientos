-- Estructura de referencia de la tabla para pruebas independientes:
CREATE DATABASE IF NOT EXISTS tienda_db;
USE tienda_db;

CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL
);

DELIMITER $$

-- 1. PROCEDIMIENTO: sp_insertar_producto
CREATE PROCEDURE sp_insertar_producto(
    IN p_nombre VARCHAR(100),
    IN p_precio DECIMAL(10, 2),
    IN p_stock INT
)
BEGIN
    INSERT INTO productos (nombre, precio, stock)
    VALUES (p_nombre, p_precio, p_stock);
END $$

-- 2. PROCEDIMIENTO: sp_actualizar_precio_producto
CREATE PROCEDURE sp_actualizar_precio_producto(
    IN p_id INT,
    IN p_nuevo_precio DECIMAL(10, 2)
)
BEGIN
    UPDATE productos
    SET precio = p_nuevo_precio
    WHERE id = p_id;
END $$


-- 3. PROCEDIMIENTO: sp_reporte_stock_bajo
CREATE PROCEDURE sp_reporte_stock_bajo(
    IN p_stock_minimo INT
)
BEGIN
    SELECT 
        id,
        nombre,
        precio,
        stock
    FROM productos
    WHERE stock < p_stock_minimo
    ORDER BY stock ASC;
END $$

DELIMITER ;


-- ============================================================================
-- EJEMPLOS DE EJECUCIÓN (CALL)
-- ============================================================================

-- Ejemplo 1: Insertar nuevos productos en el inventario
CALL sp_insertar_producto('Teclado Mecánico RGB', 250000.00, 15);
CALL sp_insertar_producto('Mouse Inalámbrico Ergonómico', 85000.00, 4);
CALL sp_insertar_producto('Monitor 24 Pulgadas IPS', 680000.00, 2);
CALL sp_insertar_producto('Audífonos Gamer con Micrófono', 160000.00, 8);
CALL sp_insertar_producto('Webcam Full HD 1080p', 195000.00, 3);
CALL sp_insertar_producto('Base Refrigerante para Portátil', 92000.00, 20);
CALL sp_insertar_producto('Cable HDMI 2.1 Trenzado 2m', 35000.00, 1);

-- Ejemplo 2: Actualizar el precio de productos específicos por ID
CALL sp_actualizar_precio_producto(1, 235000.00);
CALL sp_actualizar_precio_producto(2, 79900.00);
CALL sp_actualizar_precio_producto(3, 649000.00);
CALL sp_actualizar_precio_producto(4, 145000.00);
CALL sp_actualizar_precio_producto(5, 180000.00);

-- Ejemplo 3: Consultar productos con stock menor a distintos valores mínimos
CALL sp_reporte_stock_bajo(3);
CALL sp_reporte_stock_bajo(5);
CALL sp_reporte_stock_bajo(10);
CALL sp_reporte_stock_bajo(16);