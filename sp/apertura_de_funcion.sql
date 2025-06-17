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

--	if formato_sala != formato_peli ..  
END
$$ LANGUAGE plpgsql;
