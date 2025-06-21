

create or replace function reservar_butaca(_id_funcion int,_nro_fila int, _nro_butaca int,_id_cliente int) returns boolean as $$

DECLARE
    v_id_sala int;--
    v_nro_filas int;--
    v_nro_butacas_por_fila int;--
    v_estado_existente char(15);
    v_butacas_disponibles int;--
    existe_funcion bool;
    existe_cliente bool;

BEGIN
          
     --Valida que el id de "función" exista        
	select exists (select 1 from funcion where id_funcion = _id_funcion) into existe_funcion;
		if not existe_funcion then insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion,nro_fila, nro_butaca, id_cliente, f_error, motivo )
		values ('reserva butaca', null, now(), null, _id_funcion, _nro_fila, _nro_butaca, _id_cliente, now(), 'id de función no válido');
		return false;
	end if;
	
	-- cargo variables para usarlas mas adelante	 
	select id_sala, butacas_disponibles into v_id_sala, v_butacas_disponibles from funcion where id_funcion = _id_funcion;	 
    select nro_filas, nro_butacas_por_fila into v_nro_filas, v_nro_butacas_por_fila from sala_cine where id_sala = v_id_sala;

    -- Valida que el cliente exista   
    select exists (select 1 from cliente where id_cliente = _id_cliente) into existe_cliente;
        if not existe_cliente then insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion,nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('reserva butaca', v_id_sala, now(), null, _id_funcion,_nro_fila, _nro_butaca, _id_cliente, now(), 'id de cliente no válido');
        return false;
    end if;

    -- Una vez que obtengo esos datos, valido el rango de numero de fila y numero de butaca
    if _nro_fila < 1 or _nro_fila > v_nro_filas or _nro_butaca < 1 or _nro_butaca > v_nro_butacas_por_fila then
        insert into error(operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('reserva butaca', v_id_sala, now(), null, _id_funcion, _nro_fila, _nro_butaca, _id_cliente, now(), 'no existe número de fila ó butaca');
        return false;
    end if;

    -- Valida que la función tenga butacas disponibles
    if v_butacas_disponibles <= 0 then
        insert into error(operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('reserva butaca', v_id_sala, now(), null, _id_funcion, _nro_fila, _nro_butaca, _id_cliente, now(), 'sala completa para la función');
        return false;
    end if;

    -- carga en v_estado_existente el estado de la butaca para luego validar
    select estado into v_estado_existente from butaca_por_funcion where id_funcion = _id_funcion and nro_fila = _nro_fila and nro_butaca = _nro_butaca;

    if found and v_estado_existente in ('reservada', 'comprada') then
        insert into error(operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('reserva butaca', v_id_sala, now(), null, _id_funcion, _nro_fila, _nro_butaca, _id_cliente, now(), 'butaca no disponible para la función');
        return false;
    end if;

    -- Pasaron las validaciones, reservar butaca: actualizo la butaca (si estaba anulada) o inserto - found se refiere a la consulta anterior al if
    if found then update butaca_por_funcion set id_cliente = _id_cliente, estado = 'reservada' where id_funcion = _id_funcion and nro_fila = _nro_fila and nro_butaca = _nro_butaca;
    else
        insert into butaca_por_funcion(id_funcion, nro_fila, nro_butaca, id_cliente, estado)
        values (_id_funcion, _nro_fila, _nro_butaca, _id_cliente, 'reservada');
    end if;

    -- Actualizar la cantidad de butacas disponibles
    update funcion set butacas_disponibles = butacas_disponibles - 1 where id_funcion = _id_funcion;

    return true;
END;
$$ language plpgsql;





