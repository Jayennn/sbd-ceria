USE db_elibrary;

INSERT INTO categories (name)
VALUES
    ('Programming'),
    ('Database'),
    ('Networking'),
    ('Artificial Intelligence');

INSERT INTO books
(category_id, title, author, price, stock)
VALUES
    (1, 'Clean Code', 'Robert Martin', 450000, 20),
    (1, 'Java Programming', 'Herbert Schildt', 350000, 15),
    (2, 'Learning SQL', 'Alan Beaulieu', 300000, 25),
    (2, 'Database Systems', 'Thomas Connolly', 400000, 18),
    (3, 'Computer Networks', 'Andrew Tanenbaum', 500000, 12),
    (4, 'Artificial Intelligence', 'Stuart Russell', 650000, 10);

INSERT INTO customers
(name, email, phone, address)
VALUES
    ('John Doe', 'john@gmail.com', '0811111111', 'Jakarta'),
    ('Jane Smith', 'jane@gmail.com', '0822222222', 'Bandung'),
    ('Michael Lee', 'michael@gmail.com', '0833333333', 'Surabaya'),
    ('Sarah Wilson', 'sarah@gmail.com', '0844444444', 'Yogyakarta'),
    ('David Brown', 'david@gmail.com', '0855555555', 'Medan');

INSERT INTO transactions
(customer_id, transaction_date)
VALUES
    (1, '2025-01-10'),
    (1, '2025-01-20'),
    (2, '2025-01-15'),
    (3, '2025-01-18'),
    (4, '2025-01-25'),
    (5, '2025-01-28');

INSERT INTO transaction_details
(transaction_id, book_id, quantity, subtotal)
VALUES
    -- John transaksi 1
    (1, 1, 2, 900000),
    (1, 3, 1, 300000),

    -- John transaksi 2
    (2, 6, 1, 650000),

    -- Jane
    (3, 2, 2, 700000),
    (3, 4, 1, 400000),

    -- Michael
    (4, 5, 1, 500000),
    (4, 3, 2, 600000),

    -- Sarah
    (5, 6, 2, 1300000),

    -- David
    (6, 1, 1, 450000),
    (6, 2, 1, 350000),
    (6, 3, 1, 300000);