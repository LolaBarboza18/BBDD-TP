create or replace function comprar_butaca(_id_funcion int, _id_cliente int, _fila int, _butaca int) returns boolean as $$
declare 
_id_sala int;
filas_max int;
butacas_max int;
butaca_libre text;
cliente_compra int;
begin
	if not exists(select id_sala into _id_sala from funcion where id_funcion = _id_funcion) then
		insert into error (operacion, id_sala, f_inicio_funcion, id_pelicula, id_funcion, nro_fila, nro_butaca, id_cliente, f_error, motivo)
        values ('compra de butaca', _id_sala, NOW(), NULL, _id_funcion, _fila, _butaca, cliente_compra, NOW(), 'id de funcion no válido');
		return false;
	end if;
end;
$$ LANGUAGE plpsgql;
