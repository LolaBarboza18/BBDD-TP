
-- Definición de PK
ALTER TABLE cliente ADD CONSTRAINT pk_cliente PRIMARY KEY (id_cliente);
ALTER TABLE sala_cine ADD CONSTRAINT pk_sala_cine PRIMARY KEY (id_sala);
ALTER TABLE pelicula ADD CONSTRAINT pk_pelicula PRIMARY KEY (id_pelicula);
ALTER TABLE funcion ADD CONSTRAINT pk_funcion PRIMARY KEY (id_funcion);
ALTER TABLE butaca_por_funcion ADD CONSTRAINT pk_butaca_por_funcion PRIMARY KEY (id_funcion, nro_fila, nro_butaca);
ALTER TABLE error ADD CONSTRAINT pk_error PRIMARY KEY (id_error);
ALTER TABLE envio_email ADD CONSTRAINT pk_envio_email PRIMARY KEY (id_email);
ALTER TABLE datos_de_prueba ADD CONSTRAINT pk_datos_de_prueba PRIMARY KEY (id_orden);



