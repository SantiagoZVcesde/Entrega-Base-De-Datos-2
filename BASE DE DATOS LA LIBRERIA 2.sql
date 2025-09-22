CREATE DATABASE laLibreria;
USE laLibreria;

CREATE TABLE cliente (
    idCliente INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(30) NOT NULL, 
    cedula VARCHAR(20) UNIQUE NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    correo VARCHAR(30) CHECK (correo LIKE '%@%.%'),
    direccion VARCHAR(50) NOT NULL,
    fecha_registro DATE DEFAULT GETDATE(),
);

CREATE TABLE proveedor (
    idProveedor INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(30) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    correo VARCHAR(30) CHECK (correo LIKE '%@%.%'), 
    direccion VARCHAR(50) NOT NULL,
    tipo_proveedor VARCHAR(20) DEFAULT 'General' NOT NULL,
);

CREATE TABLE editorial (
    idEditorial INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(30) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL,
    correo VARCHAR(30) CHECK (correo LIKE '%@%.%') NOT NULL,
    direccion VARCHAR(50) NOT NULL,
    pais VARCHAR(20) DEFAULT 'Colombia',
);

CREATE TABLE libros (
    idLibro INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(30) NOT NULL,
    genero VARCHAR(30),
    numeroPaginas INT CHECK (numeroPaginas > 0),
    tipoPasta VARCHAR(20) NOT NULL,
    edicion INT CHECK (edicion > 0),
    idEditorial INT NOT NULL,
    idProveedor INT NOT NULL,
    FOREIGN KEY (idEditorial) REFERENCES editorial(idEditorial),
    FOREIGN KEY (idProveedor) REFERENCES proveedor(idProveedor),
);

CREATE TABLE stock (
    idStock INT PRIMARY KEY NOT NULL,
    idLibro INT NOT NULL,
    cantidad INT CHECK (cantidad >= 0) NOT NULL,
    precioCosto DECIMAL(10,2) CHECK (precioCosto > 0) NOT NULL,
    precioRenta DECIMAL(10,2) CHECK (precioRenta > 0) NOT NULL,
    ubicacion VARCHAR(30) NOT NULL,
    fechaIngreso DATE DEFAULT GETDATE(),
    fechaSalida DATE,
    estado VARCHAR(20),
    FOREIGN KEY (idLibro) REFERENCES libros(idLibro),
);

CREATE TABLE renta (
    idRenta INT PRIMARY KEY NOT NULL,
    idCliente INT NOT NULL,
    idLibro INT NOT NULL,
    fechaRenta DATE DEFAULT GETDATE() NOT NULL,
    fechaDevolucion VARCHAR (100) NOT NULL,
    estado VARCHAR(20) DEFAULT 'Activa',
    FOREIGN KEY (idCliente) REFERENCES cliente(idCliente),
    FOREIGN KEY (idLibro) REFERENCES libros(idLibro),
);


INSERT INTO editorial (idEditorial, nombre, telefono, correo, direccion, pais) VALUES
(1, 'Penguin Random House', '123456789', 'contacto@penguin.com', 'Calle 123, NY', 'Estados Unidos'),
(2, 'HarperCollins', '987654321', 'info@harpercollins.com', 'Avenida 456, London', 'Reino Unido'),
(3, 'Macmillan', '555123456', 'contact@macmillan.com', 'Carrera 789, London', 'Reino Unido'),
(4, 'Planeta', '321654987', 'ventas@planeta.com', 'Diagonal 321, Barcelona', 'España'),
(5, 'Anaya', '654987321', 'info@anaya.com', 'Calle 654, Madrid', 'España'),
(6, 'Santillana', '789456123', 'contacto@santillana.com', 'Avenida 987, Buenos Aires', 'Argentina'),
(7, 'Fondo de Cultura', '456789123', 'ventas@fce.com', 'Carrera 555, CDMX', 'México'),
(8, 'Aguilar', '159753486', 'info@aguilar.com', 'Calle 888, Santiago', 'Chile'),
(9, 'Norma', '357159486', 'contacto@norma.com', 'Avenida 222, Bogotá', 'Colombia'),
(10, 'SM', '258147369', 'ventas@sm.com', 'Carrera 333, Medellín', 'Colombia');

