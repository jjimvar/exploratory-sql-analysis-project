-- Instalaciones previas: MySQL Server, Visual Studio 2019 redistributable, DB Browser.

-- Tablas de la base de datos
SELECT * FROM regions;
SELECT * FROM species;
SELECT * FROM climate;
SELECT * FROM observations;

-- NIVEL 1: SELECT, LIMIT, DISTINCT, WHERE
--- 1. ¿Cuáles son las primeras 10 observaciones registradas?
SELECT * FROM observations
LIMIT 10; -- Limita el numero de observaciones

--- 2. ¿Qué identificadores de región (region_id) aparecen en los datos?
SELECT DISTINCT region_id FROM observations; --DISTINCT permite visualizar los valores únicos

--- 3. ¿Cuántas especies totales distintas (species_id) se han observado?
SELECT COUNT(DISTINCT species_id) AS total_species FROM observations;
-- COUNT(DISTINCT) permite contabilizar el total de valores únicos de una columna determinada
-- AS permite renombrar columnas existentes o crearlas

--- 4. ¿Cuántas observaciones hay para la región con region_id = 2?
SELECT COUNT(DISTINCT id) AS total_obs FROM observations
WHERE region_id=2;
-- WHERE Permite filtrar filas antes del cálculo de funciones de agregación (COUNT, SUM, AVG, MAX, MIN)

--- 5. ¿Cuántas observaciones se registraron el día 1998-08-08?
-- Tipos de datos sql: https://www.w3schools.com/sql/sql_datatypes.asp
SELECT * FROM observations
WHERE observation_date="1998-08-08";

-- NIVEL 2: GROUP BY, COUNT, ORDER BY, HAVING sin JOIN
--- 6. ¿Cuál es el region_id con más observaciones?
SELECT region_id, COUNT(DISTINCT id) AS tot_obs
FROM observations
GROUP BY region_id -- Agrupamos las observaciones por cada region_id
ORDER BY tot_obs DESC; -- Ordenamos las observaciones de forma descendente

--- 7. ¿Cuáles son los 5 species_id más frecuentes?
SELECT species_id, COUNT(DISTINCT id) AS tot_obs 
FROM observations
GROUP BY species_id
ORDER BY tot_obs DESC
LIMIT 5;

--- 8. ¿Qué especies (species_id) tienen menos de 5 registros?
SELECT species_id, COUNT(DISTINCT id) AS tot_obs 
FROM observations
GROUP BY species_id
HAVING tot_obs<5
ORDER BY tot_obs ASC;
-- HAVING Permite filtrar filas de grupos creadas por GROUP BY

--- 9. ¿Qué observadores (observer) registraron más observaciones?
SELECT observer, COUNT(*) AS total
FROM observations
GROUP BY observer
ORDER BY total DESC;

-- NIVEL 3: JOIN
--- 10. Muestra el nombre de la región (regions.name) para cada observación.
SELECT observations.id, regions.name AS region_name, observations.observation_date -- Mostramos id de observation, name de regions como region_name y observation_date de observations
FROM observations -- Tabla origen
JOIN regions -- Tabla de conexión
ON observations.region_id=regions.id; -- clave de union entre Tablas

--- 11. Muestra el nombre científico de cada especie registrada (species.scientific_name).
SELECT observations.id, species.scientific_name FROM observations
JOIN species ON observations.species_id=species.id;

--- 12. ¿Cuál es la especie más observada por cada región?
SELECT 
	regions.name AS region_name,
	species.scientific_name,
	COUNT(DISTINCT observations.id) AS tot_obs
FROM observations
JOIN regions ON observations.region_id=regions.id
JOIN species ON observations.species_id=species.id
GROUP BY region_name, species.scientific_name 
ORDER BY tot_obs DESC;

-- NIVEL 4: INSERT, UPDATE, DELETE
--- 13. Inserta una nueva observación ficticia en la tabla observations.
INSERT INTO observations (id, species_id, region_id, observer, observation_date, latitude, longitude, count)
VALUES (501, 319, 24, 'obsr45463', '1999-10-08', '-25.381713', '-45.6346', 0);

--- 14. Corrige el nombre científico de una especie con error tipográfico.
UPDATE species
SET scientific_name="Sterna dougalli"
WHERE scientific_name="Sterna dougallii";

--- 15. Elimina una observación de prueba (usa su id)
DELETE FROM observations WHERE id=501;
