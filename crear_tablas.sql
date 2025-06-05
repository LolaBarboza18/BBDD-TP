CREATE TABLE cliente (
	id_cliente INT GENERATED ALWAYS AS IDENTITY,
	nombre TEXT,
	apellido TEXT,
	dni INT,
	fecha_nacimiento DATE,
	telefono CHAR(12),
	email TEXT -- válido
);
CREATE TABLE sala_cine(
id_sala int GENERATED ALWAYS AS IDENTITY,
nombre text,
formato char(10), --`2d', `3d', `4d'
nro_filas int,
nro_butacas_por_fila int,
capacidad_total int --filas por butacas_por_fila
);
CREATE TABLE pelicula(
id_pelicula int GENERATED ALWAYS AS IDENTITY,
titulo text,
duracion interval,
director varchar(40),
origen varchar(60), --país/es que la produjo
formato char(10) --`2d', `3d', `4d'
);
CREATE TABLE funcion(
id_funcion int GENERATED ALWAYS AS IDENTITY,
id_sala int,
fecha_inicio date,
hora_inicio time,
fecha_fin date, --considerar duración de la película
hora_fin time, --considerar duración de la película
id_pelicula int,
butacas_disponibles int
);
CREATE TABLE butaca_por_funcion(
id_funcion int GENERATED ALWAYS AS IDENTITY,
nro_fila int, --entre 1 y sala_de_cine.nro_filas
nro_butaca int, --entre 1 y sala_de_cine.nro_butacas_por_fila
id_cliente int,
estado char(15) --`reservada', `comprada', `anulada'
);
CREATE TABLE error(
id_error int GENERATED ALWAYS AS IDENTITY,
operacion char(20),
--`nueva funcion', `reserva butaca', `compra butaca', `anulacion reserva'
id_sala int,
f_inicio_funcion timestamp, --fecha y hora de inicio de la función
id_pelicula int,
id_funcion int,
nro_fila int,
nro_butaca int,
id_cliente int,
f_error timestamp,
motivo varchar(80)
);
CREATE TABLE envio_email(
id_email int GENERATED ALWAYS AS IDENTITY,
f_generacion timestamp,
email_cliente text,
asunto text,
cuerpo text,
f_envio timestamp,
estado char(10) --`pendiente', `enviado'
);
CREATE TABLE datos_de_prueba(
id_orden int GENERATED ALWAYS AS IDENTITY, --en qué orden se ejecutarán las transacciones
operacion char(20),
--`nueva funcion', `reserva butaca', `compra butaca', `anulacion reserva'
id_sala int,
f_inicio_funcion timestamp, --fecha y hora de inicio de la función
id_pelicula int,
id_funcion int,
nro_fila int,
nro_butaca int,
id_cliente int
);

