CREATE TABLE universe(
    universe_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_types VARCHAR(100) NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    description TEXT
);

CREATE TABLE galaxy(
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    planet_types VARCHAR(100) NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    description TEXT
);

CREATE TABLE star(
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    has_life BOOLEAN NOT NULL,
    is_visible BOOLEAN NOT NULL,  -- added second BOOLEAN column
    age_in_millions_of_years INT NOT NULL,
    distance_from_earth NUMERIC NOT NULL,
    galaxy_id INT NOT NULL,
    FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)
);

CREATE TABLE planet(
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    has_life BOOLEAN NOT NULL,
    is_gaseous BOOLEAN NOT NULL,  -- added second BOOLEAN column
    age_in_millions_of_years INT NOT NULL,
    distance_from_earth NUMERIC NOT NULL,
    star_id INT NOT NULL,
    FOREIGN KEY (star_id) REFERENCES star(star_id)
);


CREATE TABLE moon(
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    has_life BOOLEAN NOT NULL,
    is_eclipsing BOOLEAN NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    distance_from_earth NUMERIC NOT NULL,
    planet_id INT NOT NULL,
    FOREIGN KEY (planet_id) REFERENCES planet(planet_id)
); -- Insert data

INSERT INTO universe (name, galaxy_types, age_in_millions_of_years, description) VALUES
('Multiverse', 'Various types like Spiral, Elliptical', 20000, 'The hypothetical set of multiple universes'),
('Parallel Universe', 'Unknown', 15000, 'A distinct but co-existing universe parallel to ours');


INSERT INTO galaxy (name, planet_types, age_in_millions_of_years, description) VALUES
('Milky Way', 'Terrestrial, Gas Giant, Ice Giant, Dwarf', 13600, 'The galaxy that contains our Solar System'),
('Andromeda', 'Terrestrial, Gas Giant, Ice Giant', 10000, 'The nearest spiral galaxy to the Milky Way'),
('Triangulum', 'Terrestrial, Gas Giant, Ice Giant', 9500, 'The third-largest member of the Local Group of galaxies'),
('Whirlpool', 'Terrestrial', 600, 'A classic spiral galaxy in the constellation Canes Venatici'),
('Sombrero', 'Gas Giant, Ice Giant', 13000, 'A spiral galaxy in the constellation Virgo'),
('Cartwheel', 'Terrestrial, Gas Giant', 500, 'A lenticular galaxy and ring galaxy in the constellation Sculptor');

INSERT INTO star (name, has_life, is_visible, age_in_millions_of_years, distance_from_earth, galaxy_id) VALUES
('Sun', FALSE, TRUE, 4600, 0.00, 1),
('Proxima Centauri', FALSE, FALSE, 4500, 4.24, 1),
('Alpha Centauri A', FALSE, TRUE, 5000, 4.37, 1),
('Betelgeuse', FALSE, TRUE, 8000, 642.5, 1),
('Vega', FALSE, TRUE, 455, 25.04, 1),
('Rigel', FALSE, TRUE, 8000, 863, 1);

INSERT INTO planet (name, has_life, is_gaseous, age_in_millions_of_years, distance_from_earth, star_id) VALUES
('Earth', TRUE, FALSE, 4500, 0.00, 1),
('Mars', FALSE, FALSE, 4500, 225.00, 1),
('Mercury', FALSE, FALSE, 4500, 77.3, 1),
('Venus', FALSE, FALSE, 4500, 41.4, 1),
('Jupiter', FALSE, TRUE, 4500, 628.7, 1),
('Saturn', FALSE, TRUE, 4500, 1275.0, 1),
('Uranus', FALSE, TRUE, 4500, 2720.0, 1),
('Neptune', FALSE, TRUE, 4500, 4345.0, 1),
('Pluto', FALSE, FALSE, 4500, 5906.4, 1),
('Ceres', FALSE, FALSE, 4500, 413.7, 1),
('Haumea', FALSE, FALSE, 4500, 6400.0, 1),
('Makemake', FALSE, FALSE, 4500, 6840.0, 1);

INSERT INTO moon (name, has_life, is_eclipsing, age_in_millions_of_years, distance_from_earth, planet_id) VALUES
('Luna', FALSE, FALSE, 4500, 0.384, 1), 
('Phobos', FALSE, FALSE, 4500, 225.3, 2),  
('Deimos', FALSE, FALSE, 4500, 225.3, 2),  
('Io', FALSE, FALSE, 4500, 628.3, 5),  
('Europa', FALSE, FALSE, 4500, 628.3, 5),  
('Ganymede', FALSE, FALSE, 4500, 628.3, 5),  
('Callisto', FALSE, FALSE, 4500, 628.3, 5),  
('Titan', FALSE, TRUE, 4500, 1275.0, 6),  
('Rhea', FALSE, TRUE, 4500, 1275.0, 6),  
('Iapetus', FALSE, TRUE, 4500, 1275.0, 6),  
('Oberon', FALSE, TRUE, 4500, 2720.0, 7),  
('Titania', FALSE, TRUE, 4500, 2720.0, 7),  
('Umbriel', FALSE, TRUE, 4500, 2720.0, 7),  
('Ariel', FALSE, TRUE, 4500, 2720.0, 7),  
('Triton', FALSE, TRUE, 4500, 4345.0, 8),  
('Nereid', FALSE, TRUE, 4500, 4345.0, 8),  
('Proteus', FALSE, TRUE, 4500, 4345.0, 8),  
('Charon', FALSE, TRUE, 4500, 5906.4, 9),  
('Nix', FALSE, TRUE, 4500, 5906.4, 9),  
('Hydra', FALSE, TRUE, 4500, 5906.4, 9),  
('NewMoon1', FALSE, TRUE, 4000, 1000.0, 10),
('NewMoon2', FALSE, TRUE, 4000, 1100.0, 11),
('NewMoon3', FALSE, TRUE, 4000, 1200.0, 12);
