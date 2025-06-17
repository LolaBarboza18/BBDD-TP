

CREATE FUNCTION reservar_butaca(p_id_funcion INT,p_id_cliente INT,p_nro_fila INT,p_nro_butaca INT) RETURNS BOOLEAN AS $$

declare
    v_id_sala INT;
    v_nro_filas INT;
    v_nro_butacas_por_fila INT;
    v_estado_existente CHAR(15);
    v_butacas_disponibles INT;

begin
    -- Valida que el id de "función" exista, despues del select found es true o false depende de si asignó algo a las variables
    SELECT id_sala, butacas_disponibles INTO v_id_sala, v_butacas_disponibles FROM funcion WHERE id_funcion = p_id_funcion;

    IF NOT FOUND THEN
        INSERT INTO error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion,nro_fila, nro_butaca, id_cliente, f_error, motivo )
	VALUES ('reserva butaca', NULL, NOW(), NULL, p_id_funcion, p_nro_fila, p_nro_butaca, p_id_cliente, NOW(), 'id de función no válido');
        RETURN FALSE;
    END IF;

    -- Valida que el cliente exista
    IF NOT EXISTS (SELECT 1 FROM cliente WHERE id_cliente = p_id_cliente) THEN
        INSERT INTO error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion,nro_fila, nro_butaca, id_cliente, f_error, motivo)
        VALUES ('reserva butaca', v_id_sala, NOW(), NULL, p_id_funcion,p_nro_fila, p_nro_butaca, p_id_cliente, NOW(), 'id de cliente no válido');
        RETURN FALSE;
    END IF;

    -- Obtener los numeros de filas y butacas de id_sala
    SELECT nro_filas, nro_butacas_por_fila INTO v_nro_filas, v_nro_butacas_por_fila FROM sala_cine WHERE id_sala = v_id_sala;

    -- Una vez que obtengo esos datos, valido el rango de numero de fila y numero de butaca
    IF p_nro_fila < 1 OR p_nro_fila > v_nro_filas OR p_nro_butaca < 1 OR p_nro_butaca > v_nro_butacas_por_fila THEN
        INSERT INTO error(operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        VALUES ('reserva butaca', v_id_sala, NOW(), NULL, p_id_funcion, p_nro_fila, p_nro_butaca, p_id_cliente, NOW(), 'no existe número de fila ó butaca');
        RETURN FALSE;
    END IF;

    -- Valida que la función tenga butacas disponibles
    IF v_butacas_disponibles <= 0 THEN
        INSERT INTO error(operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        VALUES ('reserva butaca', v_id_sala, NOW(), NULL, p_id_funcion, p_nro_fila, p_nro_butaca, p_id_cliente, NOW(), 'sala completa para la función');
        RETURN FALSE;
    END IF;

    -- Valida que el número de fila y butaca no esté reservada o comprada
    SELECT estado INTO v_estado_existente FROM butaca_por_funcion WHERE id_funcion = p_id_funcion AND nro_fila = p_nro_fila AND nro_butaca = p_nro_butaca;

    IF FOUND AND v_estado_existente IN ('reservada', 'comprada') THEN
        INSERT INTO error(operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        VALUES ('reserva butaca', v_id_sala, NOW(), NULL, p_id_funcion, p_nro_fila, p_nro_butaca, p_id_cliente, NOW(), 'butaca no disponible para la función');
        RETURN FALSE;
    END IF;

    -- Pasaron las validaciones, reservar butaca: actualizo la butaca (si estaba anulada) o inserto - found se refiere a la consulta anterior al if
    IF FOUND THEN UPDATE butaca_por_funcion SET id_cliente = p_id_cliente, estado = 'reservada' WHERE id_funcion = p_id_funcion AND nro_fila = p_nro_fila AND nro_butaca = p_nro_butaca;
    ELSE
        INSERT INTO butaca_por_funcion(id_funcion, nro_fila, nro_butaca, id_cliente, estado)
        VALUES (p_id_funcion, p_nro_fila, p_nro_butaca, p_id_cliente, 'reservada');
    END IF;

    -- Actualizar la cantidad de butacas disponibles
    UPDATE funcion SET butacas_disponibles = butacas_disponibles - 1 WHERE id_funcion = p_id_funcion;

    RETURN TRUE;
end;
$$ LANGUAGE plpgsql;





