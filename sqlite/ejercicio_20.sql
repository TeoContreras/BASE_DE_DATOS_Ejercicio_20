-- Ejercicio 20 - Tablas en 3FN pasadas a SQLite
-- Generado a partir de ejercicio_20_3FN.xlsx
-- Uso: sqlite3 ejercicio_20.db < ejercicio_20.sql

PRAGMA foreign_keys = ON;

-- Borrado en orden inverso para poder re-ejecutar el script
DROP TABLE IF EXISTS con_mie;
DROP TABLE IF EXISTS consumo;
DROP TABLE IF EXISTS control_de_acceso;
DROP TABLE IF EXISTS reserva;
DROP TABLE IF EXISTS miembro;
DROP TABLE IF EXISTS espacio_de_trabajo;
DROP TABLE IF EXISTS edificio_de_coworking;

-- ===================== CREACION DE TABLAS =====================
CREATE TABLE edificio_de_coworking (
    id_edificio_de_coworking TEXT PRIMARY KEY,
    cantidad_de_pisos INTEGER,
    calle TEXT,
    numero INTEGER,
    ciudad TEXT,
    dimension TEXT,
    antiguedad TEXT,
    nombre TEXT
);

CREATE TABLE espacio_de_trabajo (
    id_espacio_de_trabajo TEXT PRIMARY KEY,
    codigo TEXT UNIQUE,
    nombre TEXT,
    capacidad_maxima INTEGER,
    tarifa_por_hora INTEGER,
    tipo TEXT,
    id_edificio_de_coworking TEXT NOT NULL,
    FOREIGN KEY (id_edificio_de_coworking) REFERENCES edificio_de_coworking(id_edificio_de_coworking)
);

CREATE TABLE miembro (
    id_miembro TEXT PRIMARY KEY,
    dni INTEGER UNIQUE,
    nombre TEXT,
    empresa_perteneciente TEXT,
    email TEXT,
    n_de_identificacion_tarjeta_rfid TEXT UNIQUE,
    id_edificio_de_coworking TEXT NOT NULL,
    FOREIGN KEY (id_edificio_de_coworking) REFERENCES edificio_de_coworking(id_edificio_de_coworking)
);

CREATE TABLE reserva (
    id_reserva TEXT PRIMARY KEY,
    fecha_de_uso TEXT,
    hora_de_inicio TEXT,
    hora_de_fin TEXT,
    id_miembro TEXT NOT NULL,
    id_espacio_de_trabajo TEXT NOT NULL,
    FOREIGN KEY (id_miembro) REFERENCES miembro(id_miembro),
    FOREIGN KEY (id_espacio_de_trabajo) REFERENCES espacio_de_trabajo(id_espacio_de_trabajo)
);

CREATE TABLE control_de_acceso (
    id_control_de_acceso TEXT PRIMARY KEY,
    fecha_y_hora_del_fichaje TEXT,
    sentido_del_movimiento TEXT,
    tarjeta_utilizada TEXT,
    id_miembro TEXT NOT NULL,
    FOREIGN KEY (id_miembro) REFERENCES miembro(id_miembro)
);

CREATE TABLE consumo (
    id_consumo TEXT PRIMARY KEY,
    descripcion TEXT,
    nombre TEXT,
    precio_unitario INTEGER
);

CREATE TABLE con_mie (
    id_con_mie TEXT PRIMARY KEY,
    id_consumo TEXT NOT NULL,
    id_miembro TEXT NOT NULL,
    fecha TEXT,
    cantidad INTEGER,
    UNIQUE (id_consumo, id_miembro),
    FOREIGN KEY (id_consumo) REFERENCES consumo(id_consumo),
    FOREIGN KEY (id_miembro) REFERENCES miembro(id_miembro)
);

-- ===================== CARGA DE DATOS =====================
INSERT INTO edificio_de_coworking (id_edificio_de_coworking, cantidad_de_pisos, calle, numero, ciudad, dimension, antiguedad, nombre) VALUES
    ('ED001', 6, 'Av. San Martín', 1200, 'Mendoza', '3200 m²', '8 años', 'Cowork Centro'),
    ('ED002', 4, 'Calle Rivadavia', 640, 'Córdoba', '2100 m²', '5 años', 'Cowork Plaza'),
    ('ED003', 8, 'Av. Corrientes', 1850, 'Buenos Aires', '5400 m²', '12 años', 'Cowork Puerto'),
    ('ED004', 3, 'Calle Córdoba', 1450, 'Rosario', '1500 m²', '3 años', 'Cowork Litoral'),
    ('ED005', 5, 'Av. Belgrano', 900, 'Salta', '2600 m²', '6 años', 'Cowork Norte');

