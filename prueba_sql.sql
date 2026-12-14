-- ============================================================================
-- PRUEBA FINAL SQL - DESAFÍO LATAM (PostgreSQL / pgAdmin)
-- ============================================================================


-- ----------------------------------------------------------------------------
-- 1. PREGUNTA: Revisa el tipo de relación y crea el modelo correspondiente.
--    Respeta las claves primarias, foráneas y tipos de datos.
-- COMENTARIO: Es una relación muchos a muchos (N a N), por lo que creamos las tablas
-- peliculas, tags y una tabla intermedia peliculas_tags con sus claves primarias y foráneas.
-- ----------------------------------------------------------------------------

CREATE TABLE peliculas (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    anno INTEGER
);

CREATE TABLE tags (
    id INTEGER PRIMARY KEY,
    tag VARCHAR(32)
);

CREATE TABLE peliculas_tags (
    pelicula_id INTEGER,
    tag_id INTEGER,
    FOREIGN KEY (pelicula_id) REFERENCES peliculas(id),
    FOREIGN KEY (tag_id) REFERENCES tags(id)
);


-- ----------------------------------------------------------------------------
-- 2. PREGUNTA: Inserta 5 películas y 5 tags; la primera película debe tener
--    3 tags asociados, la segunda película debe tener 2 tags asociados.
-- COMENTARIO: Con INSERT INTO agregamos 5 películas y 5 tags, y en la tabla intermedia
-- asociamos 3 tags a la película 1 y 2 tags a la película 2.
-- ----------------------------------------------------------------------------

INSERT INTO peliculas (id, nombre, anno) VALUES
(1, 'Toy Story', 1995),
(2, 'Titanic', 1997),
(3, 'Matrix', 1999),
(4, 'Gladiador', 2000),
(5, 'Avatar', 2009);

INSERT INTO tags (id, tag) VALUES
(1, 'Familiar'),
(2, 'Comedia'),
(3, 'Aventura'),
(4, 'Drama'),
(5, 'Suspenso');

INSERT INTO peliculas_tags (pelicula_id, tag_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 4),
(2, 5);


-- ----------------------------------------------------------------------------
-- 3. PREGUNTA: Cuenta la cantidad de tags que tiene cada película.
--    Si una película no tiene tags debe mostrar 0.
-- COMENTARIO: Usamos LEFT JOIN para incluir todas las películas, contamos tag_id con COUNT
-- para que las que no tienen tags muestren 0, y agrupamos con GROUP BY.
-- ----------------------------------------------------------------------------

SELECT peliculas.nombre, COUNT(peliculas_tags.tag_id) AS cantidad_tags
FROM peliculas
LEFT JOIN peliculas_tags ON peliculas.id = peliculas_tags.pelicula_id
GROUP BY peliculas.id, peliculas.nombre
ORDER BY peliculas.id;


-- ----------------------------------------------------------------------------
-- 4. PREGUNTA: Crea las tablas correspondientes respetando los nombres, tipos,
--    claves primarias y foráneas y tipos de datos.
-- COMENTARIO: Son relaciones de uno a muchos hacia respuestas. Creamos preguntas y usuarios
-- con sus claves primarias, y respuestas con sus dos claves foráneas y tipos de datos del modelo.
-- ----------------------------------------------------------------------------

CREATE TABLE preguntas (
    id INTEGER PRIMARY KEY,
    pregunta VARCHAR(255),
    respuesta_correcta VARCHAR
);

CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY,
    nombre VARCHAR(255),
    edad INTEGER
);

CREATE TABLE respuestas (
    id INTEGER PRIMARY KEY,
    respuesta VARCHAR(255),
    usuario_id INTEGER,
    pregunta_id INTEGER,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (pregunta_id) REFERENCES preguntas(id)
);


-- ----------------------------------------------------------------------------
-- 5. PREGUNTA: Agrega 5 usuarios y 5 preguntas.
--    a. La primera pregunta debe estar respondida correctamente dos veces, por dos usuarios diferentes.
--    b. La segunda pregunta debe estar contestada correctamente solo por un usuario.
--    c. Las otras dos preguntas deben tener respuestas incorrectas.
-- COMENTARIO: Insertamos 5 usuarios y 5 preguntas. En respuestas dejamos la pregunta 1 con
-- 2 aciertos de usuarios distintos, la pregunta 2 con 1 acierto, y la 3 y 4 incorrectas.
-- ----------------------------------------------------------------------------

