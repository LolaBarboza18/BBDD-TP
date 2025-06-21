CREATE TRIGGER tr_generar_email
AFTER INSERT OR UPDATE ON butaca_por_funcion
FOR EACH ROW
EXECUTE FUNCTION generar_email_butaca();


