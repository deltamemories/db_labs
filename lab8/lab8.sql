-- LAB 8: CASE EXPRESSIONS

-- Classify books by price.
SELECT books.title, books.price,
       CASE
           WHEN books.price < 800 THEN 'Low price'
           WHEN books.price <= 1500 THEN 'Medium price'
           ELSE 'High price'
       END AS price_category
FROM books
ORDER BY books.price;

-- Classify books by publication year.
SELECT books.title, books.publication_year,
       CASE
           WHEN books.publication_year IS NULL THEN 'Year unknown'
           WHEN books.publication_year <= 2000 THEN 'Old edition'
           WHEN books.publication_year <= 2020 THEN 'Recent edition'
           ELSE 'New edition'
       END AS publication_status
FROM books
ORDER BY books.publication_year;

-- Classify membership plans by annual fee.
SELECT membership_plans.plan_name, membership_plans.annual_fee,
       CASE
           WHEN membership_plans.annual_fee <= 200 THEN 'Low fee'
           WHEN membership_plans.annual_fee <= 800 THEN 'Standard fee'
           ELSE 'High fee'
       END AS plan_category
FROM membership_plans
ORDER BY membership_plans.annual_fee;

-- Count books in each genre and describe the collection size.
SELECT genres.name,
       COUNT(books.book_id) AS books_count,
       CASE
           WHEN COUNT(books.book_id) = 0 THEN 'No books'
           WHEN COUNT(books.book_id) <= 3 THEN 'Small collection'
           ELSE 'Large collection'
       END AS collection_status
FROM genres
LEFT JOIN books
ON books.genres_genre_id = genres.genre_id
GROUP BY genres.genre_id, genres.name
ORDER BY books_count DESC;

-- Count books from each publisher.
SELECT publishers.name,
       COUNT(books.book_id) AS books_count,
       CASE
           WHEN COUNT(books.book_id) = 0 THEN 'No books'
           WHEN COUNT(books.book_id) <= 3 THEN 'A few books'
           ELSE 'Many books'
       END AS publisher_status
FROM publishers
LEFT JOIN books
ON books.publishers_publisher_id = publishers.publisher_id
GROUP BY publishers.publisher_id, publishers.name
ORDER BY books_count DESC;

-- Check the number of copies in the library.
SELECT books.title,
       COALESCE(SUM(library_stock.copies_count), 0) AS copies_total,
       CASE
           WHEN COALESCE(SUM(library_stock.copies_count), 0) = 0 THEN 'Out of stock'
           WHEN COALESCE(SUM(library_stock.copies_count), 0) <= 2 THEN 'Few copies'
           ELSE 'Enough copies'
       END AS stock_status
FROM books
LEFT JOIN library_stock
ON library_stock.books_book_id = books.book_id
GROUP BY books.book_id, books.title
ORDER BY copies_total DESC;

-- Select expensive books with CASE in WHERE.
SELECT books.title, books.price,
       CASE
           WHEN books.price >= 1000 THEN 'High price'
           ELSE 'Regular price'
       END AS price_category
FROM books
WHERE CASE
          WHEN books.price >= 1000 THEN TRUE
          ELSE FALSE
      END
ORDER BY books.price DESC;

-- Sort genres in a custom order with CASE.
SELECT genres.name, books.title, books.price
FROM genres
INNER JOIN books
ON books.genres_genre_id = genres.genre_id
ORDER BY
    CASE
        WHEN genres.name = 'Fantasy' THEN 1
        WHEN genres.name = 'Science Fiction' THEN 2
        WHEN genres.name = 'Detective' THEN 3
        ELSE 4
    END,
    books.title;

-- Count expensive and cheaper books in each genre.
SELECT genres.name,
       COUNT(books.book_id) AS all_books,
       COUNT(CASE WHEN books.price >= 1000 THEN 1 END) AS expensive_books,
       COUNT(CASE WHEN books.price < 1000 THEN 1 END) AS cheaper_books
FROM genres
LEFT JOIN books
ON books.genres_genre_id = genres.genre_id
GROUP BY genres.genre_id, genres.name
ORDER BY genres.name;

-- Count all books and books published from 2020 onward for each publisher.
SELECT publishers.name,
       COUNT(books.book_id) AS all_books,
       COUNT(CASE WHEN books.publication_year >= 2020 THEN 1 END) AS recent_books
FROM publishers
LEFT JOIN books
ON books.publishers_publisher_id = publishers.publisher_id
GROUP BY publishers.publisher_id, publishers.name
HAVING COUNT(CASE WHEN books.publication_year >= 2020 THEN 1 END) > 0
ORDER BY recent_books DESC;
