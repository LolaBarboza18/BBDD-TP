CREATE OR REPLACE FUNCTION generar_email_reserva_de_butaca() RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO envio_email (f_generacion, email_cliente, asunto, cuerpo, estado)
  SELECT
    now(),
    c.email,
    'Jardines de Noviembre - reserva de butaca',
    'Hola ' || c.nombre || ', tu reserva fue confirmada para la película \"' || f.titulo_pelicula ||
    '\" (' || f.formato || ') en la sala ' || s.nombre || ' el día ' || f.fecha_hora ||
    ', fila ' || NEW.butaca_fila || ', butaca ' || NEW.butaca_numero || '.',
    'pendiente'
  FROM clientes c
  JOIN funciones f ON f.id_funcion = NEW.funcion_id
  JOIN salas s ON s.id_sala = f.id_sala
  WHERE c.id_cliente = NEW.cliente_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_email_reserva_confirmada
AFTER UPDATE ON reservas
FOR EACH ROW
WHEN (NEW.estado = 'confirmada' AND OLD.estado IS DISTINCT FROM 'confirmada')
EXECUTE FUNCTION generar_email_reserva_de_butaca();

