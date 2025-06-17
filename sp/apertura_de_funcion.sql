CREATE FUNCTION apertura_de_funcion(f_id_sala int, f_fecha int, f_hora_inicio int, f_id_pelicula int) returns int as $$
DECLARE
id_funcion int;
duracion int;
capacidad int;
BEGIN
	if not exists(select 1 from sala_cine where id_sala == f_id_sala) then
		raise exception 'id de sala no válido.';
	end if;
END
$$ LANGUAGE plpgsql;
