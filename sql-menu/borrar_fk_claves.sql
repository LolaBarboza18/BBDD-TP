
-- DROP de FK
ALTER TABLE funcion DROP CONSTRAINT IF EXISTS fk_funcion_pelicula;
ALTER TABLE funcion DROP CONSTRAINT IF EXISTS fk_funcion_sala;

ALTER TABLE butaca_por_funcion DROP CONSTRAINT IF EXISTS fk_butaca_por_funcion_cliente;

ALTER TABLE error DROP CONSTRAINT IF EXISTS fk_error_sala;
ALTER TABLE error DROP CONSTRAINT IF EXISTS fk_error_pelicula;
ALTER TABLE error DROP CONSTRAINT IF EXISTS fk_error_funcion;
ALTER TABLE error DROP CONSTRAINT IF EXISTS fk_error_cliente;
ALTER TABLE error DROP CONSTRAINT IF EXISTS fk_error_butaca;

ALTER TABLE datos_de_prueba DROP CONSTRAINT IF EXISTS fk_datos_de_prueba_sala;
ALTER TABLE datos_de_prueba DROP CONSTRAINT IF EXISTS fk_datos_de_prueba_pelicula;
ALTER TABLE datos_de_prueba DROP CONSTRAINT IF EXISTS fk_datos_de_prueba_funcion;
ALTER TABLE datos_de_prueba DROP CONSTRAINT IF EXISTS fk_datos_de_prueba_cliente;
ALTER TABLE datos_de_prueba DROP CONSTRAINT IF EXISTS fk_datos_de_prueba_butaca;
