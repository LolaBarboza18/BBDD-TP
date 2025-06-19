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
existe_funcion bool;
existe_pelicula bool;
fechahora_valida bool;

BEGIN
	select exists(select 1 from sala_cine where id_sala = _id_sala) into existe_funcion;
	
	if not existe_funcion then insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
		values ('apertura de funcion', NULL, NOW(), NULL, _id_funcion, NULL, NULL, NULL, NOW(), 'sala de cine no válida');
		RETURN -1;
	end if;

	select exists (select 1 from pelicula where id_pelicula = _id_pelicula) into existe_pelicula;
	
	if not existe_pelicula then insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('apertura de funcion', NULL, NOW(), NULL, _id_funcion, NULL, NULL, NULL, NOW(), 'id de película no válido');
		RETURN -1;
	end if;

	select duracion, formato into _duracion, _formato_peli
    from pelicula where id_pelicula = _id_pelicula;

    select formato, capacidad into _formato_sala, _capacidad
    from sala_cine where id_sala = _id_sala;

	if _formato_sala != _formato_peli then
		insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('apertura de funcion', NULL, NOW(), NULL, _id_funcion, NULL, NULL, NULL, NOW(), 'sala no habilitada para el formato de la película');
		RETURN -1;
    end if;

	_fechahora_inicio := _fecha_inicio + _hora_inicio;
	_fechahora_actual := CURRENT_TIMESTAMP;

	if _fechahora_inicio <= _fechahora_actual then
		insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('apertura de funcion', NULL, NOW(), NULL, _id_funcion, NULL, NULL, NULL, NOW(), 'no se permite abrir una nueva función con retroactividad');
		RETURN -1;
	end if;

	_fechahora_fin := _fechahora_inicio + (_duracion || ' minutes')::interval;

	select exists(select 1 from funcion where id_sala = _id_sala and
		((fecha_inicio + hora_inicio between _fechahora_inicio and _fechahora_fin) or (fecha_fin + hora_fin between _fechahora_inicio and _fechahora_fin) or (_fechahora_inicio between fecha_inicio + hora_inicio and fecha_fin + hora_fin))) into fechahora_valida;
	if not fechahora_valida then insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('apertura de funcion', NULL, NOW(), NULL, _id_funcion, NULL, NULL, NULL, NOW(), 'no se permite solapar funciones en una sala');
		RETURN -1;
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

END;
$$ LANGUAGE plpgsql;
