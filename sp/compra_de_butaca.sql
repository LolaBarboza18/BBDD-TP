CREATE OR REPLACE FUNCTION comprar_butaca(_id_funcion INT, _id_cliente INT, _fila INT, _butaca INT) RETURNS BOOLEAN AS $$
DECLARE
    _id_sala INT;
    filas_max INT;
    butacas_max INT;
    butaca_estado CHAR(15);
    cliente_actual INT;
BEGIN
    -- Validar existencia de la función
    SELECT id_sala INTO _id_sala FROM funcion WHERE id_funcion = _id_funcion;

    IF NOT FOUND THEN
        RAISE NOTICE 'id de función no válido';
        INSERT INTO error (
            operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion,
            nro_fila, nro_butaca, id_cliente, f_error, motivo
        ) VALUES (
            'compra de butaca', NULL, NOW(), NULL, _id_funcion,
            _fila, _butaca, _id_cliente, NOW(), 'id de función no válido'
        );
        RETURN FALSE;
    END IF;

    -- Validar rangos de fila y butaca
    SELECT nro_filas, nro_butacas_por_fila INTO filas_max, butacas_max
    FROM sala_cine WHERE id_sala = _id_sala;

    IF _fila < 1 OR _fila > filas_max OR _butaca < 1 OR _butaca > butacas_max THEN
        RAISE NOTICE 'número de fila o butaca inválido';
        INSERT INTO error (
            operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion,
            nro_fila, nro_butaca, id_cliente, f_error, motivo
        ) VALUES (
            'compra de butaca', _id_sala, NOW(), NULL, _id_funcion,
            _fila, _butaca, _id_cliente, NOW(), 'no existe número de fila ó butaca'
        );
        RETURN FALSE;
    END IF;

    -- Buscar estado actual de la butaca si existe
    SELECT estado, id_cliente INTO butaca_estado, cliente_actual
    FROM butaca_por_funcion
    WHERE id_funcion = _id_funcion AND nro_fila = _fila AND nro_butaca = _butaca;

    IF FOUND THEN
        IF butaca_estado IN ('ocupada', 'comprada') OR
           (butaca_estado = 'reservada' AND cliente_actual != _id_cliente) THEN
            RAISE NOTICE 'butaca ocupada por otre cliente';
            INSERT INTO error (
                operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion,
                nro_fila, nro_butaca, id_cliente, f_error, motivo
            ) VALUES (
                'compra de butaca', _id_sala, NOW(), NULL, _id_funcion,
                _fila, _butaca, _id_cliente, NOW(), 'butaca ocupada por otre cliente'
            );
            RETURN FALSE;
        END IF;

        -- Actualizar estado a comprada si es del mismo cliente o estaba anulada
        UPDATE butaca_por_funcion
        SET estado = 'comprada', id_cliente = _id_cliente
        WHERE id_funcion = _id_funcion AND nro_fila = _fila AND nro_butaca = _butaca;
    ELSE
        -- Insertar nueva butaca como comprada
        INSERT INTO butaca_por_funcion (
            id_funcion, nro_fila, nro_butaca, id_cliente, estado
        )
        OVERRIDING SYSTEM VALUE
        VALUES (
            _id_funcion, _fila, _butaca, _id_cliente, 'comprada'
        );

        -- Descontar una butaca disponible
        UPDATE funcion
        SET butacas_disponibles = butacas_disponibles - 1
        WHERE id_funcion = _id_funcion;
    END IF;

    RETURN TRUE;
END;
$$ LANGUAGE plpgsql;
