USE db_music;

INSERT INTO labels (name)
VALUES
('Sony Music'),
('Universal Music'),
('Warner Music');

INSERT INTO artists (name)
VALUES
('Coldplay'),
('Imagine Dragons'),
('OneRepublic');

INSERT INTO musicians
(first_name, last_name, birth_date, birth_place)
VALUES
('Chris', 'Martin', '1977-03-02', 'England'),
('Jonny', 'Buckland', '1977-09-11', 'England'),
('Dan', 'Reynolds', '1987-07-14', 'USA'),
('Wayne', 'Sermon', '1984-06-15', 'USA'),
('Ryan', 'Tedder', '1979-06-26', 'USA');

INSERT INTO group_members
(musician_id, artist_id, joined_date, left_date)
VALUES
(1, 1, '1997-01-01', NULL),
(2, 1, '1997-01-01', NULL),
(3, 2, '2008-01-01', NULL),
(4, 2, '2008-01-01', NULL),
(5, 3, '2002-01-01', NULL);

INSERT INTO genres (name)
VALUES
('Pop'),
('Rock'),
('Alternative Rock'),
('Electronic');

INSERT INTO albums
(title, artist_id, label_id, release_year)
VALUES
('Parachutes', 1, 1, 2000),
('A Rush of Blood to the Head', 1, 1, 2002),
('Night Visions', 2, 2, 2012),
('Evolve', 2, 2, 2017),
('Native', 3, 3, 2013);

INSERT INTO tracks
(album_id, genre_id, track_number, title, duration_seconds)
VALUES

-- Parachutes
(1, 2, 1, 'Dont Panic', 137),
(1, 2, 2, 'Shiver', 300),
(1, 2, 3, 'Yellow', 269),

-- A Rush of Blood to the Head
(2, 2, 1, 'Politik', 320),
(2, 2, 2, 'Clocks', 307),

-- Night Visions
(3, 3, 1, 'Radioactive', 186),
(3, 3, 2, 'Demons', 177),

-- Evolve
(4, 1, 1, 'Believer', 204),
(4, 1, 2, 'Thunder', 187),

-- Native
(5, 1, 1, 'Counting Stars', 257),
(5, 1, 2, 'If I Lose Myself', 240);

INSERT INTO reviewers
(joined_date)
VALUES
('2023-01-15'),
('2023-03-20'),
('2024-01-05'),
('2024-05-10');

INSERT INTO album_reviews
(reviewer_id, album_id, rating, comment)
VALUES
(1, 1, 5, 'Excellent debut album'),
(2, 1, 4, 'Very good'),
(1, 3, 5, 'Amazing album'),
(3, 3, 4, 'Great songs'),
(2, 4, 5, 'Best Imagine Dragons album'),
(4, 5, 4, 'Good pop album');

INSERT INTO track_reviews
(reviewer_id, track_id, rating, comment)
VALUES
(1, 3, 5, 'Yellow is legendary'),
(2, 3, 4, 'Beautiful song'),
(1, 5, 5, 'Clocks is a masterpiece'),
(2, 6, 5, 'Radioactive is powerful'),
(3, 6, 4, 'Very catchy'),
(4, 8, 5, 'Believer motivates me'),
(1, 10, 5, 'Counting Stars is iconic'),
(2, 10, 4, 'Still great after years');