INSERT INTO proveedor (idProveedor, nombre, telefono, correo, direccion, tipo_proveedor) VALUES
(1, 'Distribuciones Literarias', '111222333', 'ventas@dislit.com', 'Carrera 11 #22-33', 'Distribuidor'),
(2, 'Libros & Más', '444555666', 'pedidos@librosymas.com', 'Calle 44 #55-66', 'Minorista'),
(3, 'Proveedora Cultural', '777888999', 'info@procultural.com', 'Avenida 77 #88-99', 'Mayorista'),
(4, 'Distribuidora Nacional', '222333444', 'contacto@disnac.com', 'Diagonal 22 #33-44', 'Distribuidor'),
(5, 'Librería Continental', '555666777', 'ventas@libcontinental.com', 'Carrera 55 #66-77', 'Minorista'),
(6, 'ProveLibros', '888999000', 'pedidos@provelibros.com', 'Calle 88 #99-00', 'Mayorista'),
(7, 'DistriLectura', '333444555', 'info@distrilectura.com', 'Avenida 33 #44-55', 'Distribuidor'),
(8, 'Suministros Literarios', '666777888', 'contacto@suministroslit.com', 'Carrera 66 #77-88', 'Mayorista'),
(9, 'Libros Para Todos', '999000111', 'ventas@librosparatodos.com', 'Calle 99 #00-11', 'Minorista'),
(10, 'Proveedora Editorial', '123123123', 'pedidos@proveditorial.com', 'Avenida 12 #13-14', 'Distribuidor');

INSERT INTO cliente (idCliente, nombre, cedula, telefono, correo, direccion, fecha_registro) VALUES
(1, 'María González', '1234567890', '3001112233', 'maria@email.com', 'Calle 1 #2-3', '2023-01-15'),
(2, 'Carlos Rodríguez', '0987654321', '3002223344', 'carlos@email.com', 'Carrera 4 #5-6', '2023-02-20'),
(3, 'Ana Martínez', '1122334455', '3003334455', 'ana@email.com', 'Avenida 7 #8-9', '2023-03-10'),
(4, 'Jorge López', '2233445566', '3004445566', 'jorge@email.com', 'Diagonal 10 #11-12', '2023-04-05'),
(5, 'Laura Pérez', '3344556677', '3005556677', 'laura@email.com', 'Calle 13 #14-15', '2023-05-12'),
(6, 'David Sánchez', '4455667788', '3006667788', 'david@email.com', 'Carrera 16 #17-18', '2023-06-18'),
(7, 'Sofía Ramírez', '5566778899', '3007778899', 'sofia@email.com', 'Avenida 19 #20-21', '2023-07-22'),
(8, 'Daniel Torres', '6677889900', '3008889900', 'daniel@email.com', 'Diagonal 22 #23-24', '2023-08-30'),
(9, 'Elena Castro', '7788990011', '3009990011', 'elena@email.com', 'Calle 25 #26-27', '2023-09-05'),
(10, 'Pablo Mendoza', '8899001122', '3010001122', 'pablo@email.com', 'Carrera 28 #29-30', '2023-10-15');

INSERT INTO libros (idLibro, nombre, genero, numeroPaginas, tipoPasta, edicion, idEditorial, idProveedor) VALUES
(1, 'Cien años de soledad', 'Ficción', 432, 'Dura', 50, 9, 1),
(2, '1984', 'Ciencia Ficción', 328, 'Blanda', 75, 2, 3),
(3, 'Don Quijote', 'Ficción', 863, 'Dura', 400, 4, 2),
(4, 'El principito', 'Infantil', 96, 'Blanda', 80, 5, 4),
(5, 'Orgullo y prejuicio', 'Romance', 432, 'Blanda', 200, 1, 5),
(6, 'Crimen y castigo', 'Ficción', 671, 'Dura', 150, 7, 6),
(7, 'El amor en los tiempos', 'Romance', 368, 'Blanda', 40, 9, 7),
(8, 'Drácula', 'Terror', 418, 'Dura', 125, 3, 8),
(9, 'Harry Potter y la piedra', 'Ficción', 320, 'Blanda', 25, 2, 9),
(10, 'La sombra del viento', 'Ficción', 487, 'Blanda', 20, 4, 10);

INSERT INTO stock (idStock, idLibro, cantidad, precioCosto, precioRenta, ubicacion, fechaIngreso, fechaSalida, estado) VALUES
(1, 1, 15, 45000, 5000, 'Estante A1', '2023-01-10', NULL, 'Disponible'),
(2, 2, 8, 32000, 3500, 'Estante B2', '2023-02-15', NULL, 'Disponible'),
(3, 3, 5, 58000, 6000, 'Estante C3', '2023-03-20', NULL, 'Disponible'),
(4, 4, 20, 18000, 2000, 'Estante D4', '2023-04-25', NULL, 'Disponible'),
(5, 5, 12, 38000, 4000, 'Estante E5', '2023-05-30', NULL, 'Disponible'),
(6, 6, 7, 42000, 4500, 'Estante F6', '2023-06-05', NULL, 'Disponible'),
(7, 7, 10, 35000, 3800, 'Estante G7', '2023-07-10', NULL, 'Disponible'),
(8, 8, 6, 39000, 4200, 'Estante H8', '2023-08-15', NULL, 'Disponible'),
(9, 9, 18, 29000, 3000, 'Estante I9', '2023-09-20', NULL, 'Disponible'),
(10, 10, 9, 41000, 4300, 'Estante J10', '2023-10-25', NULL, 'Disponible');

