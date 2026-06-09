
SELECT genre,COUNT(*) total_movies
FROM Movies
GROUP BY genre;

SELECT movie_id,AVG(rating) avg_rating
FROM Ratings
GROUP BY movie_id
ORDER BY avg_rating DESC;

SELECT user_id,COUNT(*) total_ratings
FROM Ratings
GROUP BY user_id
ORDER BY total_ratings DESC;
