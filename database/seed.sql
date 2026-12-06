-- =====================================================================
--  Cinecom · Datos iniciales (catálogo, géneros, reparto, temporadas, planes)
--  Ejecutar después de schema.sql:  psql -U postgres -d cinecom -f database/seed.sql
-- =====================================================================
BEGIN;

-- Planes de membresía
INSERT INTO planes (id, nombre, precio, periodo, duracion_dias, descripcion) VALUES
  ('mensual', 'Cinecom VIP Mensual', 9.99, 'cada mes', 30, 'Todo el catálogo, sin límites.'),
  ('anual', 'Cinecom VIP Anual', 89.99, 'cada año', 365, 'Un año entero de historias.');

-- Géneros
INSERT INTO generos (nombre) VALUES
  ('Ciencia ficción'),
  ('Aventura'),
  ('Drama'),
  ('Acción'),
  ('Crimen'),
  ('Historia'),
  ('Suspenso'),
  ('Comedia'),
  ('Animación'),
  ('Misterio'),
  ('Música'),
  ('Romance'),
  ('Fantasía');

-- Películas y series
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (693134, 'dune-parte-dos', 'Dune: Parte Dos', 'Dune: Part Two', 'pelicula', 2024, '2h 46min', NULL, NULL, '+16', 8.5, 'Sigue la mítica jornada de Paul Atreides mientras se une con Chani y los Fremen en su camino hacia la venganza contra los conspiradores que destruyeron a su familia. Enfrentado a una elección entre el amor de su vida y el destino del universo conocido, Paul se esfuerza por prevenir un terrible futuro que solo él puede prever.', 'El destino del universo se escribe en la arena.', 'Denis Villeneuve', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX', 'Dolby Atmos']::TEXT[], 'Estreno', '/posters/dune-parte-dos.jpg', '/backdrops/dune-parte-dos.jpg', '/trailers/dune-parte-dos.mp4', true, 1, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (157336, 'interstellar', 'Interstellar', 'Interstellar', 'pelicula', 2014, '2h 49min', NULL, NULL, '+13', 8.7, 'Cooper y un grupo de exploradores utilizan un agujero de gusano recién descubierto para superar las limitaciones de los viajes espaciales humanos y conquistar las vastas distancias que implica un viaje interestelar.', 'La humanidad no está destinada a quedarse en la Tierra.', 'Christopher Nolan', 'EE. UU., Reino Unido', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX', 'Dolby Atmos']::TEXT[], 'Aclamada', '/posters/interstellar.jpg', '/backdrops/interstellar.jpg', '/trailers/interstellar.mp4', true, 2, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (155, 'the-dark-knight', 'Batman: El caballero de la noche', 'The Dark Knight', 'pelicula', 2008, '2h 32min', NULL, NULL, '+13', 9, 'Cuando la amenaza conocida como el Joker causa estragos y caos en la gente de Ciudad Gótica, Batman debe aceptar una de las mayores pruebas psicológicas y físicas de su capacidad para luchar contra la injusticia.', 'La noche es más oscura de lo que imaginas.', 'Christopher Nolan', 'EE. UU., Reino Unido', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX']::TEXT[], 'Icónica', '/posters/the-dark-knight.jpg', '/backdrops/the-dark-knight.jpg', '/trailers/the-dark-knight.mp4', true, 3, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (872585, 'oppenheimer', 'Oppenheimer', 'Oppenheimer', 'pelicula', 2023, '3h 0min', NULL, NULL, '+16', 8.3, 'Película sobre el físico J. Robert Oppenheimer y su papel como desarrollador de la bomba atómica. Basada en el libro ''American Prometheus: The Triumph and Tragedy of J. Robert Oppenheimer'' de Kai Bird y Martin J. Sherwin.', 'El mundo cambió para siempre.', 'Christopher Nolan', 'EE. UU., Reino Unido', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX 70mm', 'Dolby Atmos']::TEXT[], 'Ganadora de Oscar', '/posters/oppenheimer.jpg', '/backdrops/oppenheimer.jpg', '/trailers/oppenheimer.mp4', false, 4, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (27205, 'inception', 'Inception', 'Inception', 'pelicula', 2010, '2h 28min', NULL, NULL, '+13', 8.8, 'Dom Cobb es un ladrón de secretos que se sumerge en los sueños de otros para extraer información. Para redimirse, debe implantar una idea en lugar de extraerla. En un viaje de sueños dentro de sueños, lucha por la redención mientras se enfrenta a sus propios demonios.', 'Tu mente es la escena del crimen.', 'Christopher Nolan', 'EE. UU., Reino Unido', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'De culto', '/posters/inception.jpg', '/backdrops/inception.jpg', '/trailers/inception.mp4', false, 5, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (603, 'the-matrix', 'Matrix', 'The Matrix', 'pelicula', 1999, '2h 16min', NULL, NULL, '+16', 8.7, 'Un hacker informático aprende de misteriosos rebeldes la verdadera naturaleza de su realidad y su papel en la guerra contra sus controladores.', 'La realidad es una elección.', 'Lana Wachowski, Lilly Wachowski', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Clásico moderno', '/posters/the-matrix.jpg', '/backdrops/the-matrix.jpg', '/trailers/the-matrix.mp4', false, 6, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (496243, 'parasite', 'Parásitos', 'Parasite', 'pelicula', 2019, '2h 12min', NULL, NULL, '+16', 8.5, 'Tanto Gi Taek como su familia están sin trabajo. Cuando su hijo mayor, Gi Woo, empieza a recibir clases particulares en casa de Park, las dos familias, que tienen mucho en común pese a pertenecer a dos mundos totalmente distintos, comienzan una interrelación de resultados impresivibles.', 'No hay plan que sobreviva al sótano.', 'Bong Joon-ho', 'Corea del Sur', 'Coreano', 'Coreano 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Ganadora de Oscar', '/posters/parasite.jpg', '/backdrops/parasite.jpg', '/trailers/parasite.mp4', false, 7, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (569094, 'spider-man-across-the-spider-verse', 'Spider-Man: A través del Spider-Verso', 'Spider-Man: Across the Spider-Verse', 'pelicula', 2023, '2h 20min', NULL, NULL, '+7', 8.6, 'Después de reunirse con Gwen Stacy, Miles Morales, el amigable Spider-Man del vecindario de tiempo completo de Brooklyn, es catapultado a través del Multiverso, donde se encuentra con un equipo de Spider-People encargado de proteger su existencia. Pero cuando los héroes chocan sobre cómo manejar una nueva amenaza, Miles se enfrenta a las otras arañas y debe redefinir lo que significa ser un héroe para poder salvar a las personas que más ama.', 'Más allá de su universo.', 'Joaquim Dos Santos, Kemp Powers, Justin K. Thompson', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX', 'Dolby Atmos']::TEXT[], 'Animación', '/posters/spider-man-across-the-spider-verse.jpg', '/backdrops/spider-man-across-the-spider-verse.jpg', '/trailers/spider-man-across-the-spider-verse.mp4', false, 8, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (545611, 'everything-everywhere-all-at-once', 'Todo en todas partes al mismo tiempo', 'Everything Everywhere All at Once', 'pelicula', 2022, '2h 19min', NULL, NULL, '+16', 7.8, 'Cuando una ruptura interdimensional altera la realidad, Evelyn Wang, una inmigrante china en Estados Unidos, se ve envuelta en una aventura salvaje en la que solo ella puede salvar el mundo.', 'Ponlo todo en juego.', 'Daniel Kwan, Daniel Scheinert', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Ganadora de Oscar', '/posters/everything-everywhere-all-at-once.jpg', '/backdrops/everything-everywhere-all-at-once.jpg', '/trailers/everything-everywhere-all-at-once.mp4', false, 9, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (414906, 'the-batman', 'The Batman', 'The Batman', 'pelicula', 2022, '2h 56min', NULL, NULL, '+13', 7.8, 'Cuando un asesino se dirige a la élite de Gotham con una serie de maquinaciones sádicas, un rastro de pistas crípticas envía Batman a una investigación en los bajos fondos. A medida que las pruebas comienzan a acercarse a su casa y se hace evidente la magnitud de los planes del autor, Batman debe forjar nuevas relaciones, desenmascarar al culpable y hacer justicia al abuso de poder y la corrupción que durante mucho tiempo han asolado Gotham City.', 'La venganza no es justicia.', 'Matt Reeves', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX', 'Dolby Atmos']::TEXT[], 'Nocturna', '/posters/the-batman.jpg', '/backdrops/the-batman.jpg', '/trailers/the-batman.mp4', false, 10, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (76600, 'avatar-the-way-of-water', 'Avatar: El sentido del agua', 'Avatar: The Way of Water', 'pelicula', 2022, '3h 12min', NULL, NULL, '+13', 7.6, 'Más de una década después, los hombres del cielo regresan a Pandora. Entonces Jake Sully, Neytiri y sus hijos deciden hacer un gran sacrificio para mantener a su pueblo a salvo y seguir con vida.', 'Regresa a Pandora.', 'James Cameron', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', '3D', 'Dolby Atmos']::TEXT[], 'Épica visual', '/posters/avatar-the-way-of-water.jpg', '/backdrops/avatar-the-way-of-water.jpg', '/trailers/avatar-the-way-of-water.mp4', false, 11, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (361743, 'top-gun-maverick', 'Top Gun: Maverick', 'Top Gun: Maverick', 'pelicula', 2022, '2h 11min', NULL, NULL, '+13', 8.2, 'Después de más de treinta años de servicio como uno de los mejores aviadores de la Armada, Pete "Maverick" Mitchell está en donde pertenece, sobresaliendo como un valiente piloto de pruebas y evitando subir de rango en la armada, que evitaría que pudiera seguir volando. Cuando se encuentra entrenando a un destacamento de graduados de Top Gun para una misión especial que ningún piloto vivo ha visto antes, Maverick se encuentra con el teniente Bradley Bradshaw, señal de llamada: "Rooster", el hijo del difunto amigo de Maverick y el oficial de intercepción de radar, el teniente Nick Bradshaw, también conocido como "Goose".', 'Siente la necesidad.', 'Joseph Kosinski', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX', 'Dolby Atmos']::TEXT[], 'Taquillazo', '/posters/top-gun-maverick.jpg', '/backdrops/top-gun-maverick.jpg', '/trailers/top-gun-maverick.mp4', false, 12, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (603692, 'john-wick-4', 'John Wick 4', 'John Wick: Chapter 4', 'pelicula', 2023, '2h 49min', NULL, NULL, '+18', 7.7, 'John Wick descubre un camino para derrotar a La Mesa. Pero antes de poder ganar su libertad, Wick deberá enfrentarse a un nuevo enemigo con poderosas alianzas en todo el mundo; y contra las fuerzas que convierten a viejos amigos en enemigos.', 'Nadie escapa de la Mesa.', 'Chad Stahelski', 'EE. UU., Alemania', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX', 'Dolby Atmos']::TEXT[], 'Acción', '/posters/john-wick-4.jpg', '/backdrops/john-wick-4.jpg', '/trailers/john-wick-4.mp4', false, 13, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (244786, 'whiplash', 'Whiplash: Música y obsesión', 'Whiplash', 'pelicula', 2014, '1h 47min', NULL, NULL, '+16', 8.5, 'El objetivo de Andrew Neiman, un joven y ambicioso baterista de jazz, es triunfar en el elitista Conservatorio de Música de la Costa Este en el que estudia. Marcado por el fracaso de la carrera literaria de su padre, Andrew alberga sueños de grandeza. Terence Fletcher, un profesor conocido tanto por su talento como por sus rigurosos métodos de enseñanza, dirige el mejor conjunto de jazz del Conservatorio. Cuando Fletcher elige a Andrew y para formar parte del conjunto musical que dirige, cambia para siempre la vida del joven. La pasión de Andrew por alcanzar la perfección se convierte en obsesión, al tiempo que su despiadado profesor lo lleva al límite de su capacidad y de su salud mental.', 'No todos llegan a ser grandes.', 'Damien Chazelle', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Intensa', '/posters/whiplash.jpg', '/backdrops/whiplash.jpg', '/trailers/whiplash.mp4', false, 14, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (313369, 'la-la-land', 'La La Land', 'La La Land', 'pelicula', 2016, '2h 8min', NULL, NULL, '+13', 8, 'Mia, una joven aspirante a actriz que compagina los castings con su trabajo de camarera, y Sebastian, un pianista de jazz que se gana la vida tocando en sórdidos tugurios, se enamoran. Pero la gran ambición por llegar a la cima en sus carreras artísticas amenaza con separarlos.', 'Aquí está el sueño.', 'Damien Chazelle', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Musical', '/posters/la-la-land.jpg', '/backdrops/la-la-land.jpg', '/trailers/la-la-land.mp4', false, 15, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (335984, 'blade-runner-2049', 'Blade Runner 2049', 'Blade Runner 2049', 'pelicula', 2017, '2h 44min', NULL, NULL, '+16', 8, 'En 2049, K es uno de los esclavos androides de la nueva serie Nexus-9 llamados replicantes. K también es un Blade Runner, un cazador de replicantes rebeldes, que termina realizando un importante descubrimiento durante una de sus misiones. Luego de ser ordenado buscar y destruir cualquier evidencia del suceso, el androide termina tras la pista de Rick Deckard, un misterioso ex Blade Runner desparecido por más de 30 años. Secuela del icónico filme de ciencia ficción de 1982, Blade Runner.', 'El futuro tiene memoria.', 'Denis Villeneuve', 'EE. UU., Reino Unido, Canadá', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'IMAX', 'Dolby Atmos']::TEXT[], 'Neo-noir', '/posters/blade-runner-2049.jpg', '/backdrops/blade-runner-2049.jpg', '/trailers/blade-runner-2049.mp4', false, 16, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (278, 'the-shawshank-redemption', 'Sueño de fuga', 'The Shawshank Redemption', 'pelicula', 1994, '2h 22min', NULL, NULL, '+16', 9.3, 'Andy Dufresne es un banquero injustamente encarcelado en la prisión de Shawshank por el asesinato de su esposa y su amante. Dentro de prisión, Andy entabla una amistad con Red, un prisionero con habilidades para conseguir cosas. Estos dos hombres encarcelados se unirán durante años, encontrando consuelo y eventual redención a través de actos de decencia común.', 'La esperanza es lo último que se pierde.', 'Frank Darabont', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR']::TEXT[], 'Obra maestra', '/posters/the-shawshank-redemption.jpg', '/backdrops/the-shawshank-redemption.jpg', '/trailers/the-shawshank-redemption.mp4', false, 17, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (680, 'pulp-fiction', 'Pulp Fiction', 'Pulp Fiction', 'pelicula', 1994, '2h 34min', NULL, NULL, '+18', 8.9, 'Jules y Vincent, dos asesinos a sueldo con muy pocas luces, trabajan para Marsellus Wallace. Vincent le confiesa a Jules que Marsellus le ha pedido que cuide de Mia, su mujer. Jules le recomienda prudencia porque es muy peligroso sobrepasarse con la novia del jefe. Cuando llega la hora de trabajar, ambos deben ponerse manos a la obra. Su misión: recuperar un misterioso maletín.', 'Justo cuando pensabas que sabías...', 'Quentin Tarantino', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'De culto', '/posters/pulp-fiction.jpg', '/backdrops/pulp-fiction.jpg', '/trailers/pulp-fiction.mp4', false, 18, 3.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (95396, 'severance', 'Severance', 'Severance', 'serie', 2022, '2 temporadas', 2, 19, '+16', 8.7, 'Mark dirige un equipo de oficinistas, cuyas memorias fueron divididas quirúrgicamente entre sus vidas personales y laborales. Cuando un colega misterioso aparece fuera del trabajo, inicia un viaje por descubrir la verdad sobre sus empleos.', 'Tu trabajo no es lo único que te separa.', 'Dan Erickson', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Nueva temporada', '/posters/severance.jpg', '/backdrops/severance.jpg', '/trailers/severance.mp4', true, 19, 7.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (94605, 'arcane', 'Arcane', 'Arcane', 'serie', 2021, '2 temporadas', 2, 18, '+13', 9, 'Mientras la discordia separa las ciudades gemelas de Piltóver y Zaun, dos hermanas se enfrentan en una guerra feroz entre tecnologías mágicas y convicciones opuestas.', 'Dos ciudades, una chispa.', 'Christian Linke, Alex Yee', 'EE. UU., Francia', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Aclamada', '/posters/arcane.jpg', '/backdrops/arcane.jpg', '/trailers/arcane.mp4', false, 20, 7.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (1396, 'breaking-bad', 'Breaking Bad', 'Breaking Bad', 'serie', 2008, '5 temporadas', 5, 62, '+18', 9.5, 'Un profesor de Química de secundaria con cáncer terminal se asocia a un exestudiante para asegurar el futuro de su familia al fabricar y vender metanfetamina.', 'Cambiar es inevitable.', 'Vince Gilligan', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR']::TEXT[], 'Legendaria', '/posters/breaking-bad.jpg', '/backdrops/breaking-bad.jpg', '/trailers/breaking-bad.mp4', false, 21, 7.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (66732, 'stranger-things', 'Stranger Things', 'Stranger Things', 'serie', 2016, '5 temporadas', 5, 42, '+13', 8.7, 'Después de la extraña desaparición de un niño, un pueblo se encuentra ante un misterio que revela experimentos secretos, fuerzas sobrenaturales y a una niña muy especial.', 'El otro lado te espera.', 'Matt Duffer, Ross Duffer', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Fenómeno', '/posters/stranger-things.jpg', '/backdrops/stranger-things.jpg', '/trailers/stranger-things.mp4', false, 22, 7.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (100088, 'the-last-of-us', 'The Last of Us', 'The Last of Us', 'serie', 2023, '2 temporadas', 2, 16, '+18', 8.7, 'Veinte años después de la destrucción de la civilización moderna, Joel, un aguerrido superviviente, es contratado para sacar a Ellie, una joven de 14 años, de una opresiva zona de cuarentena. Lo que empieza como un trabajo sencillo pronto se convierte en un viaje brutal y desgarrador, ya que ambos deben atravesar Estados Unidos y depender el uno del otro para sobrevivir.', 'Cuando no hay esperanza, ella es la última.', 'Craig Mazin, Neil Druckmann', 'EE. UU., Canadá', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Post-apocalíptica', '/posters/the-last-of-us.jpg', '/backdrops/the-last-of-us.jpg', '/trailers/the-last-of-us.mp4', false, 23, 7.99);
INSERT INTO contenidos (id, slug, titulo, titulo_original, tipo, anio, duracion, temporadas, episodios, clasificacion, puntuacion, sinopsis, tagline, director, pais, idioma, audio, calidad, etiqueta, poster, backdrop, trailer, destacado, orden, precio) VALUES
  (94997, 'house-of-the-dragon', 'La casa del dragón', 'House of the Dragon', 'serie', 2022, '2 temporadas', 2, 18, '+18', 8.4, 'Basada en el libro ''Fuego y Sangre'' de George R.R. Martin. La serie se centra en la casa Targaryen, trescientos años antes de los eventos vistos en ''Juego de Tronos''.', 'Fuego y sangre.', 'Ryan Condal, George R. R. Martin', 'EE. UU.', 'Inglés', 'Inglés 5.1 · Español latino', ARRAY['4K HDR', 'Dolby Atmos']::TEXT[], 'Fantasía', '/posters/house-of-the-dragon.jpg', '/backdrops/house-of-the-dragon.jpg', '/trailers/house-of-the-dragon.mp4', false, 24, 7.99);

-- Relación contenido-género
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 693134, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 693134, id FROM generos WHERE nombre = 'Aventura';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 693134, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 157336, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 157336, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 157336, id FROM generos WHERE nombre = 'Aventura';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 155, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 155, id FROM generos WHERE nombre = 'Crimen';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 155, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 872585, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 872585, id FROM generos WHERE nombre = 'Historia';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 27205, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 27205, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 27205, id FROM generos WHERE nombre = 'Suspenso';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 603, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 603, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 496243, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 496243, id FROM generos WHERE nombre = 'Suspenso';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 496243, id FROM generos WHERE nombre = 'Comedia';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 569094, id FROM generos WHERE nombre = 'Animación';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 569094, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 569094, id FROM generos WHERE nombre = 'Aventura';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 545611, id FROM generos WHERE nombre = 'Aventura';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 545611, id FROM generos WHERE nombre = 'Comedia';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 545611, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 414906, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 414906, id FROM generos WHERE nombre = 'Crimen';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 414906, id FROM generos WHERE nombre = 'Misterio';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 76600, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 76600, id FROM generos WHERE nombre = 'Aventura';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 76600, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 361743, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 361743, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 603692, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 603692, id FROM generos WHERE nombre = 'Suspenso';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 603692, id FROM generos WHERE nombre = 'Crimen';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 244786, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 244786, id FROM generos WHERE nombre = 'Música';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 313369, id FROM generos WHERE nombre = 'Romance';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 313369, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 313369, id FROM generos WHERE nombre = 'Música';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 335984, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 335984, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 335984, id FROM generos WHERE nombre = 'Misterio';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 278, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 680, id FROM generos WHERE nombre = 'Crimen';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 680, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 95396, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 95396, id FROM generos WHERE nombre = 'Misterio';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 95396, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 94605, id FROM generos WHERE nombre = 'Animación';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 94605, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 94605, id FROM generos WHERE nombre = 'Aventura';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 1396, id FROM generos WHERE nombre = 'Crimen';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 1396, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 1396, id FROM generos WHERE nombre = 'Suspenso';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 66732, id FROM generos WHERE nombre = 'Ciencia ficción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 66732, id FROM generos WHERE nombre = 'Misterio';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 66732, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 100088, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 100088, id FROM generos WHERE nombre = 'Acción';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 100088, id FROM generos WHERE nombre = 'Aventura';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 94997, id FROM generos WHERE nombre = 'Drama';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 94997, id FROM generos WHERE nombre = 'Fantasía';
INSERT INTO contenido_generos (contenido_id, genero_id) SELECT 94997, id FROM generos WHERE nombre = 'Acción';

-- Reparto
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (693134, 'Timothée Chalamet', 'Paul Atreides', '/cast/dune-parte-dos-1.jpg', 1),
  (693134, 'Zendaya', 'Chani', '/cast/dune-parte-dos-2.jpg', 2),
  (693134, 'Rebecca Ferguson', 'Jessica', '/cast/dune-parte-dos-3.jpg', 3),
  (693134, 'Javier Bardem', 'Stilgar', '/cast/dune-parte-dos-4.jpg', 4),
  (693134, 'Josh Brolin', 'Gurney Halleck', '/cast/dune-parte-dos-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (157336, 'Matthew McConaughey', 'Cooper', '/cast/interstellar-1.jpg', 1),
  (157336, 'Anne Hathaway', 'Brand', '/cast/interstellar-2.jpg', 2),
  (157336, 'Michael Caine', 'Professor Brand', '/cast/interstellar-3.jpg', 3),
  (157336, 'Jessica Chastain', 'Murph', '/cast/interstellar-4.jpg', 4),
  (157336, 'Casey Affleck', 'Tom', '/cast/interstellar-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (155, 'Christian Bale', 'Bruce Wayne', '/cast/the-dark-knight-1.jpg', 1),
  (155, 'Heath Ledger', 'Joker', '/cast/the-dark-knight-2.jpg', 2),
  (155, 'Aaron Eckhart', 'Harvey Dent', '/cast/the-dark-knight-3.jpg', 3),
  (155, 'Michael Caine', 'Alfred', '/cast/the-dark-knight-4.jpg', 4),
  (155, 'Maggie Gyllenhaal', 'Rachel', '/cast/the-dark-knight-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (872585, 'Cillian Murphy', 'J. Robert Oppenheimer', '/cast/oppenheimer-1.jpg', 1),
  (872585, 'Emily Blunt', 'Kitty Oppenheimer', '/cast/oppenheimer-2.jpg', 2),
  (872585, 'Matt Damon', 'Leslie Groves', '/cast/oppenheimer-3.jpg', 3),
  (872585, 'Robert Downey Jr.', 'Lewis Strauss', '/cast/oppenheimer-4.jpg', 4),
  (872585, 'Florence Pugh', 'Jean Tatlock', '/cast/oppenheimer-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (27205, 'Leonardo DiCaprio', 'Dom Cobb', '/cast/inception-1.jpg', 1),
  (27205, 'Joseph Gordon-Levitt', 'Arthur', '/cast/inception-2.jpg', 2),
  (27205, 'Ken Watanabe', 'Saito', '/cast/inception-3.jpg', 3),
  (27205, 'Tom Hardy', 'Eames', '/cast/inception-4.jpg', 4),
  (27205, 'Elliot Page', 'Ariadne', '/cast/inception-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (603, 'Keanu Reeves', 'Neo', '/cast/the-matrix-1.jpg', 1),
  (603, 'Laurence Fishburne', 'Morpheus', '/cast/the-matrix-2.jpg', 2),
  (603, 'Carrie-Anne Moss', 'Trinity', '/cast/the-matrix-3.jpg', 3),
  (603, 'Hugo Weaving', 'Agent Smith', '/cast/the-matrix-4.jpg', 4),
  (603, 'Gloria Foster', 'Oracle', '/cast/the-matrix-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (496243, 'Song Kang-ho', 'Kim Ki-taek', '/cast/parasite-1.jpg', 1),
  (496243, 'Lee Sun-kyun', 'Park Dong-ik', '/cast/parasite-2.jpg', 2),
  (496243, 'Cho Yeo-jeong', 'Yeon-kyo', '/cast/parasite-3.jpg', 3),
  (496243, 'Choi Woo-shik', 'Ki-woo', '/cast/parasite-4.jpg', 4),
  (496243, 'Park So-dam', 'Ki-jung', '/cast/parasite-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (569094, 'Shameik Moore', 'Miles Morales (voice)', '/cast/spider-man-across-the-spider-verse-1.jpg', 1),
  (569094, 'Hailee Steinfeld', 'Gwen Stacy (voice)', '/cast/spider-man-across-the-spider-verse-2.jpg', 2),
  (569094, 'Oscar Isaac', 'Miguel O''Hara (voice)', '/cast/spider-man-across-the-spider-verse-3.jpg', 3),
  (569094, 'Brian Tyree Henry', 'Jeff Morales (voice)', '/cast/spider-man-across-the-spider-verse-4.jpg', 4),
  (569094, 'Luna Lauren Vélez', 'Rio Morales (voice)', '/cast/spider-man-across-the-spider-verse-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (545611, 'Michelle Yeoh', 'Evelyn Wang', '/cast/everything-everywhere-all-at-once-1.jpg', 1),
  (545611, 'Stephanie Hsu', 'Joy Wang / Jobu Tupaki', '/cast/everything-everywhere-all-at-once-2.jpg', 2),
  (545611, 'Ke Huy Quan', 'Waymond Wang', '/cast/everything-everywhere-all-at-once-3.jpg', 3),
  (545611, 'James Hong', 'Gong Gong', '/cast/everything-everywhere-all-at-once-4.jpg', 4),
  (545611, 'Jamie Lee Curtis', 'Deirdre Beaubeirdre', '/cast/everything-everywhere-all-at-once-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (414906, 'Robert Pattinson', 'Bruce Wayne / The Batman', '/cast/the-batman-1.jpg', 1),
  (414906, 'Zoë Kravitz', 'Selina Kyle', '/cast/the-batman-2.jpg', 2),
  (414906, 'Jeffrey Wright', 'Lt. James Gordon', '/cast/the-batman-3.jpg', 3),
  (414906, 'Colin Farrell', 'Oz / The Penguin', '/cast/the-batman-4.jpg', 4),
  (414906, 'Paul Dano', 'The Riddler', '/cast/the-batman-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (76600, 'Sam Worthington', 'Jake Sully', '/cast/avatar-the-way-of-water-1.jpg', 1),
  (76600, 'Zoe Saldaña', 'Neytiri', '/cast/avatar-the-way-of-water-2.jpg', 2),
  (76600, 'Sigourney Weaver', 'Kiri', '/cast/avatar-the-way-of-water-3.jpg', 3),
  (76600, 'Stephen Lang', 'Colonel Miles Quaritch', '/cast/avatar-the-way-of-water-4.jpg', 4),
  (76600, 'Kate Winslet', 'Ronal', '/cast/avatar-the-way-of-water-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (361743, 'Tom Cruise', 'Capt. Pete ''Maverick'' Mitchell', '/cast/top-gun-maverick-1.jpg', 1),
  (361743, 'Miles Teller', 'Lt. Bradley ''Rooster'' Bradshaw', '/cast/top-gun-maverick-2.jpg', 2),
  (361743, 'Jennifer Connelly', 'Penny Benjamin', '/cast/top-gun-maverick-3.jpg', 3),
  (361743, 'Bashir Salahuddin', 'Wo-1. Bernie ''Hondo'' Coleman', '/cast/top-gun-maverick-4.jpg', 4),
  (361743, 'Jon Hamm', 'Adm. Beau ''Cyclone'' Simpson', '/cast/top-gun-maverick-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (603692, 'Keanu Reeves', 'John Wick', '/cast/john-wick-4-1.jpg', 1),
  (603692, 'Donnie Yen', 'Caine', '/cast/john-wick-4-2.jpg', 2),
  (603692, 'Bill Skarsgård', 'Marquis', '/cast/john-wick-4-3.jpg', 3),
  (603692, 'Ian McShane', 'Winston', '/cast/john-wick-4-4.jpg', 4),
  (603692, 'Laurence Fishburne', 'Bowery King', '/cast/john-wick-4-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (244786, 'Miles Teller', 'Andrew', '/cast/whiplash-1.jpg', 1),
  (244786, 'J.K. Simmons', 'Fletcher', '/cast/whiplash-2.jpg', 2),
  (244786, 'Paul Reiser', 'Jim', '/cast/whiplash-3.jpg', 3),
  (244786, 'Melissa Benoist', 'Nicole', '/cast/whiplash-4.jpg', 4),
  (244786, 'Austin Stowell', 'Ryan', '/cast/whiplash-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (313369, 'Ryan Gosling', 'Sebastian', '/cast/la-la-land-1.jpg', 1),
  (313369, 'Emma Stone', 'Mia', '/cast/la-la-land-2.jpg', 2),
  (313369, 'John Legend', 'Keith', '/cast/la-la-land-3.jpg', 3),
  (313369, 'Rosemarie DeWitt', 'Laura', '/cast/la-la-land-4.jpg', 4),
  (313369, 'Finn Wittrock', 'Greg', '/cast/la-la-land-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (335984, 'Ryan Gosling', '''K''', '/cast/blade-runner-2049-1.jpg', 1),
  (335984, 'Harrison Ford', 'Rick Deckard', '/cast/blade-runner-2049-2.jpg', 2),
  (335984, 'Ana de Armas', 'Joi', '/cast/blade-runner-2049-3.jpg', 3),
  (335984, 'Dave Bautista', 'Sapper Morton', '/cast/blade-runner-2049-4.jpg', 4),
  (335984, 'Robin Wright', 'Lieutenant Joshi', '/cast/blade-runner-2049-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (278, 'Tim Robbins', 'Andy Dufresne', '/cast/the-shawshank-redemption-1.jpg', 1),
  (278, 'Morgan Freeman', 'Ellis Boyd ''Red'' Redding', '/cast/the-shawshank-redemption-2.jpg', 2),
  (278, 'Bob Gunton', 'Warden Norton', '/cast/the-shawshank-redemption-3.jpg', 3),
  (278, 'William Sadler', 'Heywood', '/cast/the-shawshank-redemption-4.jpg', 4),
  (278, 'Clancy Brown', 'Captain Byron T. Hadley', '/cast/the-shawshank-redemption-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (680, 'John Travolta', 'Vincent Vega', '/cast/pulp-fiction-1.jpg', 1),
  (680, 'Samuel L. Jackson', 'Jules Winnfield', '/cast/pulp-fiction-2.jpg', 2),
  (680, 'Uma Thurman', 'Mia Wallace', '/cast/pulp-fiction-3.jpg', 3),
  (680, 'Bruce Willis', 'Butch Coolidge', '/cast/pulp-fiction-4.jpg', 4),
  (680, 'Ving Rhames', 'Marsellus Wallace', '/cast/pulp-fiction-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (95396, 'Adam Scott', 'Mark Scout', '/cast/severance-1.jpg', 1),
  (95396, 'Britt Lower', 'Helly Riggs', '/cast/severance-2.jpg', 2),
  (95396, 'Tramell Tillman', 'Seth Milchick', '/cast/severance-3.jpg', 3),
  (95396, 'Zach Cherry', 'Dylan George', '/cast/severance-4.jpg', 4),
  (95396, 'Patricia Arquette', 'Harmony Cobel', '/cast/severance-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (94605, 'Hailee Steinfeld', 'Vi (voice)', '/cast/arcane-1.jpg', 1),
  (94605, 'Ella Purnell', 'Jinx (voice)', '/cast/arcane-2.jpg', 2),
  (94605, 'Kevin Alejandro', 'Jayce (voice)', '/cast/arcane-3.jpg', 3),
  (94605, 'Toks Olagundoye', 'Mel Medarda (voice)', '/cast/arcane-4.jpg', 4),
  (94605, 'Harry Lloyd', 'Viktor (voice)', '/cast/arcane-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (1396, 'Bryan Cranston', 'Walter White', '/cast/breaking-bad-1.jpg', 1),
  (1396, 'Aaron Paul', 'Jesse Pinkman', '/cast/breaking-bad-2.jpg', 2),
  (1396, 'Anna Gunn', 'Skyler White', '/cast/breaking-bad-3.jpg', 3),
  (1396, 'RJ Mitte', 'Walter White Jr.', '/cast/breaking-bad-4.jpg', 4),
  (1396, 'Dean Norris', 'Hank Schrader', '/cast/breaking-bad-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (66732, 'Winona Ryder', 'Joyce Byers', '/cast/stranger-things-1.jpg', 1),
  (66732, 'David Harbour', 'Jim Hopper', '/cast/stranger-things-2.jpg', 2),
  (66732, 'Millie Bobby Brown', 'Eleven / Jane Hopper, Eleven', '/cast/stranger-things-3.jpg', 3),
  (66732, 'Finn Wolfhard', 'Mike Wheeler', '/cast/stranger-things-4.jpg', 4),
  (66732, 'Gaten Matarazzo', 'Dustin Henderson', '/cast/stranger-things-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (100088, 'Bella Ramsey', 'Ellie Williams', '/cast/the-last-of-us-1.jpg', 1),
  (100088, 'Pedro Pascal', 'Joel Miller (uncredited), Joel Miller', '/cast/the-last-of-us-2.jpg', 2),
  (100088, 'Gabriel Luna', 'Tommy Miller', '/cast/the-last-of-us-3.jpg', 3),
  (100088, 'Isabela Merced', 'Dina', '/cast/the-last-of-us-4.jpg', 4),
  (100088, 'Young Mazino', 'Jesse', '/cast/the-last-of-us-5.jpg', 5);
INSERT INTO reparto (contenido_id, nombre, personaje, foto, orden) VALUES
  (94997, 'Matt Smith', 'Prince Daemon Targaryen', '/cast/house-of-the-dragon-1.jpg', 1),
  (94997, 'Steve Toussaint', 'Lord Corlys ''The Sea Snake'' Velaryon', '/cast/house-of-the-dragon-2.jpg', 2),
  (94997, 'Sonoya Mizuno', 'Mysaria ''The White Worm''', '/cast/house-of-the-dragon-3.jpg', 3),
  (94997, 'Fabien Frankel', 'Ser Criston Cole', '/cast/house-of-the-dragon-4.jpg', 4),
  (94997, 'Matthew Needham', 'Lord Larys ''Clubfoot'' Strong', '/cast/house-of-the-dragon-5.jpg', 5);

-- Temporadas y episodios
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (95396, 1, 2022);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Buenas noticias sobre el Infierno', 59, 2022),
    (2, 'Medio bucle', 57, 2022),
    (3, 'En perpetuidad', 60, 2022),
    (4, 'El "tú" que eres', 50, 2022),
    (5, 'La sombría barbarie de Óptica y diseño.', 47, 2022),
    (6, 'Esconderse y buscar', 44, 2022),
    (7, 'Jazz desafiante', 53, 2022),
    (8, '¿Qué hay de cenar?', 50, 2022),
    (9, 'Los "nosotros" que somos', 44, 2022)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 95396 AND t.numero = 1;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (95396, 2, 2025);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Hola, Srita. Cobel', 54, 2025),
    (2, 'Adiós, Sra. Selvig', 49, 2025),
    (3, '¿Quién está viva?', 57, 2025),
    (4, 'La Cuenca de la Aflicción', 54, 2025),
    (5, 'El caballo de Troya', 50, 2025),
    (6, 'Atila', 52, 2025),
    (7, 'Chikhai Bardo', 53, 2025),
    (8, 'Dulce desprecio', 41, 2025),
    (9, 'Al cierre', 48, 2025),
    (10, 'Cold Harbor', 80, 2025)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 95396 AND t.numero = 2;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (94605, 1, 2021);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, '¡Bienvenidos!', 44, 2021),
    (2, 'Algunos misterios están mejor sin resolver', 41, 2021),
    (3, 'La violencia bruta es necesaria para el cambio', 45, 2021),
    (4, '¡Feliz Día del Progreso!', 41, 2021),
    (5, 'Todos quieren ser mis enemigos', 41, 2021),
    (6, 'Cuando estas paredes se derrumben', 43, 2021),
    (7, 'El pequeño salvador', 41, 2021),
    (8, 'Aceite y agua', 41, 2021),
    (9, 'El monstruo que creaste', 42, 2021)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 94605 AND t.numero = 1;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (94605, 2, 2024);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'El peso del liderazgo', 41, 2024),
    (2, 'Ver cómo se quema todo', 40, 2024),
    (3, 'Por fin pudiste pronunciar mi nombre', 41, 2024),
    (4, 'Pintemos la ciudad de azul', 40, 2024),
    (5, 'Ampollas y piedra', 43, 2024),
    (6, 'El mensaje oculto en el patrón', 40, 2024),
    (7, 'Finjamos que es la primera vez', 42, 2024),
    (8, 'Matar es un ciclo', 41, 2024),
    (9, 'La mugre bajo tus uñas', 51, 2024)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 94605 AND t.numero = 2;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (1396, 1, 2008);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Principio del fin', 59, 2008),
    (2, 'El gato en la bolsa', 49, 2008),
    (3, 'Y la bolsa en el río', 49, 2008),
    (4, 'Cáncer', 49, 2008),
    (5, 'Materia gris', 49, 2008),
    (6, 'Un loco puñado de nada', 49, 2008),
    (7, 'Acuerdo no violento', 48, 2008)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 1396 AND t.numero = 1;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (1396, 2, 2009);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Siete con treinta y siete', 48, 2009),
    (2, 'A las brasas', 48, 2009),
    (3, 'Picadura de una abeja muerta', 47, 2009),
    (4, 'Abajo', 48, 2009),
    (5, 'Rotura', 48, 2009),
    (6, 'Cucú', 48, 2009),
    (7, 'Negro y azul', 48, 2009),
    (8, '¡Llama a Saul!', 48, 2009),
    (9, 'Cuatro días afuera', 48, 2009),
    (10, 'Terminado', 48, 2009),
    (11, 'Mandala', 48, 2009),
    (12, 'Phoenix', 48, 2009),
    (13, 'ABQ', 48, 2009)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 1396 AND t.numero = 2;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (1396, 3, 2010);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'No más', 48, 2010),
    (2, 'Caballo sin nombre', 48, 2010),
    (3, 'T. S. T.', 48, 2010),
    (4, 'Luz verde', 48, 2010),
    (5, 'Más', 48, 2010),
    (6, 'Atardecer', 48, 2010),
    (7, 'Un minuto', 48, 2010),
    (8, 'Te veo', 48, 2010),
    (9, 'Kafkiano', 48, 2010),
    (10, 'Vuelo', 48, 2010),
    (11, 'Abiquiú', 48, 2010),
    (12, 'Medias medidas', 48, 2010),
    (13, 'Medidas totales', 48, 2010)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 1396 AND t.numero = 3;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (1396, 4, 2011);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Navaja', 48, 2011),
    (2, 'Revólver calibre 38', 46, 2011),
    (3, 'Casa abierta', 47, 2011),
    (4, 'Puntos clave', 46, 2011),
    (5, 'Copiloto', 48, 2011),
    (6, 'Arrinconados', 48, 2011),
    (7, 'Perro problemático', 48, 2011),
    (8, 'Hermanos', 48, 2011),
    (9, 'Micrófono', 48, 2011),
    (10, 'Salud', 48, 2011),
    (11, 'Entrepiso', 47, 2011),
    (12, 'Fin de los tiempos', 46, 2011),
    (13, 'Cara a cara', 51, 2011)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 1396 AND t.numero = 4;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (1396, 5, 2012);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Vive libre o muere', 43, 2012),
    (2, 'Madrigal', 48, 2012),
    (3, 'Peligro', 48, 2012),
    (4, '51 (Cincuenta y uno)', 48, 2012),
    (5, 'Carga de muerte', 49, 2012),
    (6, 'Adquisición', 48, 2012),
    (7, 'Di mi nombre', 48, 2012),
    (8, 'Planeando sobre todos', 48, 2012),
    (9, 'Dinero sangriento', 48, 2013),
    (10, 'Enterrado', 48, 2013),
    (11, 'Confesiones', 48, 2013),
    (12, 'Perro rabioso', 48, 2013),
    (13, 'Tohajiilee', 47, 2013),
    (14, 'Ozymandias', 48, 2013),
    (15, 'Pizarra de granito', 54, 2013),
    (16, 'Felina', 56, 2013)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 1396 AND t.numero = 5;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (66732, 1, 2016);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Capítulo uno: La desaparición de Will Byers', 48, 2016),
    (2, 'Capítulo dos: La loca de la calle Maple', 55, 2016),
    (3, 'Capítulo tres: Todo está bien', 51, 2016),
    (4, 'Capítulo cuatro: El cuerpo', 50, 2016),
    (5, 'Capítulo cinco: La pulga y el acróbata', 52, 2016),
    (6, 'Capítulo seis: El monstruo', 46, 2016),
    (7, 'Capítulo siete: La bañera', 42, 2016),
    (8, 'Capítulo ocho: El otro lado', 54, 2016)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 66732 AND t.numero = 1;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (66732, 2, 2017);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Capítulo uno: MADMAX', 48, 2017),
    (2, 'Capítulo dos: Dulce o truco, bicho raro', 56, 2017),
    (3, 'Capítulo tres: El renacuajo', 51, 2017),
    (4, 'Capítulo cuatro: Will, el Sabio', 46, 2017),
    (5, 'Capítulo cinco: Dig Dug', 58, 2017),
    (6, 'Capítulo seis: El espía', 52, 2017),
    (7, 'Capítulo siete: La hermana perdida', 46, 2017),
    (8, 'Capítulo ocho: El azotamentes', 48, 2017),
    (9, 'Capítulo nueve: El portal', 62, 2017)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 66732 AND t.numero = 2;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (66732, 3, 2019);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Capítulo uno: ¿Me copias, Suzie?', 51, 2019),
    (2, 'Capítulo dos: Ratas de centro comercial', 51, 2019),
    (3, 'Capítulo tres: El caso de la socorrista desaparecida', 50, 2019),
    (4, 'Capítulo cuatro: La prueba de la sauna', 53, 2019),
    (5, 'Capítulo cinco: El ejército del Azotamentes', 52, 2019),
    (6, 'Capítulo seis: E pluribus unum', 60, 2019),
    (7, 'Capítulo siete: La mordedura', 56, 2019),
    (8, 'Capítulo ocho: La batalla de Starcourt', 78, 2019)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 66732 AND t.numero = 3;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (66732, 4, 2022);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'El club Fuego Infernal', 79, 2022),
    (2, 'La maldición de Vecna', 78, 2022),
    (3, 'El monstruo y la superheroína', 64, 2022),
    (4, 'Querido Billy', 79, 2022),
    (5, 'El proyecto Nina', 75, 2022),
    (6, 'La inmersión', 74, 2022),
    (7, 'La masacre en el Laboratorio de Hawkins', 100, 2022),
    (8, 'Papá', 86, 2022),
    (9, 'El huésped', 143, 2022)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 66732 AND t.numero = 4;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (66732, 5, 2025);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Capítulo uno: La misión', 72, 2025),
    (2, 'Capítulo dos: La desaparición de...', 58, 2025),
    (3, 'Capítulo tres: La trampa de Turnbow', 70, 2025),
    (4, 'Capítulo cuatro: Hechicero', 87, 2025),
    (5, 'Capítulo cinco: Electrochoque', 69, 2025),
    (6, 'Capítulo seis: La huida de Camazotz', 76, 2025),
    (7, 'Capítulo siete: El puente', 67, 2025),
    (8, 'Capítulo ocho: Este Lado', 129, 2025)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 66732 AND t.numero = 5;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (100088, 1, 2023);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Cuando Estés Perdido en la Oscuridad', 81, 2023),
    (2, 'Infectados', 53, 2023),
    (3, 'Mucho, Mucho tiempo', 77, 2023),
    (4, 'Por Favor, Toma mi Mano', 47, 2023),
    (5, 'Resistir y Sobrevivir', 60, 2023),
    (6, 'Parentesco', 61, 2023),
    (7, 'Lo que Dejamos Atrás', 57, 2023),
    (8, 'Cuando Más Necesitamos', 52, 2023),
    (9, 'Busca la luz', 46, 2023)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 100088 AND t.numero = 1;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (100088, 2, 2025);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Días Futuros', 59, 2025),
    (2, 'A Través del Valle', 57, 2025),
    (3, 'El Camino', 57, 2025),
    (4, 'Día Uno', 53, 2025),
    (5, 'Siente Su Amor', 45, 2025),
    (6, 'El Precio', 60, 2025),
    (7, 'Convergencia', 50, 2025)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 100088 AND t.numero = 2;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (94997, 1, 2022);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Los herederos del Dragón', 66, 2022),
    (2, 'El príncipe canalla', 54, 2022),
    (3, 'El segundo de su nombre', 63, 2022),
    (4, 'El Rey del mar estrecho', 62, 2022),
    (5, 'Nosotros iluminamos el camino', 60, 2022),
    (6, 'La Princesa y la Reina', 67, 2022),
    (7, 'Marcaderiva', 59, 2022),
    (8, 'El señor de las mareas', 67, 2022),
    (9, 'El Consejo Verde', 58, 2022),
    (10, 'La reina negra', 59, 2022)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 94997 AND t.numero = 1;
INSERT INTO temporadas (contenido_id, numero, anio) VALUES (94997, 2, 2024);
INSERT INTO episodios (temporada_id, numero, titulo, duracion_min, anio)
SELECT t.id, e.numero, e.titulo, e.duracion, e.anio FROM temporadas t,
  (VALUES
    (1, 'Hijo por Hijo', 58, 2024),
    (2, 'Rhaenyra La Cruel', 69, 2024),
    (3, 'El Molino Ardiente', 66, 2024),
    (4, 'El Dragón Rojo y El Dorado', 55, 2024),
    (5, 'El Regente', 63, 2024),
    (6, 'La Plebe', 67, 2024),
    (7, 'La Cosecha Roja', 64, 2024),
    (8, 'La Reina que Siempre Fue', 69, 2024)
  ) AS e(numero, titulo, duracion, anio)
WHERE t.contenido_id = 94997 AND t.numero = 2;

COMMIT;
