    CREATE DATABASE parqueadero;
    USE parqueadero;
CREATE TABLE perfil_usuario (
    perfil_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL
);

CREATE TABLE estado_usuario (
    id_estado INT AUTO_INCREMENT PRIMARY KEY,
    estado ENUM('activo','inactivo') NOT NULL
);

CREATE TABLE usuario (
    usuario_id INT AUTO_INCREMENT PRIMARY KEY,
    tipo_documento VARCHAR(45) NOT NULL,
    numero_de_documento VARCHAR(45) NOT NULL UNIQUE,
    primer_nombre VARCHAR(45) NOT NULL,
    segundo_nombre VARCHAR(45),
    primer_apellido VARCHAR(45) NOT NULL,
    segundo_apellido VARCHAR(45),
    email VARCHAR(45) NOT NULL,
    celular VARCHAR(45) NOT NULL,
    fotografia VARCHAR(45),
    contraseña VARCHAR(100),
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    perfil_usuario_perfil_id INT NOT NULL,
    estado_usuario_id_estado INT NOT NULL,
    FOREIGN KEY (perfil_usuario_perfil_id)
        REFERENCES perfil_usuario(perfil_id),
    FOREIGN KEY (estado_usuario_id_estado)
        REFERENCES estado_usuario(id_estado)
);

CREATE TABLE vehiculos (
    id_vehiculos INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(45) NOT NULL UNIQUE,
    color VARCHAR(45),
    marca VARCHAR(45),
    modelo VARCHAR(45),
    usuario_usuario_id INT,
    FOREIGN KEY (usuario_usuario_id)
        REFERENCES usuario(usuario_id)
);

CREATE TABLE acceso (
    id_acceso INT AUTO_INCREMENT PRIMARY KEY,
    nombre_acceso VARCHAR(45) NOT NULL
);

CREATE TABLE movimientos_parqueadero (
    movimiento_id INT AUTO_INCREMENT PRIMARY KEY,
    vehiculos_id_vehiculos INT NOT NULL,
    acceso_id_acceso INT NOT NULL,
    fecha_entrada VARCHAR(45),
    hora_entrada VARCHAR(45),
    fecha_salida VARCHAR(45),
    hora_salida VARCHAR(45),
    FOREIGN KEY (vehiculos_id_vehiculos)
        REFERENCES vehiculos(id_vehiculos),
    FOREIGN KEY (acceso_id_acceso)
        REFERENCES acceso(id_acceso)
);

CREATE TABLE areas (
    area_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_area VARCHAR(45) NOT NULL,
    nivel VARCHAR(45) NOT NULL
);

CREATE TABLE celdas (
    id_celdas INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(45) NOT NULL,
    tipo_celda ENUM('carro','moto') NOT NULL,
    estado ENUM('ocupado','disponible') NOT NULL,
    vehiculos_id_vehiculos INT,
    areas_area_id INT NOT NULL,
    FOREIGN KEY (vehiculos_id_vehiculos)
        REFERENCES vehiculos(id_vehiculos),
    FOREIGN KEY (areas_area_id)
        REFERENCES areas(area_id)
);

CREATE TABLE incidencias (
    id_incidencias INT AUTO_INCREMENT PRIMARY KEY,
    vehiculos_id_vehiculos INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    tipo_incidencia VARCHAR(45) NOT NULL,
    FOREIGN KEY (vehiculos_id_vehiculos)
        REFERENCES vehiculos(id_vehiculos)
);

CREATE TABLE pico_placa (
    id_pico_placa INT AUTO_INCREMENT PRIMARY KEY,
    dia_semana VARCHAR(45) NOT NULL,
    ultimo_digito INT NOT NULL,
    vehiculos_id_vehiculos INT,
    FOREIGN KEY (vehiculos_id_vehiculos)
        REFERENCES vehiculos(id_vehiculos)
);


INSERT INTO perfil_usuario (nombre) VALUES
('Administrador'),
('Operador'),
('Usuario');

INSERT INTO estado_usuario (estado) VALUES
('activo'),
('inactivo');

