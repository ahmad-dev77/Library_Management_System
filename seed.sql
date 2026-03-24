-- =========================
-- Sample Books Data
-- =========================
INSERT INTO books (title, author, pages, quantity, published_year, category, is_available)
VALUES
('The Pragmatic Programmer', 'Andrew Hunt and David Thomas', 352, 10, 1999, 'programming', TRUE),
('A Brief History of Time', 'Stephen Hawking', 256, 5, 1988, 'science', TRUE),
('Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', 443, 7, 2011, 'history', TRUE);

-- =========================
-- Sample Members Data
-- =========================
INSERT INTO members (name, email)
VALUES
('ahmad', 'ahmad@gmail.com'),
('ali', 'ali@gmail.com'),
('sara', 'sara@gmail.com');

-- =========================
-- Sample Borrowings Data
-- =========================
INSERT INTO borrowings (member_id, book_id, return_date, actual_return_date)
VALUES
(1, 1, '2026-03-30', NULL),
(1, 2, '2026-04-05', NULL),
(2, 2, '2026-03-28', '2026-03-27'),
(2, 3, '2026-04-10', NULL),
(3, 1, '2026-03-25', '2026-03-24'),
(3, 3, '2026-04-15', NULL);