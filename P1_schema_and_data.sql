-- MySQL 8.0+ | Run once in a new assignment database.
CREATE DATABASE IF NOT EXISTS bookmyshow_assignment
    CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE bookmyshow_assignment;

CREATE TABLE theatres (
    theatre_id INT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    city VARCHAR(80) NOT NULL,
    address VARCHAR(200) NOT NULL,
    UNIQUE (name, city, address)
) ENGINE=InnoDB;

CREATE TABLE screens (
    screen_id INT PRIMARY KEY,
    theatre_id INT NOT NULL,
    screen_name VARCHAR(40) NOT NULL,
    UNIQUE (theatre_id, screen_name),
    FOREIGN KEY (theatre_id) REFERENCES theatres(theatre_id)
) ENGINE=InnoDB;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    certificate VARCHAR(10) NOT NULL,
    duration_minutes SMALLINT UNSIGNED NOT NULL,
    CHECK (duration_minutes > 0)
) ENGINE=InnoDB;

CREATE TABLE languages (
    language_id INT PRIMARY KEY,
    language_name VARCHAR(40) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE formats (
    format_id INT PRIMARY KEY,
    format_name VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE movie_versions (
    version_id INT PRIMARY KEY,
    movie_id INT NOT NULL,
    language_id INT NOT NULL,
    format_id INT NOT NULL,
    UNIQUE (movie_id, language_id, format_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (language_id) REFERENCES languages(language_id),
    FOREIGN KEY (format_id) REFERENCES formats(format_id)
) ENGINE=InnoDB;

CREATE TABLE shows (
    show_id INT PRIMARY KEY,
    screen_id INT NOT NULL,
    version_id INT NOT NULL,
    starts_at DATETIME NOT NULL,
    UNIQUE (screen_id, starts_at),
    INDEX idx_shows_start (starts_at),
    FOREIGN KEY (screen_id) REFERENCES screens(screen_id),
    FOREIGN KEY (version_id) REFERENCES movie_versions(version_id)
) ENGINE=InnoDB;

-- Illustrative sample data (not live cinema schedules).
START TRANSACTION;
INSERT INTO theatres (theatre_id, name, city, address) VALUES
    (1, 'PVR Nexus', 'Bengaluru', 'Sample Mall, Koramangala'),
    (2, 'INOX Central', 'Bengaluru', 'Sample Central Mall');

INSERT INTO screens (screen_id, theatre_id, screen_name) VALUES
    (1, 1, 'Screen 1'), (2, 1, 'Screen 2'),
    (3, 1, 'Screen 3'), (4, 1, 'Screen 4'),
    (5, 1, 'Screen 5'), (6, 2, 'Screen 1');

INSERT INTO movies (movie_id, title, certificate, duration_minutes) VALUES
    (1, 'Dasara', 'UA', 156),
    (2, 'Kisi Ka Bhai Kisi Ki Jaan', 'UA', 144),
    (3, 'Tu Jhoothi Main Makkaar', 'UA', 164),
    (4, 'Avatar: The Way of Water', 'UA', 192);

INSERT INTO languages (language_id, language_name) VALUES
    (1, 'Telugu'), (2, 'Hindi'), (3, 'English');

INSERT INTO formats (format_id, format_name) VALUES
    (1, '2D'), (2, '3D');

INSERT INTO movie_versions (version_id, movie_id, language_id, format_id) VALUES
    (1, 1, 1, 1), (2, 2, 2, 1), (3, 3, 2, 1),
    (4, 4, 3, 2), (5, 4, 2, 2);

INSERT INTO shows (show_id, screen_id, version_id, starts_at) VALUES
    (1, 1, 1, '2023-04-25 12:15:00'),
    (2, 2, 2, '2023-04-25 13:00:00'),
    (3, 2, 2, '2023-04-25 16:10:00'),
    (4, 3, 2, '2023-04-25 18:25:00'),
    (5, 2, 2, '2023-04-25 19:20:00'),
    (6, 2, 2, '2023-04-25 22:30:00'),
    (7, 4, 3, '2023-04-25 13:15:00'),
    (8, 5, 4, '2023-04-25 13:20:00'),
    (9, 1, 1, '2023-04-26 12:15:00'),
    (10, 6, 5, '2023-04-25 14:00:00');
COMMIT;
