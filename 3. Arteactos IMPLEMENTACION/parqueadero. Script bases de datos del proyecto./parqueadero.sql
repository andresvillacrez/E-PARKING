DROP DATABASE IF EXISTS parqueadero;

CREATE DATABASE parqueadero;

USE parqueadero;

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL
);

CREATE TABLE vehiculos (
    id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    tipo VARCHAR(20) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo YEAR NOT NULL,
    id_usuario INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE parqueaderos (
    id_parqueadero INT AUTO_INCREMENT PRIMARY KEY,
    numero_espacio INT NOT NULL UNIQUE,
    estado VARCHAR(20) NOT NULL
);

CREATE TABLE ingresos (
    id_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    fecha_entrada DATETIME NOT NULL,
    fecha_salida DATETIME,
    id_vehiculo INT NOT NULL,
    id_parqueadero INT NOT NULL,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
    FOREIGN KEY (id_parqueadero) REFERENCES parqueaderos(id_parqueadero)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    valor DECIMAL(10,2) NOT NULL,
    fecha_pago DATETIME NOT NULL,
    metodo_pago VARCHAR(30) NOT NULL,
    id_ingreso INT NOT NULL,
    FOREIGN KEY (id_ingreso) REFERENCES ingresos(id_ingreso)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

INSERT INTO usuarios (nombre, documento, telefono)
VALUES
('Kamila Tobar', '12345678', '3001234567'),
('Sandra Bonilla', '87654321', '3019876543'),
('Victor Villacrez', '45678912', '3024567891');

INSERT INTO vehiculos (placa, tipo, marca, modelo, id_usuario)
VALUES
('ABC123', 'Automovil', 'Toyota', 2020, 1),
('DEF456', 'Camioneta', 'Chevrolet', 2019, 2),
('GHI789', 'Motocicleta', 'Yamaha', 2022, 3);

INSERT INTO parqueaderos (numero_espacio, estado)
VALUES
(1, 'Disponible'),
(2, 'Ocupado'),
(3, 'Disponible');

INSERT INTO ingresos (fecha_entrada, fecha_salida, id_vehiculo, id_parqueadero)
VALUES
('2026-03-20 08:00:00', '2026-03-20 10:00:00', 1, 2),
('2026-03-20 09:30:00', NULL, 2, 1),
('2026-03-20 11:00:00', NULL, 3, 3);

INSERT INTO pagos (valor, fecha_pago, metodo_pago, id_ingreso)
VALUES
(5000.00, '2026-03-20 10:00:00', 'Efectivo', 1);

UPDATE parqueaderos
SET estado = 'Ocupado'
WHERE id_parqueadero = 1;

SELECT * FROM usuarios;
SELECT * FROM vehiculos;
SELECT * FROM parqueaderos;
SELECT * FROM ingresos;
SELECT * FROM pagos;