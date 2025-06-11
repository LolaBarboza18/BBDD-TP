CREATE TRIGGER tr_generar_email
AFTER UPDATE ON butaca_por_funcion
FOR EACH ROW
WHEN (OLD.estado IS DISTINCT FROM NEW.estado AND NEW.estado IN ('reservada', 'comprada'))
EXECUTE FUNCTION generar_email_butaca();

