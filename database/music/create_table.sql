CREATE DATABASE db_music;
USE db_music;

CREATE TABLE labels (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE musicians (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    birth_place VARCHAR(100)
);

CREATE TABLE artists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE group_members (
    musician_id INT,
    artist_id INT,
    joined_date DATE,
    left_date DATE,

    PRIMARY KEY (musician_id, artist_id),

    FOREIGN KEY (musician_id)
        REFERENCES musicians(id),

    FOREIGN KEY (artist_id)
        REFERENCES artists(id)
);

CREATE TABLE albums (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    artist_id INT NOT NULL,
    label_id INT NOT NULL,
    release_year YEAR NOT NULL,

    FOREIGN KEY (artist_id)
        REFERENCES artists(id),

    FOREIGN KEY (label_id)
        REFERENCES labels(id)
);

CREATE TABLE genres (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE tracks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    album_id INT NOT NULL,
    genre_id INT NOT NULL,
    track_number INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    duration_seconds INT NOT NULL,

    FOREIGN KEY (album_id)
        REFERENCES albums(id),

    FOREIGN KEY (genre_id)
        REFERENCES genres(id),

    UNIQUE (album_id, track_number)
);

CREATE TABLE reviewers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    joined_date DATE NOT NULL
);

CREATE TABLE album_reviews (
    reviewer_id INT,
    album_id INT,
    rating INT NOT NULL,
    comment TEXT,

    PRIMARY KEY (reviewer_id, album_id),

    FOREIGN KEY (reviewer_id)
        REFERENCES reviewers(id),

    FOREIGN KEY (album_id)
        REFERENCES albums(id)
);

CREATE TABLE track_reviews (
    reviewer_id INT,
    track_id INT,
    rating INT NOT NULL,
    comment TEXT,

    PRIMARY KEY (reviewer_id, track_id),

    FOREIGN KEY (reviewer_id)
        REFERENCES reviewers(id),

    FOREIGN KEY (track_id)
        REFERENCES tracks(id)
);