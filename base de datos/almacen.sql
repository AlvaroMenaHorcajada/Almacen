-- =====================================================
--  BASE DE DATOS: almacen
--  Gestión de inventario, pedidos y envíos
-- =====================================================

DROP DATABASE IF EXISTS almacen;
CREATE DATABASE almacen;
USE almacen;

-- -----------------------------------------------------
-- TABLAS
-- -----------------------------------------------------

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE proveedores (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    telefono     VARCHAR(20),
    email        VARCHAR(100)
) ;

CREATE TABLE productos (
    id_producto  INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    descripcion  VARCHAR(255),
    precio       DECIMAL(10,2) NOT NULL,
    stock_actual INT NOT NULL DEFAULT 0,
    stock_minimo INT NOT NULL DEFAULT 0,
    id_categoria INT NULL,
    id_proveedor INT NULL,
    CONSTRAINT chk_producto_precio CHECK (precio >= 0),
    CONSTRAINT chk_producto_stock  CHECK (stock_actual >= 0 AND stock_minimo >= 0),
    CONSTRAINT fk_producto_categoria
        FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_producto_proveedor
        FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE clientes (
    id_cliente    INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    email         VARCHAR(100),
    telefono      VARCHAR(20),
    direccion     VARCHAR(150),
    codigo_postal VARCHAR(10),
    poblacion     VARCHAR(80),
    provincia     VARCHAR(50)
);

CREATE TABLE pedidos (
    id_pedido    INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente   INT NOT NULL,
    fecha_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado       ENUM('pendiente','preparado','enviado','cancelado')
                 NOT NULL DEFAULT 'pendiente',
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE detalle_pedido (
    id_detalle      INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido       INT NOT NULL,
    id_producto     INT NOT NULL,
    cantidad        INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,   
    CONSTRAINT chk_detalle_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_detalle_precio   CHECK (precio_unitario >= 0),
    CONSTRAINT uq_pedido_producto UNIQUE (id_pedido, id_producto),
    CONSTRAINT fk_detalle_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
        ON DELETE RESTRICT ON UPDATE CASCADE
); 

CREATE TABLE envios (
    id_envio        INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido       INT NOT NULL UNIQUE,      
    estado          ENUM('preparando','en_transito','entregado','incidencia')
                    NOT NULL DEFAULT 'preparando',
    fecha_envio     DATETIME NULL,
    fecha_entrega   DATETIME NULL,
    transportista   VARCHAR(80),
    direccion_envio VARCHAR(200),
    CONSTRAINT fk_envio_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE movimientos_stock (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_producto   INT NOT NULL,
    id_pedido     INT NULL,                  
    tipo          ENUM('entrada','salida') NOT NULL,
    cantidad      INT NOT NULL,
    fecha         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motivo        VARCHAR(150),
    CONSTRAINT chk_mov_cantidad CHECK (cantidad > 0),
    CONSTRAINT fk_mov_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_mov_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- -----------------------------------------------------
--  DATOS DE PRUEBA
-- -----------------------------------------------------

INSERT INTO categorias (nombre) VALUES
('Embalaje'),
('Herramientas'),
('Seguridad'),
('Almacenaje');

INSERT INTO proveedores (nombre, telefono, email) VALUES
('Embalajes del Sur S.L.',   '954111222', 'ventas@embalajesdelsur.example'),
('Suministros Industriales', '913333444', 'pedidos@suministros.example'),
('Metalgrupo',               '963555666', 'comercial@metalgrupo.example');

INSERT INTO productos (nombre, descripcion, precio, stock_actual, stock_minimo, id_categoria, id_proveedor) VALUES
('Palet europeo',          'Palet de madera 120x80 cm',           12.50, 120,  30, 1, 1),
('Caja de cartón',         'Caja 40x30x30 cm, doble pared',        1.20, 400, 200, 1, 1),
('Cinta adhesiva',         'Rollo de cinta de embalaje 66 m',      2.10,   8,  20, 1, 1),
('Carretilla manual',      'Carretilla plegable 150 kg',          89.90,  13,   5, 2, 2),
('Guantes de seguridad',   'Guantes de nitrilo, par',              4.75,  40,  25, 3, 2),
('Casco de obra',          'Casco homologado con ajuste rápido',   9.90,   4,  10, 3, 2),
('Estantería metálica',    'Estantería 5 baldas 180x90x40 cm',    64.00,  12,   4, 4, 3),
('Etiquetas térmicas',     'Rollo de 500 etiquetas 100x150 mm',    6.30,  90,  30, 4, 3);

INSERT INTO clientes (nombre, email, telefono, direccion, codigo_postal, poblacion, provincia) VALUES
('Logística Manchega S.L.', 'compras@logmanchega.example', '926100200', 'Pol. Ind. Norte, nave 4', '13300', 'Valdepeñas', 'Ciudad Real'),
('Ferretería Ruiz',         'info@ferreteriaruiz.example',  '925300400', 'Calle Mayor 15',           '45001', 'Toledo',      'Toledo'),
('Construcciones Peña',     'admin@construpena.example',    '967500600', 'Avenida del Sol 82',       '02001', 'Albacete',    'Albacete'),
('Supermercados Levante',   'pedidos@superlevante.example', '963700800', 'Calle del Puerto 3',       '46001', 'Valencia',    'Valencia'),
('Transportes Rápidos',     'gerencia@transrapidos.example','954900100', 'Polígono La Red, 12',      '41001', 'Sevilla',     'Sevilla');

INSERT INTO pedidos (id_cliente, fecha_pedido, estado) VALUES
(1, '2026-09-01 10:30:00', 'enviado'),   
(2, '2026-09-10 12:15:00', 'enviado'),    
(3, '2026-09-15 09:45:00', 'pendiente');  

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 2, 100, 1.20),
(1, 3,  12, 2.10),
(2, 4,   2, 89.90),
(2, 5,  20, 4.75),
(3, 6,   6, 9.90),
(3, 7,   1, 64.00);

INSERT INTO envios (id_pedido, estado, fecha_envio, fecha_entrega, transportista, direccion_envio) VALUES
(1, 'entregado',   '2026-09-02 08:00:00', '2026-09-04 13:20:00', 'SEUR',
    'Pol. Ind. Norte, nave 4, 13300 Valdepeñas (Ciudad Real)'),
(2, 'en_transito', '2026-09-11 09:00:00', NULL, 'MRW',
    'Calle Mayor 15, 45001 Toledo (Toledo)');