INSERT INTO espacio_de_trabajo (id_espacio_de_trabajo, codigo, nombre, capacidad_maxima, tarifa_por_hora, tipo, id_edificio_de_coworking) VALUES
    ('EP001', 'ESP-MDZ-101', 'Sala de Reuniones Aconcagua', 10, 12000, 'Sala de reuniones', 'ED001'),
    ('EP002', 'ESP-CBA-201', 'Escritorio Flexible 12', 1, 2500, 'Escritorio compartido', 'ED002'),
    ('EP003', 'ESP-BUE-301', 'Oficina Privada 3B', 6, 9000, 'Oficina privada', 'ED003'),
    ('EP004', 'ESP-ROS-102', 'Sala de Capacitación Paraná', 25, 15000, 'Sala de capacitación', 'ED004'),
    ('EP005', 'ESP-SLA-103', 'Cabina Telefónica 2', 1, 1800, 'Cabina individual', 'ED005');

INSERT INTO miembro (id_miembro, dni, nombre, empresa_perteneciente, email, n_de_identificacion_tarjeta_rfid, id_edificio_de_coworking) VALUES
    ('MI001', 38456721, 'Sofía Ledesma', 'Tecno Soluciones S.A.', 'sofia.ledesma@mail.com', 'RFID-000101', 'ED001'),
    ('MI002', 33987456, 'Tomás Bravo', 'Digital Andes S.R.L.', 'tomas.bravo@mail.com', 'RFID-000102', 'ED002'),
    ('MI003', 28123654, 'Valentina Rojas', 'Estudio Rojas & Asociados', 'valentina.rojas@mail.com', 'RFID-000103', 'ED003'),
    ('MI004', 41789321, 'Matías Cabrera', 'Mercado Digital S.A.S.', 'matias.cabrera@mail.com', 'RFID-000104', 'ED004'),
    ('MI005', 20456987, 'Lucía Peralta', 'Trabajadora independiente', 'lucia.peralta@mail.com', 'RFID-000105', 'ED005');

INSERT INTO reserva (id_reserva, fecha_de_uso, hora_de_inicio, hora_de_fin, id_miembro, id_espacio_de_trabajo) VALUES
    ('RS001', '2026-11-12', '09:00', '11:00', 'MI001', 'EP001'),
    ('RS002', '2026-11-13', '08:30', '17:30', 'MI002', 'EP002'),
    ('RS003', '2026-11-10', '14:00', '18:00', 'MI003', 'EP003'),
    ('RS004', '2026-11-18', '10:00', '13:00', 'MI004', 'EP004'),
    ('RS005', '2026-11-11', '15:00', '16:30', 'MI005', 'EP005');

INSERT INTO control_de_acceso (id_control_de_acceso, fecha_y_hora_del_fichaje, sentido_del_movimiento, tarjeta_utilizada, id_miembro) VALUES
    ('CA001', '2026-11-10 13:52', 'Entrada', 'RFID-000103', 'MI003'),
    ('CA002', '2026-11-10 18:10', 'Salida', 'RFID-000103', 'MI003'),
    ('CA003', '2026-11-11 08:47', 'Entrada', 'RFID-000101', 'MI001'),
    ('CA004', '2026-11-11 08:55', 'Entrada', 'RFID-000102', 'MI002'),
    ('CA005', '2026-11-11 09:20', 'Entrada', 'RFID-000105', 'MI005');

INSERT INTO consumo (id_consumo, descripcion, nombre, precio_unitario) VALUES
    ('CO001', 'Taza de café de especialidad', 'Café', 1800),
    ('CO002', 'Impresión de hoja A4 en blanco y negro', 'Impresión', 150),
    ('CO003', 'Almuerzo ejecutivo del día', 'Almuerzo', 9500),
    ('CO004', 'Botella de agua mineral de 500 ml', 'Agua mineral', 1500),
    ('CO005', 'Uso de casillero por día', 'Casillero', 2000);

INSERT INTO con_mie (id_con_mie, id_consumo, id_miembro, fecha, cantidad) VALUES
    ('CM001', 'CO001', 'MI001', '2026-11-09', 4),
    ('CM002', 'CO002', 'MI002', '2026-11-10', 25),
    ('CM003', 'CO003', 'MI003', '2026-11-10', 1),
    ('CM004', 'CO004', 'MI004', '2026-11-06', 3),
    ('CM005', 'CO005', 'MI005', '2026-11-11', 1);
