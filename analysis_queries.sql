SELECT * FROM actors;
SELECT * FROM genres;
SELECT * FROM movie_actors;
SELECT * FROM movie_genres;
SELECT * FROM movies;
SELECT * FROM ratings;
SELECT * FROM users;


## Q1. What are the top 5 highest-rated movies based on rating?

SELECT m.title, r.rating
FROM movies m
join ratings r
on m.movie_id = r.movie_id
ORDER BY r.rating DESC
LIMIT 5;


## Q2. Which movies have been rated above 9 by users from india?

SELECT m.title, r.rating
FROM movies m
JOIN ratings r
ON m.movie_id = r.movie_id
JOIN users u
ON u.user_id = r.user_id
WHERE r.rating >= 9 AND u.country = 'India';


## Q3  How many movies belong to each genre?
SELECT  g.genre_name, COUNT(m.movie_id) AS Total_Movies
FROM movies m
JOIN movie_genres mg
ON  m.movie_id = mg.movie_id
JOIN genres g 
ON g.genre_id = mg.genre_id
Group BY g.genre_name
ORDER BY Total_Movies DESC;


## Q4 Which Actor has acted in the highest number of movies?

SELECT a.`name`, COUNT(m.movie_id) AS Total_Movies
FROM actors a
JOIN movie_actors ma 
ON a.actor_id = ma.actor_id
JOIN movies m
ON m.movie_id = ma.movie_id
GROUP BY a.`name`
ORDER BY Total_Movies DESC;

# Q5 What is the average rating given by each user?
SELECT u.`name`, ROUND(AVG(r.rating),2) AS AVG_Rating
FROM ratings r
JOIN users u
ON r.user_id = u.user_id
GROUP BY u.`name`
ORDER BY AVG_Rating DESC;



## Q6 Assign a realase rank to each movie using its release year.
SELECT title, release_year,
DENSE_RANK() OVER(ORDER BY release_year ) AS Release_Ranks
FROM movies
;


## Q7 Classify movies as 'Classic', 'Mordern', or 'New' based on release year.

SELECT title, release_year,
CASE 
	WHEN release_year < 2000 THEN 'Classic'
    WHEN release_year > 2000 AND release_year <2020  THEN 'Mordern'
    ELSE 'New'
    END AS Era_Bucket
FROM movies;


