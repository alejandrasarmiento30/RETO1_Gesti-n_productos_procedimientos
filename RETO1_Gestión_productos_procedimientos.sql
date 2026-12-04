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
    IN p_nombre VARCHAR(100),      -- Parámetro de entrada: nombre del producto
    IN p_precio DECIMAL(10, 2),    -- Parámetro de entrada: precio unitario
    IN p_stock INT                 -- Parámetro de entrada: cantidad inicial disponible en inventario
)
BEGIN                              -- Inicia el cuerpo de instrucciones del procedimiento almacenado
    INSERT INTO productos (nombre, precio, stock)  -- Indica la tabla y las columnas destino (el 'id' se genera automáticamente)
    VALUES (p_nombre, p_precio, p_stock);          -- Asigna los valores recibidos en los parámetros a cada columna correspondiente
END $$                             -- Finaliza el bloque del procedimiento usando el delimitador personalizado ($$)

-- 2. PROCEDIMIENTO: sp_actualizar_precio_producto
-- Actualiza el precio de un producto específico en la tabla 'productos' a partir de su ID.
CREATE PROCEDURE sp_actualizar_precio_producto(
    IN p_id INT,                        -- Parámetro de entrada
    IN p_nuevo_precio DECIMAL(10, 2)    -- Parámetro de entrada
)
BEGIN                                  
    UPDATE productos                    -- Indica la tabla 'productos' donde se realizará la modificación
    SET precio = p_nuevo_precio         -- Asigna el valor recibido en 'p_nuevo_precio' a la columna 'precio'
    WHERE id = p_id;                    -- Filtra únicamente la fila cuyo 'id' coincida con 'p_id' (evita actualizar toda la tabla)
END $$                                 


-- 3. PROCEDIMIENTO: sp_reporte_stock_bajo
-- Lista los productos cuyo stock actual es menor al umbral mínimo recibido como parámetro.
CREATE PROCEDURE sp_reporte_stock_bajo(
    IN p_stock_minimo INT           -- Parámetro de entrada: cantidad mínima de stock para filtrar el reporte
)
BEGIN                               -- Inicia el bloque de instrucciones del procedimiento almacenado
    SELECT                        
        id,                         -- Identificador único del producto
        nombre,                     -- Nombre del producto
        precio,                     -- Precio unitario del producto
        stock                       -- Cantidad actual disponible en inventario
    FROM productos                  -- Tabla de origen donde se consultan los registros
    WHERE stock < p_stock_minimo    -- Filtra solo los productos con stock estrictamente menor al valor indicado
    ORDER BY stock ASC;             -- Ordena los resultados de menor a mayor stock para priorizar reposición
END $$                              -- Finaliza el bloque del procedimiento usando el delimitador personalizado ($$)

DELIMITER ;


-- EJEMPLOS DE EJECUCIÓN (CALL)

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
