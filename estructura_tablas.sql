CREATE TABLE provincia (
    id SERIAL PRIMARY KEY,
    provincia VARCHAR(100)
);

CREATE TABLE departamento (
    id SERIAL PRIMARY KEY,
    departamento VARCHAR(100)
);

CREATE TABLE calle (
    id SERIAL PRIMARY KEY,
    calle VARCHAR(100)
);

CREATE TABLE estado (
    id SERIAL PRIMARY KEY,
    estado VARCHAR(50)
);

CREATE TABLE tipo_transporte (
    id SERIAL PRIMARY KEY,
    tipo VARCHAR(50)
);

CREATE TABLE tipo_persona (
    id SERIAL PRIMARY KEY,
    tipo VARCHAR(50),
    descuento_tarifa DECIMAL(5,2)
);

CREATE TABLE tipo_punto_recarga (
    id SERIAL PRIMARY KEY,
    tipo VARCHAR(50)
);

CREATE TABLE metodo_pago (
    id SERIAL PRIMARY KEY,
    metodo VARCHAR(50)
);

CREATE TABLE empresa (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE linea (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE usuario_sube (
    id SERIAL PRIMARY KEY,
    id_provincia INTEGER,
    id_departamento INTEGER,
    id_calle INTEGER,
    id_tipo_persona INTEGER,
    id_estado INTEGER,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    dni VARCHAR(20),
    telefono VARCHAR(20),
    email VARCHAR(100),
    fecha_alta DATE DEFAULT CURRENT_DATE,
    saldo DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (id_provincia) REFERENCES provincia(id),
    FOREIGN KEY (id_departamento) REFERENCES departamento(id),
    FOREIGN KEY (id_calle) REFERENCES calle(id),
    FOREIGN KEY (id_tipo_persona) REFERENCES tipo_persona(id),
    FOREIGN KEY (id_estado) REFERENCES estado(id)
);

CREATE TABLE punto_recarga (
    id SERIAL PRIMARY KEY,
    id_tipo_punto_recarga INTEGER,
    id_provincia INTEGER,
    id_departamento INTEGER,
    id_calle INTEGER,
    altura_calle VARCHAR(10),
    FOREIGN KEY (id_tipo_punto_recarga) REFERENCES tipo_punto_recarga(id),
    FOREIGN KEY (id_provincia) REFERENCES provincia(id),
    FOREIGN KEY (id_departamento) REFERENCES departamento(id),
    FOREIGN KEY (id_calle) REFERENCES calle(id)
);

CREATE TABLE recarga (
    id SERIAL PRIMARY KEY,
    id_punto_recarga INTEGER,
    id_sube INTEGER,
    id_metodo_pago INTEGER,
    fecha DATE DEFAULT CURRENT_DATE,
    hora TIME DEFAULT CURRENT_TIME,
    monto DECIMAL(10,2),
    FOREIGN KEY (id_punto_recarga) REFERENCES punto_recarga(id),
    FOREIGN KEY (id_sube) REFERENCES usuario_sube(id),
    FOREIGN KEY (id_metodo_pago) REFERENCES metodo_pago(id)
);

CREATE TABLE chofer (
    id SERIAL PRIMARY KEY,
    id_linea INTEGER,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    dni VARCHAR(20),
    FOREIGN KEY (id_linea) REFERENCES linea(id)
);

CREATE TABLE turno (
    id SERIAL PRIMARY KEY,
    id_chofer INTEGER,
    fecha DATE,
    hora_inicio TIME,
    hora_fin TIME,
    FOREIGN KEY (id_chofer) REFERENCES chofer(id)
);

CREATE TABLE boleto_viaje (
    id SERIAL PRIMARY KEY,
    id_sube INTEGER,
    id_tipo_transporte INTEGER,
    id_linea INTEGER,
    id_empresa INTEGER,
    fecha DATE DEFAULT CURRENT_DATE,
    hora TIME DEFAULT CURRENT_TIME,
    tarifa DECIMAL(10,2),
    FOREIGN KEY (id_sube) REFERENCES usuario_sube(id),
    FOREIGN KEY (id_tipo_transporte) REFERENCES tipo_transporte(id),
    FOREIGN KEY (id_linea) REFERENCES linea(id),
    FOREIGN KEY (id_empresa) REFERENCES empresa(id)
);