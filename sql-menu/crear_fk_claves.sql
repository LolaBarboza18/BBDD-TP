
-- Definición de FK
ALTER TABLE funcion ADD CONSTRAINT fk_funcion_pelicula FOREIGN KEY (id_pelicula)
REFERENCES pelicula (id_pelicula);
ALTER TABLE funcion ADD CONSTRAINT fk_funcion_sala FOREIGN KEY (id_sala)
REFERENCES sala_cine (id_sala);
ALTER TABLE butaca_por_funcion ADD CONSTRAINT fk_butaca_por_funcion_cliente FOREIGN KEY (id_cliente)
REFERENCES cliente (id_cliente);
ALTER TABLE error ADD CONSTRAINT fk_error_sala FOREIGN KEY (id_sala) REFERENCES sala_cine (id_sala);
ALTER TABLE error ADD CONSTRAINT fk_error_pelicula FOREIGN KEY (id_pelicula) REFERENCES pelicula (id_pelicula);
ALTER TABLE error ADD CONSTRAINT fk_error_funcion FOREIGN KEY (id_funcion) REFERENCES funcion (id_funcion);
ALTER TABLE error ADD CONSTRAINT fk_error_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
ALTER TABLE error ADD CONSTRAINT fk_error_butaca FOREIGN KEY (id_funcion, nro_fila, nro_butaca)
REFERENCES butaca_por_funcion (id_funcion, nro_fila, nro_butaca);

ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_sala FOREIGN KEY (id_sala) REFERENCES sala_cine (id_sala);
ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_pelicula FOREIGN KEY (id_pelicula) REFERENCES pelicula (id_pelicula);
ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_funcion FOREIGN KEY (id_funcion) REFERENCES funcion (id_funcion);
ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_butaca FOREIGN KEY (id_funcion,nro_fila, nro_butaca)
REFERENCES butaca_por_funcion (id_funcion,nro_fila, nro_butaca);
