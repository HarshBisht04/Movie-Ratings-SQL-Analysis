# Movie Ratings SQL Analysis

A MySQL project that analyses movies, actors, genres and user ratings.

## Files
- `schema_and_data.sql`: creates the tables and inserts sample data (run first; it drops existing tables with the same names)
- `analysis_queries.sql`: analysis queries (run second)

## Tables
`movies`, `genres`, `actors`, `users`, `ratings`, `movie_genres`, `movie_actors`

## Questions answered
1. Top 5 highest-rated movies
2. Movies rated above 9 by users from India
3. Number of movies in each genre
4. Actor with the most movies
5. Average rating given by each user
6. Release rank of each movie by year
7. Movies grouped as Classic, Modern or New

## Concepts used
Joins, aggregation, `GROUP BY`, `DENSE_RANK()` and `CASE`

## Note
Genre, actor and rating data cover only a sample of the movies.
