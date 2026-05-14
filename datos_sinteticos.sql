
INSERT INTO estado (estado) VALUES ('Activo'), ('Inactivo');

INSERT INTO tipo_persona (tipo, descuento_tarifa) VALUES
('General', 0),
('Estudiante', 50),
('Universitario', 20),
('Jubilado', 55),
('Discapacitado', 100);

INSERT INTO tipo_transporte (tipo) VALUES ('Colectivo'), ('Tren'), ('Subte');

INSERT INTO provincia (provincia) VALUES ('Buenos Aires'), ('CABA'), ('Santa Fe');

INSERT INTO departamento (departamento) VALUES ('Monserrat'), ('Castelar'), ('San Martin'), ('Rosario');

INSERT INTO calle (calle) VALUES ('Av. Libertador'), ('San Martín'), ('Rivadavia'), ('Colon');

INSERT INTO metodo_pago (metodo) VALUES ('Efectivo'), ('Débito'), ('Crédito'), ('Mercado Pago');

INSERT INTO tipo_punto_recarga (tipo) VALUES ('Kiosco'), ('Estación de Tren'), ('Terminal Automática');

INSERT INTO empresa (nombre) VALUES ('Empresa de Transporte S.A.'), ('Metrovías'), ('Trenes Argentinos');

INSERT INTO linea (nombre) VALUES ('Línea 136'), ('Línea 500'), ('Línea Sarmiento'), ('Línea A');

INSERT INTO usuario_sube (id_provincia, id_departamento, id_calle, id_tipo_persona, id_estado, nombre, apellido, dni, telefono, email, saldo)
VALUES (1, 1, 1, 3, 1, 'Juan', 'Goméz', '40123456', '1122334455', 'juangomez@mail.com', 5000.00),
(2, 2, 2, 2, 1, 'Paula', 'Torres', '45888999', '1166778899', 'paulatorres01@mail.com', 1200.00),
(1, 3, 3, 4, 1, 'Ricardo', 'Danes', '12333444', '1155443322', 'rdanes@mail.com', 3000.00),
(1, 1, 4, 1, 2, 'Mariano', 'Campos', '25666777', '1122112211', 'marianocamposg@mail.com', 0.00),
(3, 4, 2, 5, 1, 'Lionel', 'Fernandez', '33010010', '1133003300', 'lionelfer@mail.com', 500.00);


INSERT INTO punto_recarga (id_tipo_punto_recarga, id_provincia, id_departamento, id_calle, altura_calle)
VALUES (1, 1, 1, 1, '1200');

INSERT INTO chofer (id_linea, nombre, apellido, dni) VALUES
(1, 'Carlos', 'Gómez', '30111222'),  
(2, 'Jorge', 'Rodríguez', '32444555'), 
(3, 'Damián', 'López', '35666777');    

INSERT INTO turno (id_chofer, fecha, hora_inicio, hora_fin) VALUES
(1, '2026-05-10', '06:00:00', '14:00:00'), 
(2, '2026-05-10', '14:00:00', '23:30:00'),
(3, '2026-05-11', '08:00:00', '16:00:00');

INSERT INTO recarga (id_punto_recarga, id_sube, id_metodo_pago, monto) VALUES
(1, 1, 1, 1500.00), 
(1, 1, 4, 2000.00), 
(1, 1, 2, 500.00);  
