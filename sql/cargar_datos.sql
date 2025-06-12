-- cargar datos de clientes, pelicula, sala de cine, y datos de prueba
INSERT INTO cliente (nombre, apellido, dni, fecha_nacimiento, telefono, email) VALUES 
('Ken', 'Thompson', 5153057, '1995-05-05', '15-2889-7948', 'ken@thompson.org'),
('Dennis', 'Ritchie', 25610126, '1955-04-11', '115-7811-5045', 'dennis@ritchie.org'),
('Donald', 'Knuth', 9168297, '1984-04-05', '15-2780-6005', 'don@knuth.org'),
('Rob', 'Pike', 4915593, '1946-08-16', '15-1114-9719', 'rob@pike.org'),
('Douglas', 'McIlroy', 33187055, '1939-06-09', '15-9625-0245', 'douglas@mcilroy.org'),
('Brian', 'Kernighan', 13897948, '1992-11-22', '15-6410-6066', 'brian@kernighan.org'),
('Bill', 'Joy', 34115045, '1954-02-04', '15-4215-8655', 'bill@joy.org'),
('Marshall Kirk', 'McKusick', 9806005, '1995-12-27', '15-5197-4379', 'marshall_kirk@mckusick.org'),
('Theo', 'de Raadt', 5149719, '1950-02-07', '15-6470-9444', 'theo@deraadt.org'),
('Cristina', 'Kirchner', 6250245, '1990-08-17', '15-5291-0113', 'cfk@fpv.gov.ar'),
('Diego', 'Maradona', 19158655, '1985-02-27', '15-3361-4854', 'diego@dios.com.ar'),
('Martín', 'Palermo', 5974379, '1918-06-09', '15-9877-3169', 'martin@palermo.com.ar'),
('Guillermo Barros', 'Schelotto', 3910113, '1982-05-03', '15-5020-5695', 'guille@melli.com.ar'),
('Susú', 'Pecoraro', 7547862, '1935-04-03', '15-6695-9505', 'susu@pecoraro.com.ar'),
('Norma', 'Aleandro', 26614854, '1992-03-18', '15-9155-4115', 'norma@aleandro.com.ar'),
('Soledad', 'Silveyra', 7773169, '1957-07-28', '15-9184-4522', 'sole@silveyra.com.ar'),
('Libertad', 'Lamarque', 32205695, '1971-03-07', '15-6363-9690', 'libertad@lamarque.com.ar'),
('Ana María', 'Picchio', 19020903, '1946-08-06', '15-4819-2117', 'ana.maria@picchio.com.ar'),
('Niní', 'Marshall', 10535508, '1951-09-07', '15-9799-6045', 'nini@marshall.com'),
('Claudia', 'Lapacó', 30934609, '1961-08-03', '15-2005-4879', 'claudia@lapaco.com.ar');

INSERT INTO pelicula (titulo, duracion, director, origen, formato) VALUES
('Memento', '01:55', 'Christopher Nolan', 'Estados Unidos', '2d'),
('Nueve reinas', '01:54', 'Fabian Bielinsky', 'Argentina', '2d'),
('Harry Potter y el caliz de fuego', '02:37', 'Mike Newell', 'Reino Unido', '3d'),
('Charly y la fabrica de chocolate', '01:56', 'Tim Burton', 'Estados Unidos', '3d'),
('El secreto de sus ojos', '02:09', 'Juan Jose Campanella', 'Argentina', '2d'),
('Relatos salvajes', '01:59', 'Damian Szifron', 'Argentina', '2d'),
('El codigo Enigma', '01:54', 'Morten Tyldum', 'Reino Unido', '2d'),
('Avatar', '02:41', 'James Cameron', 'Estados Unidos', '3d'),
('Mision imposible: sentencia final', '02:49', 'Christopher McQuarrie', 'Estados Unidos', '4d'),
('Lilo & Stich', '01:48', 'Dean Fleischer-Camp', 'Estados Unidos', '4d'),
('Roma', '02:15', 'Dalfonso Cuaron', 'Mexico', '2d'),
('Un asunto de familia', '02:01', 'Hirokazu Koreeda', 'Japon', '2d'),
('La sociedad de la nieve', '02:24', 'Juan Antonio Bayona', 'España', '2d'),
('El señor de los anillos: Las dos torres', '02:59', 'Peter Jackson', 'Nueva Zelandia', '3d'),
('Los increibles', '01:55', 'Brad Bird', 'Estados Unidos', '2d');

INSERT INTO sala_cine (nombre, formato, nro_filas, nro_butacas_por_fila, capacidad_total) VALUES
('Maria Luisa Bemberg', '2d', 15, 12, 180),
('Alfred Hitchcock', '2d', 15, 12, 180),
('Martin Scorsese', '2d', 20, 15, 300),
('Federico Fellini', '2d', 20, 15, 300),
('Pino Solanas', '2d', 20, 15, 300),
('Pedro Almodovar', '2d', 25, 20, 500),
('Akira Kurosawa', '3d', 15, 12, 180),
('Eliseo Subiela', '3d', 15, 12, 180),
('Stanley Kubrick', '3d', 20, 15, 300),
('Steven Spielberg', '4d', 15, 12, 180);


INSERT INTO datos_de_prueba (
  operacion, id_sala, f_inicio_funcion, id_pelicula,
  id_funcion, nro_fila, nro_butaca, id_cliente
) VALUES
('nueva funcion', 2, '2025-06-27 15:00', 3, NULL, NULL, NULL, NULL),
('nueva funcion', 1, '2025-06-27 14:00', 6, NULL, NULL, NULL, NULL),
('nueva funcion', 9, '2025-06-27 15:00', 3, NULL, NULL, NULL, NULL),
('reserva butaca', NULL, NULL, NULL, 1, 13, 14, 15),
('reserva butaca', NULL, NULL, NULL, 1, 10, 5, 15),
('compra butaca', NULL, NULL, NULL, 3, 1, 1, 10),
('compra butaca', NULL, NULL, NULL, 1, 10, 6, 15),
('compra butaca', NULL, NULL, NULL, 1, 10, 5, 8),
('compra butaca', NULL, NULL, NULL, 1, 10, 5, 15),
('compra butaca', NULL, NULL, NULL, 2, 19, 10, 1),
('reserva butaca', NULL, NULL, NULL, 2, 18, 5, 20),
-- ('anulacion reserva', NULL, NULL, NULL, 2, 18, 5, 20);




