CREATE TABLE artists (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE albums (
    id INTEGER PRIMARY KEY,
    title VARCHAR(100),
    artist_id INTEGER REFERENCES artists(id)
);

CREATE TABLE songs (
    id INTEGER PRIMARY KEY,
    title VARCHAR(100),
    duration INTEGER,
    album_id INTEGER REFERENCES albums(id)
);

INSERT INTO artists (id, name)
VALUES
    (1, 'Arjun'),
    (2, 'Vikram'),
    (3, 'Ananya'),
    (4, 'Ravi');

INSERT INTO albums (id, title, artist_id)
VALUES
    (101, 'Horizon', 1),
    (102, 'Echoes', 1),
    (103, 'Midnight', 2),
    (104, 'Aurora', 3),
    (105, 'Origins', 2);

INSERT INTO songs (id, title, duration, album_id)
VALUES
    (201, 'Sunrise', 210, 101),
    (202, 'Ocean', 185, 101),
    (203, 'Dreams', 240, 102),
    (204, 'Shadows', 195, 103),
    (205, 'Starlight', 270, 103),
    (206, 'Rain', 180, 104),
    (207, 'Waves', 225, 104),
    (208, 'Journey', 300, 105);



select * from albums where artist_id =1;
select title, duration from songs where album_id = 103;
select title, duration from songs where album_id = 101 and duration > 200;
update albums set artist_id = 3 where id = 102;
select * from albums;
INSERT INTO albums (id, title, artist_id) VALUES
    (106, 'Infinity', 4);
select * from albums;