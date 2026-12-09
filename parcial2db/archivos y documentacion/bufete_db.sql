DROP DATABASE IF EXISTS bufete_db;
CREATE DATABASE bufete_db;
USE bufete_db;

-- ---------- CATALOGOS ----------
CREATE TABLE rol (
    id_rol      INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE aseguradora (
    id_aseguradora INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(60) NOT NULL UNIQUE,
    logo_url       VARCHAR(255) NULL
);

CREATE TABLE tipo_proceso (
    id_tipo_proceso INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(30) NOT NULL UNIQUE      
);

CREATE TABLE juzgado (
    id_juzgado INT AUTO_INCREMENT PRIMARY KEY,
    nombre     VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE estado_expediente (
    id_estado INT AUTO_INCREMENT PRIMARY KEY,
    nombre    VARCHAR(20) NOT NULL UNIQUE          
);

-- ---------- PERSONAS ----------
CREATE TABLE abogado (
    id_abogado INT AUTO_INCREMENT PRIMARY KEY,
    nombre     VARCHAR(60) NOT NULL,
    apellido   VARCHAR(60) NOT NULL,
    correo     VARCHAR(100) UNIQUE
);

CREATE TABLE usuario (
    id_usuario    INT AUTO_INCREMENT PRIMARY KEY,
    username      VARCHAR(40) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    id_rol        INT NOT NULL,
    id_abogado    INT NULL UNIQUE,
    CONSTRAINT fk_usuario_rol     FOREIGN KEY (id_rol)     REFERENCES rol(id_rol),
    CONSTRAINT fk_usuario_abogado FOREIGN KEY (id_abogado) REFERENCES abogado(id_abogado)
);

CREATE TABLE conductor (
    id_conductor    INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL
);

-- ---------- TABLA PRINCIPAL ----------
CREATE TABLE expediente (
    id_expediente     INT AUTO_INCREMENT PRIMARY KEY,
    codigo_expediente VARCHAR(20) NOT NULL UNIQUE, 
    numero_caso       VARCHAR(20) NOT NULL UNIQUE,
    id_conductor      INT NOT NULL,
    id_aseguradora    INT NOT NULL,
    id_tipo_proceso   INT NOT NULL,
    id_abogado        INT NOT NULL,
    id_juzgado        INT NOT NULL,
    id_estado         INT NOT NULL,
    fecha_inicio      DATE NOT NULL,
    fecha_fin         DATE NULL,
    formato           VARCHAR(30) NULL,
    CONSTRAINT fk_exp_conductor   FOREIGN KEY (id_conductor)    REFERENCES conductor(id_conductor),
    CONSTRAINT fk_exp_aseguradora FOREIGN KEY (id_aseguradora)  REFERENCES aseguradora(id_aseguradora),
    CONSTRAINT fk_exp_tipo        FOREIGN KEY (id_tipo_proceso) REFERENCES tipo_proceso(id_tipo_proceso),
    CONSTRAINT fk_exp_abogado     FOREIGN KEY (id_abogado)      REFERENCES abogado(id_abogado),
    CONSTRAINT fk_exp_juzgado     FOREIGN KEY (id_juzgado)      REFERENCES juzgado(id_juzgado),
    CONSTRAINT fk_exp_estado      FOREIGN KEY (id_estado)       REFERENCES estado_expediente(id_estado),
    CONSTRAINT chk_fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);

CREATE INDEX idx_exp_aseguradora ON expediente(id_aseguradora);
CREATE INDEX idx_exp_abogado     ON expediente(id_abogado);
CREATE INDEX idx_exp_fecha       ON expediente(fecha_inicio);

-- ---------- DATOS DE EJEMPLO ----------
INSERT INTO rol (nombre) VALUES ('ADMIN'), ('ABOGADO');

INSERT INTO aseguradora (nombre) VALUES
 ('ASSA'), ('ANCON'), ('CONANCE'), ('INTEROCEANICA'), ('PARTICULAR');

INSERT INTO tipo_proceso (nombre) VALUES ('TRANSITO'), ('PENAL');

INSERT INTO juzgado (nombre) VALUES
 ('Juzgado 1ro (Pedregal)'), ('Juzgado 2do (Pedregal)'), ('Juzgado 3ro (Pedregal)'),
 ('Juzgado 4to (Pedregal)'), ('Juzgado 5to (Pedregal)'),
 ('Alcaldia de Panama'), ('Chitre');

INSERT INTO estado_expediente (nombre) VALUES ('PENDIENTE'), ('EN CURSO'), ('CERRADO');

INSERT INTO abogado (nombre, apellido, correo) VALUES
 ('Juan',     'Perez',    'juan.perez@delgado.com'),
 ('Diane',    'Campbell', 'diane.campbell@delgado.com'),
 ('Harold',   'Gray',     'harold.gray@delgado.com'),
 ('William',  'Harris',   'william.harris@delgado.com'),
 ('Keith',    'Lee',      'keith.lee@delgado.com');

-- Los usuarios (login) se crean por la API con POST /usuarios, para que la contrasena se guarde como hash y nunca en texto plano.

INSERT INTO conductor (nombre_completo) VALUES
 ('Anthony Trejos'), ('Angel Delgado'), ('Ricardo de Alba'),
 ('Martin Amado Martinez'), ('Erick Vega'), ('Melissa Diaz'),
 ('Guillermo Ungo'), ('Gilda de Goldner'), ('Yolanda Mora de Valdes'),
 ('Franco Campbell');

INSERT INTO expediente
 (codigo_expediente, numero_caso, id_conductor, id_aseguradora, id_tipo_proceso,
  id_abogado, id_juzgado, id_estado, fecha_inicio, fecha_fin, formato) VALUES
 ('24314560', '5435435', 10, 1, 2, 3, 2, 2, '2019-01-09', '2019-03-15', 'PDF'),
 ('24314561', '5435436',  1, 1, 1, 2, 5, 2, '2019-01-07', NULL,         'PDF'),
 ('24314562', '5435437',  2, 2, 1, 3, 4, 1, '2019-01-07', NULL,         'PDF'),
 ('24314563', '5435438',  3, 1, 1, 4, 1, 2, '2019-01-07', NULL,         'PDF'),
 ('24314564', '5435439',  4, 1, 1, 5, 5, 3, '2017-03-09', '2017-09-01', 'PDF'),
 ('24314565', '5435440',  5, 2, 1, 3, 3, 3, '2018-02-13', '2018-08-20', 'PDF'),
 ('24314566', '5435441',  6, 3, 2, 2, 7, 3, '2018-11-02', '2019-01-02', 'PDF'),
 ('24314567', '5435442',  7, 2, 1, 4, 6, 1, '2019-07-12', NULL,         'PDF'),
 ('24314568', '5435443',  8, 1, 1, 2, 5, 2, '2019-01-07', NULL,         'PDF'),
 ('24314569', '5435444',  9, 1, 1, 3, 3, 1, '2019-02-09', NULL,         'PDF');


-- VISTAS

-- 1) Detalle completo de cada expediente (lista de expedientes del prototipo)
CREATE OR REPLACE VIEW v_expedientes_detalle AS
SELECT e.id_expediente, e.codigo_expediente, e.numero_caso,
       c.nombre_completo AS conductor,
       a.nombre          AS aseguradora,
       t.nombre          AS tipo_proceso,
       CONCAT(ab.nombre, ' ', ab.apellido) AS abogado,
       j.nombre          AS juzgado,
       s.nombre          AS estado,
       e.fecha_inicio, e.fecha_fin, e.formato
FROM expediente e
JOIN conductor c         ON c.id_conductor    = e.id_conductor
JOIN aseguradora a       ON a.id_aseguradora  = e.id_aseguradora
JOIN tipo_proceso t      ON t.id_tipo_proceso = e.id_tipo_proceso
JOIN abogado ab          ON ab.id_abogado     = e.id_abogado
JOIN juzgado j           ON j.id_juzgado      = e.id_juzgado
JOIN estado_expediente s ON s.id_estado       = e.id_estado;

-- 2) Contadores del dashboard (Pendientes / En curso / Cerrados)
CREATE OR REPLACE VIEW v_resumen_estados AS
SELECT s.nombre AS estado, COUNT(e.id_expediente) AS total
FROM estado_expediente s
LEFT JOIN expediente e ON e.id_estado = s.id_estado
GROUP BY s.id_estado, s.nombre;

-- 3) Carga de trabajo por abogado
CREATE OR REPLACE VIEW v_expedientes_por_abogado AS
SELECT ab.id_abogado, CONCAT(ab.nombre, ' ', ab.apellido) AS abogado,
       COUNT(e.id_expediente) AS total_expedientes
FROM abogado ab
LEFT JOIN expediente e ON e.id_abogado = ab.id_abogado
GROUP BY ab.id_abogado, ab.nombre, ab.apellido;

-- 4) Agenda del dia (expedientes que inician hoy)
CREATE OR REPLACE VIEW v_agenda_dia AS
SELECT a.nombre AS aseguradora, c.nombre_completo AS conductor, j.nombre AS juzgado
FROM expediente e
JOIN aseguradora a ON a.id_aseguradora = e.id_aseguradora
JOIN conductor c   ON c.id_conductor   = e.id_conductor
JOIN juzgado j     ON j.id_juzgado     = e.id_juzgado
WHERE e.fecha_inicio = CURDATE();
