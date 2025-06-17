CREATE FUNCTION apertura_de_funcion(f_id_sala int, f_fecha TIMESTAMP, f_hora_inicio int, f_id_pelicula int) returns int as $$
DECLARE
f_id_funcion int;
f_duracion int;
f_capacidad int;
f_formato_peli char(10);
f_formato_sala char(10);
BEGIN
	if not exists(select 1 from sala_cine where id_sala == f_id_sala) then
		raise exception 'id de sala no válido.';
	end if;
	
	if not exists(select 1 from pelicula where id_pelicula == f_id_pelicula) then
		raise exception 'id de pelicula no válido.';
	end if;

	if f_fecha <= NOW() then
		raise exception 'no se permite abrir una nueva función con retroactividad.';
	end if;

	select duracion, formato into f_duracion, f_formato_peli
    from pelicula where id_pelicula = f_id_pelicula;

    select formato, capacidad into f_formato_sala, f_capacidad
    from sala_cine where id_sala = f_id_sala;

	if exists(select 1 from funcion where id_sala = f_id_sala and
		f_fecha < fecha_fin and
		fecha_inicio < f_fecha + (f_duracion || 'minutes')::interval
		) then 
		raise exception 'no se permite solapar funciones en una sala.';
	end if;

	if f_formato_sala != f_formato_peli then
		raise exception 'sala no habilitada para el formato de la pelicula';
	end if;

-- si las validaciones pasan correctamente, entonces...

INSERT INTO funcion(id_sala, id_pelicula, fecha_inicio, hora_inicio, fecha_fin, hora_fin, id_pelicula, butacas_disponibles)
VALUES (
	f_id_sala,
	f_id_pelicula,
	f_fecha,
	f_fecha + (duracion || 'minutes')::interval
	f_capacidad
)
returning id_funcion into f_id_funcion;
-- falta hora_inicio, hora_fin

RETURN f_id_funcion;

EXCEPTION
		when others then
			RETURN -1;
END;
$$ LANGUAGE plpgsql;
