CREATE OR REPLACE FUNCTION generar_email_butaca()
RETURNS trigger AS $$
DECLARE
  asunto TEXT;
  cuerpo TEXT;
  nombre_cliente TEXT;
  email_cliente TEXT;
  nombre_sala TEXT;
  titulo_pelicula TEXT;
  formato_pelicula TEXT;
  fecha_hora TIMESTAMP;
BEGIN
  IF NEW.estado NOT IN ('reservada', 'comprada') THEN
    RETURN NEW;
  END IF;

  SELECT c.nombre || ' ' || c.apellido,
         c.email,
         s.nombre,
         p.titulo,
         p.formato,
         (f.fecha_inicio + f.hora_inicio)::timestamp
  INTO nombre_cliente,
       email_cliente,
       nombre_sala,
       titulo_pelicula,
       formato_pelicula,
       fecha_hora
  FROM cliente c
  JOIN funcion f ON f.id_funcion = NEW.id_funcion
  JOIN pelicula p ON p.id_pelicula = f.id_pelicula
  JOIN sala_cine s ON s.id_sala = f.id_sala
  WHERE c.id_cliente = NEW.id_cliente;

  IF NEW.estado = 'reservada' THEN
    asunto := 'Jardines de Noviembre - reserva de butaca';
  ELSE
    asunto := 'Jardines de Noviembre - compra de butaca';
  END IF;

  cuerpo := 'Hola ' || nombre_cliente || ', tu ' || NEW.estado ||
            ' fue confirmada para la película "' || titulo_pelicula || '" (' || formato_pelicula ||
            ') en la sala ' || nombre_sala || ' el día ' || to_char(fecha_hora, 'DD/MM/YYYY HH24:MI') ||
            ', fila ' || NEW.nro_fila || ', butaca ' || NEW.nro_butaca || '.';

  INSERT INTO envio_email(f_generacion, email_cliente, asunto, cuerpo, estado)
  VALUES (CURRENT_TIMESTAMP, email_cliente, asunto, cuerpo, 'pendiente');

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

