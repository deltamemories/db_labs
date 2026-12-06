-- LIBRARY DATABASE: TABLES REQUIRED FOR LABS 5-9

CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(45) NOT NULL
);

CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    biography TEXT
);

CREATE TABLE publishers (
    publisher_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_info VARCHAR(150)
);

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    publication_year INT,
    genres_genre_id INT REFERENCES genres(genre_id),
    authors_author_id INT REFERENCES authors(author_id),
    publishers_publisher_id INT REFERENCES publishers(publisher_id)
);

CREATE TABLE membership_plans (
    plan_id SERIAL PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL,
    annual_fee DECIMAL(10,2) NOT NULL
);

CREATE TABLE readers (
    reader_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    membership_plans_plan_id INT REFERENCES membership_plans(plan_id)
);

CREATE TABLE loans (
    loan_id SERIAL PRIMARY KEY,
    loan_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    readers_reader_id INT REFERENCES readers(reader_id)
);

CREATE TABLE loan_items (
    loan_item_id SERIAL PRIMARY KEY,
    quantity INT NOT NULL,
    loans_loan_id INT REFERENCES loans(loan_id),
    books_book_id INT REFERENCES books(book_id)
);

CREATE TABLE library_stock (
    stock_id SERIAL PRIMARY KEY,
    copies_count INT NOT NULL,
    shelf_location VARCHAR(45),
    books_book_id INT REFERENCES books(book_id)
);

-- Add basic data for the library.

INSERT INTO genres (name) VALUES
('Fantasy'),
('Science Fiction'),
('Detective'),
('Genre without books')
ON CONFLICT DO NOTHING;

INSERT INTO authors (name, biography) VALUES
('J. R. R. Tolkien', 'English writer and philologist'),
('George Orwell', 'English novelist and essayist'),
('Agatha Christie', 'English detective fiction writer')
ON CONFLICT DO NOTHING;

INSERT INTO publishers (name, contact_info) VALUES
('HarperCollins', 'contact@harpercollins.com'),
('Penguin Books', 'info@penguin.co.uk')
ON CONFLICT DO NOTHING;

INSERT INTO membership_plans (plan_name, annual_fee) VALUES
('Basic', 0.00),
('Standard', 500.00),
('Premium', 1200.00)
ON CONFLICT DO NOTHING;

INSERT INTO readers (full_name, email, phone, membership_plans_plan_id)
SELECT 'Alex Smith', 'alex@example.com', '+10000000001', plan_id
FROM membership_plans WHERE plan_name = 'Standard'
AND NOT EXISTS (SELECT 1 FROM readers WHERE email = 'alex@example.com');

INSERT INTO readers (full_name, email, phone, membership_plans_plan_id)
SELECT 'Sam Taylor', 'sam@example.com', '+10000000002', plan_id
FROM membership_plans WHERE plan_name = 'Premium'
AND NOT EXISTS (SELECT 1 FROM readers WHERE email = 'sam@example.com');