INSERT INTO usuarios (id, nombre, edad) VALUES
(1, 'Juan', 25),
(2, 'Maria', 30),
(3, 'Pedro', 22),
(4, 'Ana', 28),
(5, 'Luis', 35);

INSERT INTO preguntas (id, pregunta, respuesta_correcta) VALUES
(1, 'Capital de Chile', 'Santiago'),
(2, 'Capital de Argentina', 'Buenos Aires'),
(3, 'Capital de Peru', 'Lima'),
(4, 'Capital de Colombia', 'Bogota'),
(5, 'Capital de Brasil', 'Brasilia');

INSERT INTO respuestas (id, respuesta, usuario_id, pregunta_id) VALUES
(1, 'Santiago', 1, 1),
(2, 'Santiago', 2, 1),
(3, 'Buenos Aires', 1, 2),
(4, 'Cusco', 3, 3),
(5, 'Medellin', 4, 4);


-- ----------------------------------------------------------------------------
-- 6. PREGUNTA: Cuenta la cantidad de respuestas correctas totales por usuario
--    (independiente de la pregunta).
-- COMENTARIO: Unimos usuarios, respuestas y preguntas con LEFT JOIN validando en el ON
-- que respuesta sea igual a respuesta_correcta, contamos con COUNT y agrupamos por usuario.
-- ----------------------------------------------------------------------------

SELECT usuarios.nombre, COUNT(preguntas.id) AS respuestas_correctas
FROM usuarios
LEFT JOIN respuestas ON usuarios.id = respuestas.usuario_id
LEFT JOIN preguntas ON respuestas.pregunta_id = preguntas.id
    AND respuestas.respuesta = preguntas.respuesta_correcta
GROUP BY usuarios.id, usuarios.nombre
ORDER BY usuarios.id;


-- ----------------------------------------------------------------------------
-- 7. PREGUNTA: Por cada pregunta, en la tabla preguntas, cuenta cuántos
--    usuarios respondieron correctamente.
-- COMENTARIO: Hacemos LEFT JOIN desde preguntas hacia respuestas comparando en el ON
-- que la respuesta coincida con respuesta_correcta, y contamos los usuarios con COUNT y GROUP BY.
-- ----------------------------------------------------------------------------

SELECT preguntas.pregunta, COUNT(respuestas.usuario_id) AS usuarios_correctos
FROM preguntas
LEFT JOIN respuestas ON preguntas.id = respuestas.pregunta_id
    AND preguntas.respuesta_correcta = respuestas.respuesta
GROUP BY preguntas.id, preguntas.pregunta
ORDER BY preguntas.id;


-- ----------------------------------------------------------------------------
-- 8. PREGUNTA: Implementa un borrado en cascada de las respuestas al borrar
--    un usuario. Prueba la implementación borrando el primer usuario.
-- COMENTARIO: Con ALTER TABLE eliminamos la clave foránea actual de respuestas y la creamos
-- de nuevo con ON DELETE CASCADE. Luego borramos al usuario 1 con DELETE y verificamos ambas tablas.
-- ----------------------------------------------------------------------------

ALTER TABLE respuestas
DROP CONSTRAINT respuestas_usuario_id_fkey,
ADD FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE;

DELETE FROM usuarios WHERE id = 1;

-- Verificamos tabla usuarios (ya no está el usuario 1):
SELECT * FROM usuarios;

-- Verificamos tabla respuestas (sus respuestas se borraron en cascada):
SELECT * FROM respuestas;


-- ----------------------------------------------------------------------------
-- 9. PREGUNTA: Crea una restricción que impida insertar usuarios menores de
--    18 años en la base de datos.
-- COMENTARIO: Usamos ALTER TABLE sobre usuarios para agregar una restricción CHECK
-- que exige que la edad sea mayor o igual a 18.
-- ----------------------------------------------------------------------------

ALTER TABLE usuarios ADD CHECK (edad >= 18);

-- Prueba opcional (si la ejecutas suelta da error porque tiene 15 años):
-- INSERT INTO usuarios (id, nombre, edad) VALUES (6, 'Tomas', 15);


-- ----------------------------------------------------------------------------
-- 10. PREGUNTA: Altera la tabla existente de usuarios agregando el campo email.
--     Debe tener la restricción de ser único.
-- COMENTARIO: Con ALTER TABLE y ADD COLUMN agregamos la columna email a usuarios
-- con la restricción UNIQUE para que no se repitan correos, y consultamos la tabla.
-- ----------------------------------------------------------------------------

ALTER TABLE usuarios ADD COLUMN email VARCHAR(255) UNIQUE;

SELECT * FROM usuarios;
