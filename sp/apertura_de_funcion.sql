CREATE OR REPLACE FUNCTION apertura_de_funcion(_id_sala int, _fecha_inicio date, _hora_inicio time, _id_pelicula int) returns int as $$
DECLARE
_id_funcion int;
_duracion int;
_capacidad int;
_formato_peli char(10);
_formato_sala char(10);
_fechahora_inicio timestamp;
_fechahora_fin timestamp;
_fechahora_actual timestamp;
BEGIN
	if not exists(select 1 from sala_cine where id_sala = _id_sala) then
		raise exception 'id de sala no válido.';
	end if;
	
	if not exists(select 1 from pelicula where id_pelicula = _id_pelicula) then
		raise exception 'id de pelicula no válido.';
	end if;

	select duracion, formato into _duracion, _formato_peli
    from pelicula where id_pelicula = _id_pelicula;

    select formato, capacidad into _formato_sala, _capacidad
    from sala_cine where id_sala = _id_sala;

	if _formato_sala != _formato_peli then
        raise exception 'sala no habilitada para el formato de la pelicula';
    end if;

	_fechahora_inicio := _fecha_inicio + _hora_inicio;
	_fechahora_actual := CURRENT_TIMESTAMP;

	if _fechahora_inicio <= _fechahora_actual then
		raise exception 'no se permite abrir una nueva función con retroactividad.';
	end if;

	_fechahora_fin := _fechahora_inicio + (_duracion || ' minutes')::interval;


	if exists(select 1 from funcion where id_sala = _id_sala and
		((fecha_inicio + hora_inicio between _fechahora_inicio and _fechahora_fin) or (fecha_fin + hora_fin between _fechahora_inicio and _fechahora_fin) or (_fechahora_inicio between fecha_inicio + hora_inicio and fecha_fin + hora_fin))		
		) then 
		raise exception 'no se permite solapar funciones en una sala.';
	end if;

-- si las validaciones pasan correctamente, entonces...

INSERT INTO funcion(id_sala, fecha_inicio, hora_inicio, fecha_fin, hora_fin, id_pelicula, butacas_disponibles)
VALUES (
	_id_sala,
	_fecha_inicio,
	_hora_inicio,
	(_fechahora_fin)::date,
	(_fechahora_fin)::time,
	_id_pelicula,
	_capacidad
)
RETURNING id_funcion INTO _id_funcion;

RETURN _id_funcion;

EXCEPTION
		when others then
			raise notice '%', SQLERRM;
			RETURN -1;
END;
$$ LANGUAGE plpgsql;
