USE db_bookstore;

INSERT INTO customers (name, address, email)
VALUES
    ('John Doe', 'Jakarta', 'john@gmail.com'),
    ('Jane Smith', 'Bandung', 'jane@gmail.com'),
    ('Michael Lee', 'Surabaya', 'michael@gmail.com'),
    ('Sarah Wilson', 'Yogyakarta', 'sarah@gmail.com');

INSERT INTO books (title, author, publisher, publication_year, price)
VALUES
    ('Database Systems', 'Thomas Connolly', 'Pearson', 2020, 250000),
    ('Learning SQL', 'Alan Beaulieu', 'OReilly', 2021, 300000),
    ('Java Programming', 'Herbert Schildt', 'McGraw Hill', 2019, 275000),
    ('Data Structures', 'Mark Allen Weiss', 'Pearson', 2022, 350000);

INSERT INTO transactions (customer_id, book_id, transaction_date, quantity, total_price)
VALUES
    (1, 1, '2025-01-10', 1, 250000),
    (1, 2, '2025-01-15', 2, 600000),
    (2, 3, '2025-01-12', 1, 275000),
    (2, 4, '2025-01-20', 1, 350000),
    (3, 2, '2025-01-18', 3, 900000),
    (4, 1, '2025-01-25', 2, 500000),
    (4, 3, '2025-01-28', 1, 275000);