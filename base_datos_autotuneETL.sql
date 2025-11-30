create database AutoTuneETL
use AutoTuneETL

select * from DIM_cliente_destino
select * from DIM_empleados_destino
select * from DIM_servicios_destino
select * from DIM_vehiculo_destino
select * from H_ordenes_destino

CREATE TABLE DIM_cliente_destino (
    id INT identity(1,1) PRIMARY KEY,
	dui char(9),
    nombre VARCHAR(100),
    telefono VARCHAR(20),
    email VARCHAR(150),
	fecha_registro date,
);

CREATE TABLE DIM_empleados_destino (
    id INT identity(1,1) PRIMARY KEY,
    nombre VARCHAR(100),
	dui char(9),
    cargo VARCHAR(100),
	telefono char(8),
	correo varchar(100)
);

CREATE TABLE DIM_servicios_destino (
    id INT identity(1,1) PRIMARY KEY,
	nombre_servicio VARCHAR(150),
    precio DECIMAL(10,2)
);

CREATE TABLE DIM_vehiculo_destino (
    id INT identity(1,1) PRIMARY KEY,
    marca VARCHAR(100),
    modelo VARCHAR(100),
    placa VARCHAR(50),
	cliente_id int
);

CREATE TABLE H_ordenes_destino (
    id int identity(1,1) primary key,
	orden_id_origen INT,
    fecha_creacion date,
    fecha_finalizacion date,
    cliente_id int,
    vehiculo_id int,
    servicio_id int,
    empleado_id int,
    precio_total numeric(10,2),
    estado varchar(1),
	FOREIGN KEY (cliente_id) REFERENCES DIM_cliente_destino,
	FOREIGN KEY (vehiculo_id) REFERENCES DIM_vehiculo_destino(id),
	FOREIGN KEY (servicio_id) REFERENCES DIM_servicios_destino(id),
	FOREIGN KEY (empleado_id) REFERENCES DIM_empleados_destino(id)
);

