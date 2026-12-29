CREATE DATABASE ott_project;
USE ott_project;
CREATE TABLE Movies(
Movie_id INT primary key,
Movie_name varchar(50),
genre varchar(20),
rating decimal(2,1),
release_year int
);
INSERT INTO Movies VALUES (1, 'RRR', 'Action', 8.5, 2022);
INSERT INTO Movies VALUES (2, 'Jersey', 'Drama', 8.9, 2019);
INSERT INTO Movies VALUES (3, 'KGF', 'Action', 8.2, 2018);
INSERT INTO Movies VALUES (4, 'Arjun Reddy', 'Romance', 8.1, 2017);
INSERT INTO Movies VALUES (5, 'Hanu-Man', 'Action', 8.0, 2024);
SELECT * FROM Movies;
CREATE TABLE Users (
  user_id INT PRIMARY KEY,
  user_name VARCHAR(50),
  city VARCHAR(30),
  subscription VARCHAR(20)
);
INSERT INTO Users VALUES (1, 'Rahul', 'Vizag', 'Premium');
INSERT INTO Users VALUES (2, 'Priya', 'Hyderabad', 'Free');
INSERT INTO Users VALUES (3, 'Arun', 'Vizag', 'Premium');
INSERT INTO Users VALUES (4, 'Sneha', 'Vijayawada', 'Free');
INSERT INTO Users VALUES (5, 'Kiran', 'Vizag', 'Premium');
SELECT * FROM Users;
CREATE TABLE Watch_History (
  watch_id INT PRIMARY KEY,
  user_id INT,
  movie_id INT,
  watch_date DATE
);
INSERT INTO Watch_History VALUES (1, 1, 1, '2026-12-20');
INSERT INTO Watch_History VALUES (2, 1, 5, '2026-12-21');
INSERT INTO Watch_History VALUES (3, 2, 2, '2026-12-22');
INSERT INTO Watch_History VALUES (4, 3, 1, '2026-12-23');
INSERT INTO Watch_History VALUES (5, 4, 4, '2026-12-24');
INSERT INTO Watch_History VALUES (6, 5, 3, '2026-12-25');
INSERT INTO Watch_History VALUES (7, 5, 1, '2026-12-26');
SELECT * FROM Users 
WHERE city = 'Vizag' AND subscription = 'Premium';
SELECT * FROM Movies 
WHERE rating > 8.5;
SELECT * FROM Movies
ORDER BY rating DESC;
SELECT * FROM Movies
ORDER BY rating DESC
LIMIT 3;
SELECT Users.user_name, Movies.movie_name, Watch_History.watch_date
FROM Watch_History
JOIN Users ON Watch_History.user_id = Users.user_id
JOIN Movies ON Watch_History.movie_id = Movies.movie_id;
DESC Users;
DESC Movies;
SELECT Users.user_name, Movies.Movie_name, Watch_History.watch_date
FROM Watch_History
JOIN Users ON Watch_History.user_id = Users.user_id
JOIN Movies ON Watch_History.movie_id = Movies.Movie_id
WHERE Users.user_name = 'Rahul';
SELECT Movies.Movie_name, COUNT(*) AS total_views
FROM Watch_History
JOIN Movies ON Watch_History.movie_id = Movies.Movie_id
GROUP BY Movies.Movie_name
ORDER BY total_views DESC;
SELECT genre, AVG(rating) AS avg_rating
FROM Movies
GROUP BY genre;