-- Definición de PK
ALTER TABLE cliente ADD CONSTRAINT pk_cliente PRIMARY KEY (id_cliente);
ALTER TABLE sala_cine ADD CONSTRAINT pk_sala_cine PRIMARY KEY (id_sala);
ALTER TABLE pelicula ADD CONSTRAINT pk_pelicula PRIMARY KEY (id_pelicula);
ALTER TABLE funcion ADD CONSTRAINT pk_funcion PRIMARY KEY (id_funcion);
ALTER TABLE butaca_por_funcion ADD CONSTRAINT pk_butaca_por_funcion PRIMARY KEY (id_funcion, nro_fila, nro_butaca);
ALTER TABLE error ADD CONSTRAINT pk_error PRIMARY KEY (id_error);
ALTER TABLE envio_email ADD CONSTRAINT pk_envio_email PRIMARY KEY (id_email);
-- ALTER TABLE datos_de_prueba ADD CONSTRAINT pk_datos_de_prueba PRIMARY KEY (id_orden);

-- Definición de FK
ALTER TABLE funcion ADD CONSTRAINT fk_funcion_pelicula FOREIGN KEY (id_pelicula)
REFERENCES pelicula (id_pelicula);
ALTER TABLE funcion ADD CONSTRAINT fk_funcion_sala FOREIGN KEY (id_sala)
REFERENCES sala_cine (id_sala);
ALTER TABLE butaca_por_funcion ADD CONSTRAINT fk_butaca_por_funcion_cliente FOREIGN KEY (id_cliente)
REFERENCES cliente (id_cliente);
--ALTER TABLE error ADD CONSTRAINT fk_error_sala FOREIGN KEY (id_sala) REFERENCES sala_cine (id_sala);
--ALTER TABLE error ADD CONSTRAINT fk_error_pelicula FOREIGN KEY (id_pelicula) REFERENCES pelicula (id_pelicula);
--ALTER TABLE error ADD CONSTRAINT fk_error_funcion FOREIGN KEY (id_funcion) REFERENCES funcion (id_funcion);
--ALTER TABLE error ADD CONSTRAINT fk_error_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
--ALTER TABLE error ADD CONSTRAINT fk_error_butaca FOREIGN KEY (id_funcion, nro_fila, nro_butaca)
--REFERENCES butaca_por_funcion (id_funcion, nro_fila, nro_butaca);

-- ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_sala FOREIGN KEY (id_sala) REFERENCES sala_cine (id_sala);
-- ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_pelicula FOREIGN KEY (id_pelicula) REFERENCES pelicula (id_pelicula);
-- ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_funcion FOREIGN KEY (id_funcion) REFERENCES funcion (id_funcion);
-- ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente);
-- ALTER TABLE datos_de_prueba ADD CONSTRAINT fk_datos_de_prueba_butaca FOREIGN KEY (id_funcion,nro_fila, nro_butaca)
-- REFERENCES butaca_por_funcion (id_funcion,nro_fila, nro_butaca);


