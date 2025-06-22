CREATE OR REPLACE FUNCTION apertura_de_funcion(_id_sala INT, _f_inicio TIMESTAMP, _id_pelicula INT) RETURNS INT AS $$
DECLARE
    _duracion INTERVAL;
    _formato_sala CHAR(10);
    _formato_pelicula CHAR(10);
    _capacidad INT;
    _fecha_fin DATE;
    _hora_fin TIME;
    _fechahora_fin TIMESTAMP;
    _fechahora_actual TIMESTAMP := CURRENT_TIMESTAMP;
    _id_funcion INT;
    estaSolapado BOOLEAN;
    _fechahora_inicio_local TIMESTAMP := _f_inicio;  -- Variable local para la fecha y hora de inicio
BEGIN
    -- Validar existencia de sala
    IF NOT EXISTS (SELECT 1 FROM sala_cine WHERE id_sala = _id_sala) THEN
        INSERT INTO error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, f_error, motivo)
        VALUES ('apertura de funcion', _id_sala, _f_inicio, _id_pelicula, NULL, NOW(), 'id de sala no válido');
        RETURN -1;
    END IF;

    -- Validar existencia de película
    IF NOT EXISTS (SELECT 1 FROM pelicula WHERE id_pelicula = _id_pelicula) THEN
        INSERT INTO error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, f_error, motivo)
        VALUES ('apertura de funcion', _id_sala, _f_inicio, _id_pelicula, NULL, NOW(), 'id de película no válido');
        RETURN -1;
    END IF;

    -- Validar que la función sea despues de _fechahora_inicio_local
    IF _fechahora_inicio_local <= _fechahora_actual THEN
        INSERT INTO error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, f_error, motivo)
        VALUES ('apertura de funcion', _id_sala, _f_inicio, _id_pelicula, NULL, NOW(), 'no se permite abrir una nueva función con retroactividad');
        RETURN -1;
    END IF;

    -- Obtener datos de sala 
    SELECT formato, capacidad_total INTO _formato_sala, _capacidad
    FROM sala_cine WHERE id_sala = _id_sala;

	-- Obtener datos de pelicula 
    SELECT formato, duracion INTO _formato_pelicula, _duracion
    FROM pelicula WHERE id_pelicula = _id_pelicula;

    -- Validar formatos compatibles
    IF _formato_sala != _formato_pelicula THEN
        INSERT INTO error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, f_error, motivo)
        VALUES ('apertura de funcion', _id_sala, _f_inicio, _id_pelicula, NULL, NOW(), 'sala no habilitada para el formato de la película');
        RETURN -1;
    END IF;

    -- Calcular fecha y hora de fin
    _fechahora_fin := _fechahora_inicio_local + _duracion;
    _fecha_fin := _fechahora_fin::DATE;
    _hora_fin := _fechahora_fin::TIME;

    -- Varificar si la fecha y hora se pisa con otra funcion
    SELECT EXISTS (
        SELECT 1
        FROM funcion
        WHERE id_sala = _id_sala
        AND (_fechahora_inicio_local, _fechahora_fin) OVERLAPS ((fecha_inicio + hora_inicio)::timestamp, (fecha_fin + hora_fin)::timestamp)
    ) INTO estaSolapado;

    IF estaSolapado THEN
        INSERT INTO error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, f_error, motivo)
        VALUES ('apertura de funcion', _id_sala, _f_inicio, _id_pelicula, NULL, NOW(), 'no se permite solapar funciones en una sala');
        RETURN -1;
    END IF;

    -- Si esta todo bien se inserta en la tabla funcion, osea una nueva funcion
    INSERT INTO funcion(id_sala, fecha_inicio, hora_inicio, fecha_fin, hora_fin, id_pelicula, butacas_disponibles)
    VALUES (
        _id_sala,
        _fechahora_inicio_local::DATE,
        _fechahora_inicio_local::TIME,
        _fecha_fin,
        _hora_fin,
        _id_pelicula,
        _capacidad
    )
    RETURNING id_funcion INTO _id_funcion;

    RETURN _id_funcion;
END;
$$ LANGUAGE plpgsql;
