
CREATE TABLE Movies(
movie_id INT PRIMARY KEY,
title VARCHAR(255),
genre VARCHAR(100),
year INT);

CREATE TABLE Users(
user_id INT PRIMARY KEY,
age INT,
gender VARCHAR(10),
occupation VARCHAR(100));

CREATE TABLE Ratings(
user_id INT,
movie_id INT,
rating DECIMAL(2,1),
FOREIGN KEY(user_id) REFERENCES Users(user_id),
FOREIGN KEY(movie_id) REFERENCES Movies(movie_id));
