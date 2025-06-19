-- Definición de FK
ALTER TABLE funcion DROP CONSTRAINT fk_funcion_pelicula;
ALTER TABLE funcion DROP CONSTRAINT fk_funcion_sala;
ALTER TABLE butaca_por_funcion DROP CONSTRAINT fk_butaca_por_funcion_cliente;
--ALTER TABLE error DROP CONSTRAINT fk_error_sala;
--ALTER TABLE error DROP CONSTRAINT fk_error_pelicula;
--ALTER TABLE error DROP CONSTRAINT fk_error_funcion;
--ALTER TABLE error DROP CONSTRAINT fk_error_cliente;
--ALTER TABLE error DROP CONSTRAINT fk_error_butaca;

-- ALTER TABLE datos_de_prueba DROP CONSTRAINT fk_datos_de_prueba_sala;
-- ALTER TABLE datos_de_prueba DROP CONSTRAINT fk_datos_de_prueba_pelicula;
-- ALTER TABLE datos_de_prueba DROP CONSTRAINT fk_datos_de_prueba_funcion;
-- ALTER TABLE datos_de_prueba DROP CONSTRAINT fk_datos_de_prueba_cliente;
-- ALTER TABLE datos_de_prueba DROP CONSTRAINT fk_datos_de_prueba_butaca;

-- Definición de PK
ALTER TABLE cliente DROP CONSTRAINT pk_cliente;
ALTER TABLE sala_cine DROP CONSTRAINT pk_sala_cine;
ALTER TABLE pelicula DROP CONSTRAINT pk_pelicula;
ALTER TABLE funcion DROP CONSTRAINT pk_funcion;
ALTER TABLE butaca_por_funcion DROP CONSTRAINT pk_butaca_por_funcion;
ALTER TABLE envio_email DROP CONSTRAINT pk_envio_email;

-- ALTER TABLE datos_de_prueba DROP CONSTRAINT pk_datos_de_prueba;

