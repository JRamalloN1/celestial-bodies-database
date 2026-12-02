CREATE DATABASE universe;

\connect universe

CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    age_in_millions_of_years INT,
    distance_from_earth NUMERIC,
    has_life BOOLEAN NOT NULL
);

CREATE TABLE planet_types (
    planet_types_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    age_in_millions_of_years INT,
    temperature_in_kelvin INT NOT NULL,
    is_spherical BOOLEAN NOT NULL
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    star_id INT NOT NULL REFERENCES star(star_id),
    planet_types_id INT NOT NULL REFERENCES planet_types(planet_types_id),
    has_life BOOLEAN NOT NULL,
    distance_from_star NUMERIC NOT NULL
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    diameter_in_km INT NOT NULL,
    has_atmosphere BOOLEAN NOT NULL
);

INSERT INTO planet_types (name, description) VALUES
    ('Terrestrial', 'Rocky planet'),
    ('Gas Giant', 'Planet composed mainly of gases'),
    ('Ice Giant', 'Planet composed mainly of icy materials');

INSERT INTO galaxy (name, description, age_in_millions_of_years, distance_from_earth, has_life) VALUES
    ('Milky Way', 'Our home galaxy', 13600, 0, TRUE),
    ('Andromeda', 'A spiral galaxy near the Milky Way', 10000, 2537000, FALSE),
    ('Triangulum', 'A small spiral galaxy', 10000, 2730000, FALSE),
    ('Sombrero', 'A galaxy with a bright central bulge', 13000, 29350000, FALSE),
    ('Whirlpool', 'A famous spiral galaxy', 400, 23000000, FALSE),
    ('Pinwheel', 'A large face-on spiral galaxy', 10000, 21000000, FALSE);

INSERT INTO star (name, galaxy_id, age_in_millions_of_years, temperature_in_kelvin, is_spherical) VALUES
    ('Sun', 1, 4600, 5778, TRUE),
    ('Sirius', 1, 242, 9940, TRUE),
    ('Betelgeuse', 1, 10, 3500, TRUE),
    ('Proxima Centauri', 1, 4850, 3042, TRUE),
    ('Vega', 1, 455, 9602, TRUE),
    ('Rigel', 1, 8, 11000, TRUE);

INSERT INTO planet (name, star_id, planet_types_id, has_life, distance_from_star) VALUES
    ('Mercury', 1, 1, FALSE, 0.39),
    ('Venus', 1, 1, FALSE, 0.72),
    ('Earth', 1, 1, TRUE, 1.00),
    ('Mars', 1, 1, FALSE, 1.52),
    ('Jupiter', 1, 2, FALSE, 5.20),
    ('Saturn', 1, 2, FALSE, 9.58),
    ('Uranus', 1, 3, FALSE, 19.20),
    ('Neptune', 1, 3, FALSE, 30.05),
    ('Sirius b', 2, 1, FALSE, 0.01),
    ('Betelgeuse b', 3, 2, FALSE, 5.00),
    ('Proxima b', 4, 1, FALSE, 0.05),
    ('Vega b', 5, 2, FALSE, 1.00);

INSERT INTO moon (name, planet_id, diameter_in_km, has_atmosphere) VALUES
    ('Moon', 3, 3474, FALSE),
    ('Phobos', 4, 22, FALSE),
    ('Deimos', 4, 12, FALSE),
    ('Io', 5, 3643, FALSE),
    ('Europa', 5, 3122, FALSE),
    ('Ganymede', 5, 5268, FALSE),
    ('Callisto', 5, 4821, FALSE),
    ('Titan', 6, 5150, TRUE),
    ('Rhea', 6, 1527, FALSE),
    ('Iapetus', 6, 1469, FALSE),
    ('Dione', 6, 1123, FALSE),
    ('Tethys', 6, 1062, FALSE),
    ('Enceladus', 6, 504, FALSE),
    ('Mimas', 6, 396, FALSE),
    ('Miranda', 7, 472, FALSE),
    ('Ariel', 7, 1158, FALSE),
    ('Umbriel', 7, 1169, FALSE),
    ('Titania', 7, 1578, FALSE),
    ('Oberon', 7, 1523, FALSE),
    ('Triton', 8, 2707, FALSE);