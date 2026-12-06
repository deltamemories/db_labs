-- LAB 7: SUBQUERIES AND SET OPERATIONS

-- Find the most expensive book.
SELECT books.title, books.price
FROM books
WHERE books.price = (
    SELECT MAX(books.price)
    FROM books
);

-- Find the cheapest book.
SELECT books.title, books.price
FROM books
WHERE books.price = (
    SELECT MIN(books.price)
    FROM books
);

-- Count books in each genre with a subquery.
SELECT genres.name,
       (
           SELECT COUNT(*)
           FROM books
           WHERE books.genres_genre_id = genres.genre_id
       )
FROM genres;

-- Find books that cost more than the average book price.
SELECT books.title, books.price
FROM books
WHERE books.price > (
    SELECT SUM(books.price) / COUNT(*)
    FROM books
);

-- Find genres with an average book price above the library average.
SELECT genres.name, ROUND(AVG(books.price), 2)
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
GROUP BY genres.name
HAVING AVG(books.price) > (
    SELECT ROUND(AVG(books.price), 2)
    FROM books
);

-- Find books written by George Orwell using IN.
SELECT books.title, books.price
FROM books
WHERE books.authors_author_id IN (
    SELECT authors.author_id
    FROM authors
    WHERE authors.name = 'George Orwell'
);

-- Find authors who do not have books using NOT IN.
SELECT authors.name
FROM authors
WHERE authors.author_id NOT IN (
    SELECT books.authors_author_id
    FROM books
    WHERE books.authors_author_id IS NOT NULL
);

-- Find books more expensive than at least one fantasy book using ANY.
SELECT books.title, books.price
FROM books
WHERE books.price > ANY (
    SELECT books.price
    FROM books
    INNER JOIN genres
    ON books.genres_genre_id = genres.genre_id
    WHERE genres.name = 'Fantasy'
);

-- Find books cheaper than at least one detective book using SOME.
SELECT books.title, books.price
FROM books
WHERE books.price < SOME (
    SELECT books.price
    FROM books
    INNER JOIN genres
    ON books.genres_genre_id = genres.genre_id
    WHERE genres.name = 'Detective'
);

-- Find the most expensive books that have an author and are not in stock.
SELECT books.title, books.price
FROM books
WHERE books.price >= ALL (
    SELECT books2.price
    FROM books books2
)
AND EXISTS (
    SELECT 1
    FROM authors
    WHERE authors.author_id = books.authors_author_id
)
AND NOT EXISTS (
    SELECT 1
    FROM library_stock
    WHERE library_stock.books_book_id = books.book_id
);

-- Combine books that cost at least 1000 or were published from 2024 onward.
SELECT books.title
FROM books
WHERE books.price >= 1000
UNION
SELECT books.title
FROM books
WHERE books.publication_year >= 2024
ORDER BY title;

-- Combine fantasy and detective books and keep duplicates.
SELECT books.title
FROM books
INNER JOIN genres
ON books.genres_genre_id = genres.genre_id
WHERE genres.name = 'Fantasy'
UNION ALL
SELECT books.title
FROM books
INNER JOIN genres
ON books.genres_genre_id = genres.genre_id
WHERE genres.name = 'Detective'
ORDER BY title;

-- Find books by Agatha Christie that cost more than 800 using INTERSECT.
SELECT books.title
FROM books
WHERE books.authors_author_id IN (
    SELECT authors.author_id
    FROM authors
    WHERE authors.name = 'Agatha Christie'
)
INTERSECT
SELECT books.title
FROM books
WHERE books.price > 800
ORDER BY title;

-- Find fantasy books that cost at least 800 using EXCEPT.
SELECT books.title
FROM books
WHERE books.genres_genre_id IN (
    SELECT genres.genre_id
    FROM genres
    WHERE genres.name = 'Fantasy'
)
EXCEPT
SELECT books.title
FROM books
WHERE books.price < 800
ORDER BY title;

-- Find genres that have expensive or recently published books.
SELECT genres.name
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
WHERE books.price > 1000
UNION
SELECT genres.name
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
WHERE books.publication_year >= 2024
ORDER BY name;
