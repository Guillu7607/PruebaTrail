DROP DATABASE IF EXISTS trail;
CREATE DATABASE trail CHARACTER SET utf8mb4;
USE trail;

CREATE TABLE organizador (
    idorganizador INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    telefono      VARCHAR(20)
);

CREATE TABLE carrera (
    idcarrera     INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    distancia_km  INT NOT NULL,
    fecha         DATE NOT NULL,
    idorganizador INT NOT NULL,
    FOREIGN KEY (idorganizador) REFERENCES organizador(idorganizador)
);

CREATE TABLE corredor (
    idcorredor    INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100) NOT NULL,
    telefono      VARCHAR(20),
    dni             VARCHAR(9)
);

CREATE TABLE inscripcion (
    idinscripcion  INT AUTO_INCREMENT PRIMARY KEY,
    idcarrera      INT NOT NULL,
    idcorredor     INT NOT NULL,
    dorsal         INT NOT NULL,
    tiempo_minutos INT NULL,
    UNIQUE (idcarrera, idcorredor),
    UNIQUE (idcarrera, dorsal),
    FOREIGN KEY (idcarrera)  REFERENCES carrera(idcarrera),
    FOREIGN KEY (idcorredor) REFERENCES corredor(idcorredor)
);

CREATE TABLE patrocinador (
    idpatrocinador INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(100) NOT NULL,
    telefono       VARCHAR(20)
);

CREATE TABLE patrocinio (
    idpatrocinio   INT AUTO_INCREMENT PRIMARY KEY,
    idcarrera      INT NOT NULL,
    idpatrocinador INT NOT NULL,
    importe        INT NOT NULL,
    tipo           VARCHAR(30) NOT NULL,
    UNIQUE (idcarrera, idpatrocinador),
    FOREIGN KEY (idcarrera)      REFERENCES carrera(idcarrera),
    FOREIGN KEY (idpatrocinador) REFERENCES patrocinador(idpatrocinador)
);

INSERT INTO organizador (idorganizador, nombre, telefono) VALUES
(1, 'Club Montaña Sierra Norte', '600111222'),
(2, 'Trail Picos Asociación',    '600333444'),
(3, 'Deportes Valle Alto',       '600555666');

INSERT INTO carrera (idcarrera, nombre, distancia_km, fecha, idorganizador) VALUES
(1, 'Trail del Pico Lobo',       21, '2026-05-17', 1),
(2, 'Ultra Picos de Europa',     65, '2026-09-12', 2),
(3, 'Carrera del Hayedo',        12, '2026-10-25', 1),
(4, 'Kilómetro Vertical Cumbre',  5, '2027-04-11', 3),
(5, 'Trail Nocturno del Valle',  15, '2027-06-19', 3),
(6, 'Subida a la Ermita',         8, '2027-06-19', 2);

INSERT INTO corredor (idcorredor, nombre, telefono, dni) VALUES
 (1,'Lucía Fernández Gómez', '+34 612 345 678', '12345678A'),
 (2,'Carlos Martín Ruiz', '+34 623 456 789', '23456789B'),
 (3,'Sofía Navarro Díaz', '634567890', '34567890C'),
 (4,'Javier Morales Sánchez', '+34 645 678 901', '45678901D'),
 (5,'Elena Jiménez Castro', '656789012', NULL),
 (6,'Diego Romero Ortega', '+34 667 890 123', '67890123F'),
 (7,'Marta Delgado Blanco', NULL, '78901234G'),
 (8,'Alejandro Serrano Molina', '+34 689 012 345', '89012345H');

-- Las carreras 4 y 5 no tienen inscripciones: sirven para probar el borrado.
-- Las carreras 5 y 6 son el mismo día: el corredor 3 (inscrito en la 6) no puede apuntarse a la 5
INSERT INTO inscripcion (idcarrera, idcorredor, dorsal, tiempo_minutos) VALUES
(1, 1, 101, 128),
(1, 2, 102, 117),
(1, 3, 103, 141),
(1, 4, 104, NULL),
(2, 2, 201, 512),
(2, 5, 202, 547),
(2, 6, 203, NULL),
(3, 1, 301, 63),
(3, 7, 302, 71),
(6, 3, 601, NULL);

INSERT INTO patrocinador (idpatrocinador, nombre, telefono) VALUES
(1, 'Zapatillas Cumbre',  '910000001'),
(2, 'Aguas del Manantial','910000002'),
(3, 'Frutos Secos La Era','910000003'),
(4, 'Seguros Altura',     '910000004'),
(5, 'Óptica Horizonte',   '910000005');

INSERT INTO patrocinio (idcarrera, idpatrocinador, importe, tipo) VALUES
(1, 1, 3000, 'principal'),
(1, 2,  800, 'colaborador'),
(2, 4, 5000, 'principal'),
(2, 3,  600, 'proveedor'),
(3, 2,  500, 'colaborador'),
(4, 1, 1200, 'principal'),
(4, 3,  300, 'proveedor');
