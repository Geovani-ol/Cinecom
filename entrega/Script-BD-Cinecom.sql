-- =====================================================================
--  Cinecom · Script de creación de la base de datos (PostgreSQL)
--  Proyecto final · Unidad 4: Programación del lado del servidor
--
--  Uso con psql (como usuario con permisos para crear bases de datos):
--      psql -U postgres -f database/schema.sql
--      psql -U postgres -d cinecom -f database/seed.sql
-- =====================================================================

DROP DATABASE IF EXISTS cinecom;
CREATE DATABASE cinecom WITH ENCODING 'UTF8' TEMPLATE template0;

\connect cinecom

-- @tablas  (todo lo que sigue se ejecuta dentro de la base cinecom)

-- ---------------------------------------------------------------------
--  Usuarios de la aplicación. La contraseña se guarda como hash bcrypt.
-- ---------------------------------------------------------------------
CREATE TABLE usuarios (
  id            SERIAL       PRIMARY KEY,
  nombre        VARCHAR(80)  NOT NULL,
  email         VARCHAR(120) NOT NULL UNIQUE,
  password_hash VARCHAR(100) NOT NULL,
  creado_en     TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
  CONSTRAINT usuarios_email_formato CHECK (email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$')
);

-- ---------------------------------------------------------------------
--  Catálogo: géneros, películas/series y su relación N:M
-- ---------------------------------------------------------------------
CREATE TABLE generos (
  id     SERIAL      PRIMARY KEY,
  nombre VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE contenidos (
  id              INTEGER       PRIMARY KEY,           -- id de TMDB
  slug            VARCHAR(80)   NOT NULL UNIQUE,
  titulo          VARCHAR(150)  NOT NULL,
  titulo_original VARCHAR(150)  NOT NULL,
  tipo            VARCHAR(10)   NOT NULL CHECK (tipo IN ('pelicula', 'serie')),
  anio            SMALLINT      NOT NULL CHECK (anio BETWEEN 1888 AND 2100),
  duracion        VARCHAR(20)   NOT NULL,
  temporadas      SMALLINT,                            -- solo series
  episodios       SMALLINT,                            -- solo series
  clasificacion   VARCHAR(10)   NOT NULL,
  puntuacion      NUMERIC(3,1)  NOT NULL CHECK (puntuacion BETWEEN 0 AND 10),
  sinopsis        TEXT          NOT NULL,
  tagline         VARCHAR(200)  NOT NULL DEFAULT '',
  director        VARCHAR(120)  NOT NULL DEFAULT '',
  pais            VARCHAR(60)   NOT NULL DEFAULT '',
  idioma          VARCHAR(40)   NOT NULL DEFAULT '',
  audio           VARCHAR(120)  NOT NULL DEFAULT '',
  calidad         TEXT[]        NOT NULL DEFAULT '{}',
  etiqueta        VARCHAR(30)   NOT NULL DEFAULT '',
  poster          VARCHAR(200)  NOT NULL,
  backdrop        VARCHAR(200)  NOT NULL,
  trailer         VARCHAR(200)  NOT NULL,
  destacado       BOOLEAN       NOT NULL DEFAULT FALSE,
  orden           SMALLINT      NOT NULL DEFAULT 0,    -- posición en "destacados"
  precio          NUMERIC(8,2)  NOT NULL CHECK (precio > 0)  -- compra individual
);

CREATE INDEX contenidos_tipo_idx ON contenidos (tipo);

CREATE TABLE contenido_generos (
  contenido_id INTEGER NOT NULL REFERENCES contenidos (id) ON DELETE CASCADE,
  genero_id    INTEGER NOT NULL REFERENCES generos (id)    ON DELETE CASCADE,
  PRIMARY KEY (contenido_id, genero_id)
);

CREATE TABLE reparto (
  id           SERIAL       PRIMARY KEY,
  contenido_id INTEGER      NOT NULL REFERENCES contenidos (id) ON DELETE CASCADE,
  nombre       VARCHAR(100) NOT NULL,
  personaje    VARCHAR(100) NOT NULL,
  foto         VARCHAR(200) NOT NULL,
  orden        SMALLINT     NOT NULL DEFAULT 0
);

-- ---------------------------------------------------------------------
--  Temporadas y episodios (solo para contenidos de tipo serie)
-- ---------------------------------------------------------------------
CREATE TABLE temporadas (
  id           SERIAL   PRIMARY KEY,
  contenido_id INTEGER  NOT NULL REFERENCES contenidos (id) ON DELETE CASCADE,
  numero       SMALLINT NOT NULL CHECK (numero > 0),
  anio         SMALLINT NOT NULL,
  UNIQUE (contenido_id, numero)
);

CREATE TABLE episodios (
  id           SERIAL       PRIMARY KEY,
  temporada_id INTEGER      NOT NULL REFERENCES temporadas (id) ON DELETE CASCADE,
  numero       SMALLINT     NOT NULL CHECK (numero > 0),
  titulo       VARCHAR(150) NOT NULL,
  duracion_min SMALLINT     NOT NULL CHECK (duracion_min > 0),
  anio         SMALLINT     NOT NULL,
  UNIQUE (temporada_id, numero)
);

-- ---------------------------------------------------------------------
--  Planes de membresía (mensual / anual)
-- ---------------------------------------------------------------------
CREATE TABLE planes (
  id            VARCHAR(20)  PRIMARY KEY,               -- 'mensual', 'anual'
  nombre        VARCHAR(60)  NOT NULL,
  precio        NUMERIC(8,2) NOT NULL CHECK (precio > 0),
  periodo       VARCHAR(20)  NOT NULL,                  -- texto para mostrar
  duracion_dias SMALLINT     NOT NULL CHECK (duracion_dias > 0),
  descripcion   VARCHAR(150) NOT NULL DEFAULT ''
);

-- ---------------------------------------------------------------------
--  Compras simuladas: individual (un título) o membresía (un plan)
-- ---------------------------------------------------------------------
CREATE TABLE compras (
  id               SERIAL       PRIMARY KEY,
  usuario_id       INTEGER      NOT NULL REFERENCES usuarios (id) ON DELETE CASCADE,
  tipo             VARCHAR(12)  NOT NULL CHECK (tipo IN ('individual', 'membresia')),
  contenido_id     INTEGER      REFERENCES contenidos (id),
  plan_id          VARCHAR(20)  REFERENCES planes (id),
  monto            NUMERIC(8,2) NOT NULL CHECK (monto >= 0),
  tarjeta_ultimos4 CHAR(4)      NOT NULL,               -- nunca se guarda la tarjeta completa
  fecha            TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
  CONSTRAINT compras_tipo_coherente CHECK (
    (tipo = 'individual' AND contenido_id IS NOT NULL AND plan_id IS NULL) OR
    (tipo = 'membresia'  AND plan_id IS NOT NULL AND contenido_id IS NULL)
  )
);

CREATE INDEX compras_usuario_idx ON compras (usuario_id, fecha DESC);
-- Un usuario no puede comprar dos veces el mismo título.
CREATE UNIQUE INDEX compras_individual_unica
  ON compras (usuario_id, contenido_id) WHERE tipo = 'individual';

-- ---------------------------------------------------------------------
--  Suscripciones generadas por una compra de membresía
-- ---------------------------------------------------------------------
CREATE TABLE suscripciones (
  id         SERIAL      PRIMARY KEY,
  usuario_id INTEGER     NOT NULL REFERENCES usuarios (id) ON DELETE CASCADE,
  plan_id    VARCHAR(20) NOT NULL REFERENCES planes (id),
  compra_id  INTEGER     NOT NULL UNIQUE REFERENCES compras (id) ON DELETE CASCADE,
  inicio     TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  fin        TIMESTAMPTZ NOT NULL,
  estado     VARCHAR(10) NOT NULL DEFAULT 'activa' CHECK (estado IN ('activa', 'cancelada')),
  CHECK (fin > inicio)
);

-- Solo puede existir una suscripción activa por usuario.
CREATE UNIQUE INDEX suscripciones_una_activa
  ON suscripciones (usuario_id) WHERE estado = 'activa';

-- ---------------------------------------------------------------------
--  Favoritos de cada usuario (N:M usuarios-contenidos)
-- ---------------------------------------------------------------------
CREATE TABLE favoritos (
  usuario_id   INTEGER     NOT NULL REFERENCES usuarios (id)   ON DELETE CASCADE,
  contenido_id INTEGER     NOT NULL REFERENCES contenidos (id) ON DELETE CASCADE,
  agregado_en  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (usuario_id, contenido_id)
);
