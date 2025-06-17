CREATE OR REPLACE FUNCTION apertura_de_funcion(f_id_sala int, f_fecha_inicio date, f_hora_inicio time, f_id_pelicula int) returns int as $$
DECLARE
f_id_funcion int;
f_duracion int;
f_capacidad int;
f_formato_peli char(10);
f_formato_sala char(10);
f_fechahora_inicio timestamp;
f_fechahora_fin timestamp;
f_fechahora_actual timestamp;
BEGIN
	if not exists(select 1 from sala_cine where id_sala = f_id_sala) then
		raise exception 'id de sala no válido.';
	end if;
	
	if not exists(select 1 from pelicula where id_pelicula = f_id_pelicula) then
		raise exception 'id de pelicula no válido.';
	end if;

	select duracion, formato into f_duracion, f_formato_peli
    from pelicula where id_pelicula = f_id_pelicula;

    select formato, capacidad into f_formato_sala, f_capacidad
    from sala_cine where id_sala = f_id_sala;

	if f_formato_sala != f_formato_peli then
        raise exception 'sala no habilitada para el formato de la pelicula';
    end if;

	f_fechahora_inicio := f_fecha_inicio + f_hora_inicio;
	f_fechahora_actual := CURRENT_TIMESTAMP;

	if f_fechahora_inicio <= f_fechahora_actual then
		raise exception 'no se permite abrir una nueva función con retroactividad.';
	end if;

	f_fechahora_fin := f_fechahora_inicio + (f_duracion || ' minutes')::interval;


	if exists(select 1 from funcion where id_sala = f_id_sala and
		((fecha_inicio + hora_inicio between f_fechahora_inicio and f_fechahora_fin) or (fecha_fin + hora_fin between f_fechahora_inicio and f_fechahora_fin) or(f_fechahora_inicio between fecha_inicio + hora_inicio and fecha_fin + hora_fin))		
		) then 
		raise exception 'no se permite solapar funciones en una sala.';
	end if;

-- si las validaciones pasan correctamente, entonces...

INSERT INTO funcion(id_sala, fecha_inicio, hora_inicio, fecha_fin, hora_fin, id_pelicula, butacas_disponibles)
VALUES (
	f_id_sala,
	f_fecha_inicio,
	f_hora_inicio,
	(f_fechahora_fin)::date,
	(f_fechahora_fin)::time,
	f_id_pelicula,
	f_capacidad
)
RETURNING id_funcion INTO f_id_funcion;

RETURN f_id_funcion;

EXCEPTION
		when others then
			raise notice '%', SQLERRM;
			RETURN -1;
END;
$$ LANGUAGE plpgsql;