INSERT INTO renta (idRenta, idCliente, idLibro, fechaRenta, fechaDevolucion, estado) VALUES
(1, 1, 1, '2023-11-01', '2023-11-15', 'Completada'),
(2, 2, 2, '2023-11-02', '2023-11-16', 'Completada'),
(3, 3, 3, '2023-11-03', '2023-11-17', 'Completada'),
(4, 4, 4, '2023-11-04', '2023-11-18', 'Completada'),
(5, 5, 5, '2023-11-05', '2023-11-19', 'Completada'),
(6, 6, 6, '2023-11-06', '2023-11-20', 'Completada'),
(7, 7, 7, '2023-11-07', '2023-11-21', 'Completada'),
(8, 8, 8, '2023-11-08', '2023-11-22', 'Completada'),
(9, 9, 9, '2023-11-09', '2023-11-23', 'Completada'),
(10, 10, 10, '2023-11-10', '2023-11-24', 'Completada');

SELECT *
FROM editorial

SELECT *
FROM proveedor

SELECT *
FROM cliente

SELECT *
FROM libros

SELECT *
FROM stock

SELECT *
FROM renta



ALTER TABLE cliente ADD preferencias_lectura VARCHAR(100);

ALTER TABLE proveedor ADD tiempo_entrega_dias INT DEFAULT 5;

ALTER TABLE editorial ADD sitio_web VARCHAR(100);

ALTER TABLE libros ADD ISBN VARCHAR(20);

ALTER TABLE stock ADD codigo_barras VARCHAR(50);

ALTER TABLE renta ADD multa_retraso DECIMAL(10,2) DEFAULT 0;



UPDATE cliente SET preferencias_lectura = 'Ficción, Romance' WHERE idCliente = 1;
UPDATE cliente SET preferencias_lectura = 'Ciencia Ficción, Terror' WHERE idCliente = 2;
UPDATE cliente SET preferencias_lectura = 'Infantil, No Ficción' WHERE idCliente = 3;

SELECT * 
FROM cliente

UPDATE proveedor SET tiempo_entrega_dias = 3 WHERE idProveedor IN (1, 4, 7);
UPDATE proveedor SET tiempo_entrega_dias = 7 WHERE idProveedor IN (2, 5, 9);
UPDATE proveedor SET tiempo_entrega_dias = 10 WHERE idProveedor IN (3, 6, 8, 10);

SELECT *
FROM proveedor

UPDATE editorial SET sitio_web = 'www.penguinrandomhouse.com' WHERE idEditorial = 1;
UPDATE editorial SET sitio_web = 'www.harpercollins.com' WHERE idEditorial = 2;
UPDATE editorial SET sitio_web = 'www.macmillan.com' WHERE idEditorial = 3;

SELECT *
FROM editorial

UPDATE libros SET ISBN = '978-3-16-148410-0' WHERE idLibro = 1;
UPDATE libros SET ISBN = '978-0-7432-7356-5' WHERE idLibro = 2;
UPDATE libros SET ISBN = '978-0-14-044909-9' WHERE idLibro = 3;

SELECT *
FROM libros

UPDATE stock SET codigo_barras = '1234567890123' WHERE idStock = 1;
UPDATE stock SET codigo_barras = '2345678901234' WHERE idStock = 2;
UPDATE stock SET codigo_barras = '3456789012345' WHERE idStock = 3;

SELECT *
FROM stock

UPDATE renta SET multa_retraso = 5000 WHERE idRenta = 1;
UPDATE renta SET multa_retraso = 7500 WHERE idRenta = 5;

SELECT *
FROM renta



SELECT l.nombre AS Libro, l.genero, e.nombre AS Editorial, e.pais
FROM libros l
INNER JOIN editorial e ON l.idEditorial = e.idEditorial;


SELECT l.nombre AS Libro, p.nombre AS Proveedor, p.tipo_proveedor, s.cantidad, s.precioRenta
FROM libros l
INNER JOIN proveedor p ON l.idProveedor = p.idProveedor
INNER JOIN stock s ON l.idLibro = s.idLibro;


SELECT r.idRenta, c.nombre AS Cliente, l.nombre AS Libro, r.fechaRenta, r.fechaDevolucion, r.estado
FROM renta r
INNER JOIN cliente c ON r.idCliente = c.idCliente
INNER JOIN libros l ON r.idLibro = l.idLibro;


SELECT s.idStock, l.nombre AS Libro, l.genero, e.nombre AS Editorial, s.cantidad, s.precioRenta, s.estado
FROM stock s
INNER JOIN libros l ON s.idLibro = l.idLibro
INNER JOIN editorial e ON l.idEditorial = e.idEditorial;


SELECT  c.idCliente, c.nombre AS Cliente,  c.correo,  l.nombre AS Libro,  e.nombre AS Editorial, r.fechaRenta,  r.fechaDevolucion, r.estado
FROM cliente c
INNER JOIN renta r ON c.idCliente = r.idCliente
INNER JOIN libros l ON r.idLibro = l.idLibro
INNER JOIN editorial e ON l.idEditorial = e.idEditorial
WHERE r.estado = 'Completada';
