-- LAB 5: INSERTING DATA AND BASIC SELECT QUERIES

-- Add a genre that has no books.
INSERT INTO genres (name)
SELECT 'Unused genre'
WHERE NOT EXISTS (
    SELECT 1 FROM genres WHERE name = 'Unused genre'
);

-- Add a fantasy book.
INSERT INTO books
(title, price, publication_year, genres_genre_id, authors_author_id, publishers_publisher_id)
SELECT
    'The Hobbit',
    900.00,
    1937,
    (SELECT genre_id FROM genres WHERE name = 'Fantasy' LIMIT 1),
    (SELECT author_id FROM authors WHERE name = 'J. R. R. Tolkien' LIMIT 1),
    (SELECT publisher_id FROM publishers WHERE name = 'HarperCollins' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'The Hobbit');

-- Add a science fiction book.
INSERT INTO books
(title, price, publication_year, genres_genre_id, authors_author_id, publishers_publisher_id)
SELECT
    '1984',
    750.00,
    1949,
    (SELECT genre_id FROM genres WHERE name = 'Science Fiction' LIMIT 1),
    (SELECT author_id FROM authors WHERE name = 'George Orwell' LIMIT 1),
    (SELECT publisher_id FROM publishers WHERE name = 'Penguin Books' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = '1984');

-- Add a detective book.
INSERT INTO books
(title, price, publication_year, genres_genre_id, authors_author_id, publishers_publisher_id)
SELECT
    'Murder on the Orient Express',
    1100.00,
    1934,
    (SELECT genre_id FROM genres WHERE name = 'Detective' LIMIT 1),
    (SELECT author_id FROM authors WHERE name = 'Agatha Christie' LIMIT 1),
    (SELECT publisher_id FROM publishers WHERE name = 'HarperCollins' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Murder on the Orient Express');

-- Show all books.
SELECT ALL *
FROM books;

-- Show the three most expensive books.
SELECT title, price, publication_year
FROM books
ORDER BY price DESC
LIMIT 3;

-- Show genre names that are used by books.
SELECT DISTINCT genres.name
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id;

-- Count all books.
SELECT COUNT(*)
FROM books;

-- Count books with a known price.
SELECT COUNT(price)
FROM books;

-- Count different publishers represented in the book collection.
SELECT COUNT(DISTINCT publishers_publisher_id)
FROM books;

-- Find the lowest book price.
SELECT MIN(price)
FROM books;

-- Find the highest book price.
SELECT MAX(price)
FROM books;

-- Calculate the sum of all book prices.
SELECT SUM(price)
FROM books;

-- Calculate the average book price.
SELECT AVG(price)
FROM books;

-- Add 300 to each book price in the result.
SELECT title, price, price + 300
FROM books;

-- Calculate 10 percent of each book price.
SELECT title, price, price * 10 / 100
FROM books;

-- Use string functions.
SELECT
    title,
    UPPER(title),
    LOWER(title),
    LENGTH(title),
    LEFT(title, 10)
FROM books;

-- Use math functions.
SELECT
    title,
    price,
    ROUND(price * 1.05, 2),
    CEILING(price / 100.0),
    FLOOR(price / 100.0),
    ABS(price - 1000)
FROM books;

-- Use date and time functions.
SELECT
    title,
    CURRENT_DATE,
    CURRENT_TIMESTAMP,
    CURRENT_DATE + INTERVAL '7 days',
    EXTRACT(YEAR FROM CURRENT_DATE)
FROM books;

-- Join books and genres with FROM and WHERE.
SELECT books.title, genres.name
FROM books, genres
WHERE books.genres_genre_id = genres.genre_id;

-- Join books, genres, and authors.
SELECT books.title, genres.name, authors.name
FROM books
INNER JOIN genres
ON books.genres_genre_id = genres.genre_id
INNER JOIN authors
ON books.authors_author_id = authors.author_id;

-- Show all genres and all matching books.
SELECT
    genres.genre_id,
    genres.name,
    books.book_id,
    books.title
FROM genres
FULL JOIN books
ON genres.genre_id = books.genres_genre_id;

-- Find genres that have no books.
SELECT genres.name, books.book_id
FROM genres
LEFT JOIN books
ON genres.genre_id = books.genres_genre_id
WHERE books.book_id IS NULL;

-- Show all genres, including genres without books.
SELECT genres.name, books.book_id, books.title
FROM books
RIGHT JOIN genres
ON books.genres_genre_id = genres.genre_id;

-- Find books with prices between 500 and 1500.
SELECT title, price
FROM books
WHERE price > 500
AND price < 1500
AND authors_author_id IS NOT NULL
ORDER BY price;

-- Use AND and OR.
SELECT title, price, genres_genre_id
FROM books
WHERE (genres_genre_id = (SELECT genre_id FROM genres WHERE name = 'Fantasy' LIMIT 1)
       AND price != 0)
OR (genres_genre_id = (SELECT genre_id FROM genres WHERE name = 'Science Fiction' LIMIT 1)
    AND price = 750);

-- Use BETWEEN.
SELECT title, price
FROM books
WHERE price BETWEEN 700 AND 1000;

-- Use NOT BETWEEN, IN, and NOT IN.
SELECT title, price, genres_genre_id, publishers_publisher_id
FROM books
WHERE price NOT BETWEEN 700 AND 1000
OR (genres_genre_id IN (
        SELECT genre_id FROM genres WHERE name IN ('Fantasy', 'Science Fiction')
    )
    AND publishers_publisher_id NOT IN (3, 4));

-- Search book titles by a pattern and sort the result.
SELECT title, price
FROM books
WHERE title LIKE '%the%'
ORDER BY price DESC;