INSERT INTO usuario
(tipo_documento, numero_de_documento, primer_nombre, segundo_nombre,
primer_apellido, segundo_apellido, email, celular, fotografia,
contraseña, perfil_usuario_perfil_id, estado_usuario_id_estado)
VALUES
('CC','1001','Carlos','Andrés','Pérez','Gómez','admin@mail.com','3001111111',NULL,'admin123',1,1),
('CC','1002','Laura','María','González','Ruiz','oper@mail.com','3002222222',NULL,'oper123',2,1),
('CC','1003','Juan',NULL,'Martínez','López','juan@mail.com','3003333333',NULL,NULL,3,1),
('CC','1004','Ana','Sofía','Ramírez','Torres','ana@mail.com','3004444444',NULL,NULL,3,1),
('CC','1005','Luis',NULL,'Hernández','Mora','luis@mail.com','3005555555',NULL,NULL,3,1),
('CC','1006','María','José','Castro','Díaz','maria@mail.com','3006666666',NULL,NULL,3,1),
('CC','1007','Pedro',NULL,'Vargas','Ríos','pedro@mail.com','3007777777',NULL,NULL,3,1),
('CC','1008','Sofía','Isabel','Morales','León','sofia@mail.com','3008888888',NULL,NULL,3,1),
('CC','1009','Diego',NULL,'Ortega','Paz','diego@mail.com','3009999999',NULL,NULL,3,1),
('CC','1010','Camila',NULL,'Flores','Núñez','camila@mail.com','3010000000',NULL,NULL,3,1);

INSERT INTO acceso (nombre_acceso) VALUES
('Entrada Norte'),
('Entrada Sur'),
('Salida Norte'),
('Salida Sur');

INSERT INTO areas (nombre_area, nivel) VALUES
('Área A','1'),
('Área B','1'),
('Área C','2'),
('Área D','2');

INSERT INTO vehiculos
(placa, color, marca, modelo, usuario_usuario_id)
VALUES
('ABC123','Rojo','Chevrolet','Spark',3),
('DEF456','Azul','Mazda','3',4),
('GHI789','Negro','Toyota','Corolla',5),
('JKL012','Blanco','Renault','Logan',6),
('MNO345','Gris','Kia','Rio',7),
('PQR678','Verde','Hyundai','Accent',8),
('STU901','Plateado','Nissan','Versa',9),
('VWX234','Negro','Ford','Fiesta',10),
('YZA567','Rojo','Honda','Civic',3),
('BCD890','Azul','Volkswagen','Jetta',4);

INSERT INTO pico_placa (dia_semana, ultimo_digito, vehiculos_id_vehiculos)
VALUES
('Lunes',1,NULL),
('Lunes',2,NULL),
('Martes',3,NULL),
('Martes',4,NULL),
('Miércoles',5,NULL),
('Miércoles',6,NULL),
('Jueves',7,NULL),
('Jueves',8,NULL),
('Viernes',9,NULL),
('Viernes',0,NULL);

INSERT INTO movimientos_parqueadero
(vehiculos_id_vehiculos, acceso_id_acceso,
fecha_entrada, hora_entrada, fecha_salida, hora_salida)
VALUES
(1,1,'2025-03-01','08:00','2025-03-01','10:00'),
(2,1,'2025-03-01','08:30','2025-03-01','11:00'),
(3,2,'2025-03-02','09:00','2025-03-02','12:00'),
(4,2,'2025-03-02','09:15','2025-03-02','13:00'),
(5,1,'2025-03-03','07:45','2025-03-03','10:30'),
(6,1,'2025-03-03','08:10','2025-03-03','11:40'),
(7,2,'2025-03-04','09:20','2025-03-04','12:50'),
(8,2,'2025-03-04','10:00','2025-03-04','14:00'),
(9,1,'2025-03-05','08:00','2025-03-05','11:00'),
(10,1,'2025-03-05','08:30','2025-03-05','12:30');

INSERT INTO incidencias
(vehiculos_id_vehiculos, fecha, hora, tipo_incidencia)
VALUES
(1,'2025-03-01','09:00','Rayón'),
(3,'2025-03-02','10:30','Choque leve'),
(5,'2025-03-03','09:15','Golpe contra muro'),
(7,'2025-03-04','11:00','Rayón'),
(9,'2025-03-05','10:45','Choque leve');

INSERT INTO celdas
(codigo, tipo_celda, estado, vehiculos_id_vehiculos, areas_area_id)
VALUES
('A1','carro','ocupado',1,1),
('A2','carro','ocupado',2,1),
('A3','carro','disponible',NULL,1),
('B1','carro','ocupado',3,2),
('B2','carro','disponible',NULL,2),
('C1','carro','ocupado',4,3),
('C2','moto','ocupado',5,3),
('D1','carro','disponible',NULL,4),
('D2','moto','ocupado',6,4),
('D3','carro','ocupado',7,4);











