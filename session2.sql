CREATE TABLE books (title VARCHAR(80), author VARCHAR(50), genre VARCHAR(30),
                    pages INTEGER, price INTEGER, copies_sold INTEGER, year INTEGER);
INSERT INTO books VALUES
('Dune','Frank Herbert','SciFi',412,450,20000,1965),
('Neuromancer','William Gibson','SciFi',271,350,6000,1984),
('Gone Girl','Gillian Flynn','Thriller',415,399,15000,2012),
('The Hobbit','J.R.R. Tolkien','Fantasy',310,299,30000,1937),
('Sapiens','Yuval Harari','History',443,599,25000,2011),
('Atomic Habits','James Clear','SelfHelp',320,499,40000,2018),
('Project Hail Mary','Andy Weir','SciFi',476,550,12000,2021),
('The Silent Patient','Alex Michaelides','Thriller',336,350,9000,2019),
('Mistborn','Brandon Sanderson','Fantasy',541,450,8000,2006),
('Deep Work','Cal Newport','SelfHelp',296,399,5000,2016);

Select title, pages from books where pages > 400;

Select title, year from books where year between 2006 and 2016;

Select title, genre from books where genre not in ('SciFi', 'Fantasy');

Select title, price*copies_sold as revenue from books where price*copies_sold > 9000000;

SELECT title FROM books WHERE copies_sold / pages > 50;

Select title, author, copies_sold*price as revenue from books
WHERE
  (genre = 'SciFi' or genre = 'Fantasy') and (year < 2000 or year > 2020) and (copies_sold*price > 2000000) and (author != 'Frank Herbert');


CREATE TABLE movies (title VARCHAR(80), director VARCHAR(50), genre VARCHAR(30),
                     runtime INTEGER, rating INTEGER, box_office INTEGER, year INTEGER);
INSERT INTO movies VALUES
('Inception','Christopher Nolan','SciFi',148,8,837,2010),
('Interstellar','Christopher Nolan','SciFi',169,9,677,2014),
('Dune','David Lynch','SciFi',137,6,31,1984),
('Dune','Denis Villeneuve','SciFi',155,8,402,2021),
('Parasite','Bong Joon-ho','Thriller',132,9,262,2019),
('Memento','Christopher Nolan','Thriller',113,8,40,2000),
('Up','Pete Docter','Animation',96,8,735,2009),
('Coco','Lee Unkrich','Animation',105,8,814,2017),
('Whiplash','Damien Chazelle','Drama',106,9,49,2014),
('La La Land','Damien Chazelle','Musical',128,8,471,2016);



-- Select * from movies where title = 'Parasite';
-- update movies set rating = 10 where title = 'Parasite';
-- update movies set genre = 'Musical', rating = 10 where title = 'Whiplash' returning *;
-- update movies set boxoffice = boxoffice + 50 WHERE genre = 'Animation' returning *;
-- delete from movies where runtime < 110 returning *;

update movies set rating = 9 where title = 'Dune' and year = 2021 returning *;
update movies set box_office = box_office + 20 where director = 'Damien Chazelle' returning *;
delete from movies where box_office < 100 and rating < 9 returning *;
