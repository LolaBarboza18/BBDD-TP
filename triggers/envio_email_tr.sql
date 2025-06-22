CREATE TRIGGER tr_generar_email
AFTER INSERT OR UPDATE ON butaca_por_funcion
--se activa tras se inserta nuevas compras de butacas o se actualiza alguna reserva de butaca
FOR EACH ROW
EXECUTE FUNCTION generar_email_butaca();
--sp

