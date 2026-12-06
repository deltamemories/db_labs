-- LAB 9: WINDOW FUNCTIONS

-- Show average, minimum, and maximum book prices in each genre.
SELECT genres.name,
       books.title,
       books.price,
       ROUND(AVG(books.price) OVER (
           PARTITION BY genres.genre_id
       ), 2) AS average_genre_price,
       MIN(books.price) OVER (
           PARTITION BY genres.genre_id
       ) AS minimum_genre_price,
       MAX(books.price) OVER (
           PARTITION BY genres.genre_id
       ) AS maximum_genre_price
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY genres.genre_id, books.price;

-- Show average price, total price, and book count for each author.
SELECT authors.name,
       books.title,
       books.price,
       ROUND(AVG(books.price) OVER (
           PARTITION BY authors.author_id
       ), 2) AS average_author_price,
       SUM(books.price) OVER (
           PARTITION BY authors.author_id
       ) AS author_price_sum,
       COUNT(books.book_id) OVER (
           PARTITION BY authors.author_id
       ) AS author_books_count
FROM authors
INNER JOIN books
ON books.authors_author_id = authors.author_id
ORDER BY authors.author_id, books.price DESC;

-- Show book count and price range for each publisher.
SELECT publishers.publisher_id,
       publishers.name,
       books.title,
       books.price,
       COUNT(books.book_id) OVER (
           PARTITION BY publishers.publisher_id
       ) AS publisher_books_count,
       MIN(books.price) OVER (
           PARTITION BY publishers.publisher_id
       ) AS minimum_price,
       ROUND(AVG(books.price) OVER (
           PARTITION BY publishers.publisher_id
       ), 2) AS average_price,
       MAX(books.price) OVER (
           PARTITION BY publishers.publisher_id
       ) AS maximum_price
FROM publishers
INNER JOIN books
ON books.publishers_publisher_id = publishers.publisher_id
ORDER BY publishers.publisher_id, books.price;

-- Show general statistics for all books.
SELECT books.title,
       books.price,
       ROUND(AVG(books.price) OVER (), 2) AS average_price_all,
       MIN(books.price) OVER () AS minimum_price_all,
       MAX(books.price) OVER () AS maximum_price_all,
       SUM(books.price) OVER () AS total_price_all,
       COUNT(books.book_id) OVER () AS books_count_all
FROM books
ORDER BY books.price DESC;

-- Calculate a running total of book prices inside each genre.
SELECT genres.name,
       books.title,
       books.publication_year,
       books.price,
       SUM(books.price) OVER (
           PARTITION BY genres.genre_id
           ORDER BY books.publication_year, books.book_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS cumulative_price
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY genres.genre_id, books.publication_year, books.book_id;

-- Calculate the moving average price of three books in each genre.
SELECT genres.name,
       books.title,
       books.publication_year,
       books.price,
       ROUND(AVG(books.price) OVER (
           PARTITION BY genres.genre_id
           ORDER BY books.publication_year, books.book_id
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ), 2) AS moving_average_price
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY genres.genre_id, books.publication_year, books.book_id;

-- Calculate a running total by publication year inside each genre.
SELECT genres.name,
       books.title,
       books.publication_year,
       books.price,
       SUM(books.price) OVER (
           PARTITION BY genres.genre_id
           ORDER BY books.publication_year
           RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS cumulative_price_by_year
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY genres.genre_id, books.publication_year, books.book_id;

-- Count books and calculate average price for each genre and year.
SELECT genres.name,
       books.title,
       books.publication_year,
       books.price,
       COUNT(books.book_id) OVER (
           PARTITION BY genres.genre_id, books.publication_year
       ) AS books_in_genre_year,
       ROUND(AVG(books.price) OVER (
           PARTITION BY genres.genre_id, books.publication_year
       ), 2) AS average_price_genre_year
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY genres.genre_id, books.publication_year, books.title;

-- Rank books by price inside each genre.
SELECT genres.name,
       books.title,
       books.price,
       RANK() OVER (
           PARTITION BY genres.genre_id
           ORDER BY books.price DESC
       ) AS price_rank,
       DENSE_RANK() OVER (
           PARTITION BY genres.genre_id
           ORDER BY books.price DESC
       ) AS dense_price_rank,
       ROW_NUMBER() OVER (
           PARTITION BY genres.genre_id
           ORDER BY books.price DESC, books.book_id
       ) AS row_number
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY genres.genre_id, books.price DESC;

-- Calculate each book's percentage of the total price in its genre.
SELECT genres.name,
       books.title,
       books.price,
       SUM(books.price) OVER (
           PARTITION BY genres.genre_id
       ) AS genre_price_sum,
       ROUND(
           100.0 * books.price /
           NULLIF(
               SUM(books.price) OVER (
                   PARTITION BY genres.genre_id
               ),
               0
           ),
           2
       ) AS percent_of_genre_sum
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY genres.genre_id, percent_of_genre_sum DESC;
