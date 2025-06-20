create or replace function comprar_butaca(_id_funcion int, _id_cliente int, _fila int, _butaca int) returns boolean as $$
declare 
_id_sala int;
filas_max int;
butacas_max int;
butaca_estado CHAR(15);
cliente_compra int;
begin
	if not exists(select id_sala into _id_sala from funcion where id_funcion = _id_funcion) then
		insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('compra de butaca', _id_sala, NOW(), NULL, _id_funcion, _fila, _butaca, cliente_compra, NOW(), 'id de funcion no válido');
		return false;
	end if;

	select nro_filas, nro_butacas_por_fila into filas_max, butacas_max from sala_cine where id_sala = _id_sala;

	if _fila < 1 or _fila > filas_max or _butaca < 1 or _butaca > butacas_max then
		insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('compra de butaca', _id_sala, NOW(), NULL, _id_funcion, _fila, _butaca, cliente_compra, NOW(), 'no existe número de fila o butaca');
        return false;
	end if;

	select estado, id_cliente into butaca_estado, _id_cliente from butaca_por_funcion where id_funcion = _id_funcion and nro_fila = _fila and nro_butaca = _butaca;
	if found then
		if butaca_estado = 'ocupada' or (butaca_estado = 'reservada' and cliente_compra != _id_cliente) then
			insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('compra de butaca', _id_sala, NOW(), NULL, _id_funcion, _fila, _butaca, cliente_compra, NOW(), 'butaca ocupada por otro cliente.');
			return false;
		end if;

		update butaca_por_funcion set estado = 'comprada', id_cliente = _id_cliente where id_funcion = _id_funcion and nro_fila = _fila and nro_butaca = _butaca;
	else
		insert into butaca_por_funcion(id_funcion, nro_fila, nro_butaca, id_cliente, estado) values (_id_funcion, _fila, _butaca, _id_cliente, 'comprada');

		update funcion set butacas_disponibles = butacas_disponibles - 1 where id_funcion = _id_funcion;
	end if;

	return true;

end;
$$ LANGUAGE plpgsql;


