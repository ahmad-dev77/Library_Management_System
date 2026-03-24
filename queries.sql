-- =========================
-- Borrowing Details
-- =========================
SELECT
m.name AS member_name,
b.title AS book_name,
bo.borrow_date,
bo.return_date,
bo.actual_return_date
FROM borrowings bo
LEFT JOIN members m ON bo.member_id = m.id
LEFT JOIN books b ON bo.book_id = b.id
ORDER BY bo.borrow_date DESC;

-- =========================
-- Currently Borrowed Books
-- =========================
SELECT
m.name AS member_name,
b.title AS book_name,
bo.borrow_date,
bo.return_date
FROM borrowings bo
LEFT JOIN members m ON bo.member_id = m.id
LEFT JOIN books b ON bo.book_id = b.id
WHERE bo.actual_return_date IS NULL;

-- =========================
-- Most Active Member
-- =========================
SELECT
m.name AS member_name,
COUNT(*) AS borrow_count
FROM borrowings bo
LEFT JOIN members m ON bo.member_id = m.id
GROUP BY m.name
ORDER BY borrow_count DESC
LIMIT 1;

-- =========================
-- Most Borrowed Book
-- =========================
SELECT
b.title AS book_name,
COUNT(*) AS borrow_count
FROM borrowings bo
LEFT JOIN books b ON bo.book_id = b.id
GROUP BY b.title
ORDER BY borrow_count DESC
LIMIT 1;

-- =========================
-- Overdue Borrowings
-- =========================
SELECT
m.name AS member_name,
b.title AS book_name,
bo.return_date
FROM borrowings bo
LEFT JOIN members m ON bo.member_id = m.id
LEFT JOIN books b ON bo.book_id = b.id
WHERE bo.return_date < NOW()
AND bo.actual_return_date IS NULL;