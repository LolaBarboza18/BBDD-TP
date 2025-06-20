SELECT apertura_de_funcion (id_sala, (f_inicio::timestamp)::date, (f_inicio::timestamp)::time,id_pelicula)
FROM datos_de_prueba
WHERE id_orden = 1;

