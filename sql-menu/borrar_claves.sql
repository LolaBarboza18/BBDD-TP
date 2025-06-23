
-- DROP de PK
ALTER TABLE cliente DROP CONSTRAINT IF EXISTS pk_cliente;
ALTER TABLE sala_cine DROP CONSTRAINT IF EXISTS pk_sala_cine;
ALTER TABLE pelicula DROP CONSTRAINT IF EXISTS pk_pelicula;
ALTER TABLE funcion DROP CONSTRAINT IF EXISTS pk_funcion;
ALTER TABLE butaca_por_funcion DROP CONSTRAINT IF EXISTS pk_butaca_por_funcion;
ALTER TABLE error DROP CONSTRAINT IF EXISTS pk_error;
ALTER TABLE envio_email DROP CONSTRAINT IF EXISTS pk_envio_email;
ALTER TABLE datos_de_prueba DROP CONSTRAINT IF EXISTS pk_datos_de_prueba;
