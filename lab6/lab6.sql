-- LAB 6: GROUP BY AND HAVING

-- Count books in each genre.
SELECT genres.name, COUNT(*)
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
GROUP BY genres.name;

-- Find the average book price in each genre.
SELECT genres.name, ROUND(AVG(books.price), 2)
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
GROUP BY genres.name;

-- Find the lowest and highest book prices for each author.
SELECT authors.name, MIN(books.price), MAX(books.price)
FROM authors
INNER JOIN books
ON books.authors_author_id = authors.author_id
GROUP BY authors.name;

-- Count books published by each publisher.
SELECT publishers.name, COUNT(*)
FROM publishers
INNER JOIN books
ON books.publishers_publisher_id = publishers.publisher_id
GROUP BY publishers.name;

-- Find the total value of books in each genre.
SELECT genres.name, SUM(books.price)
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
GROUP BY genres.name;

-- Find the average price of books published from 2020 onward.
SELECT genres.name, ROUND(AVG(books.price), 2)
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
WHERE books.publication_year >= 2020
GROUP BY genres.name;

-- Count books and sum their prices for each genre when the price is above 800.
SELECT genres.name, COUNT(*), SUM(books.price)
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
WHERE books.price > 800
GROUP BY genres.name;

-- Count books and find the average price for each publication year.
SELECT books.publication_year, COUNT(*), ROUND(AVG(books.price), 2)
FROM books
WHERE books.publication_year IS NOT NULL
GROUP BY books.publication_year
ORDER BY books.publication_year DESC;

-- Find genres that contain at least two books.
SELECT genres.name, COUNT(*)
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
GROUP BY genres.name
HAVING COUNT(*) >= 2;

-- Find publishers whose average book price is above 800 for books published from 2020 onward.
SELECT publishers.name, ROUND(AVG(books.price), 2)
FROM publishers
INNER JOIN books
ON books.publishers_publisher_id = publishers.publisher_id
WHERE books.publication_year >= 2020
GROUP BY publishers.name
HAVING AVG(books.price) > 800
ORDER BY AVG(books.price) DESC;
