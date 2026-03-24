# 📚 Library Management System

## 📌 Overview

This project is a simple Library Management System built using MySQL.
It manages books, members, and borrowing operations.

The system allows tracking which member borrowed which book, when it was borrowed, and whether it has been returned or not.

---

## 🚀 Features

* Manage books (title, author, category, quantity)
* Manage members
* Track borrowing and returning books
* Identify most active member
* Identify most borrowed book
* Detect overdue borrowings
* View currently borrowed books

---

## 🗄️ Database Tables

### 📖 books

Stores book information:

* title
* author
* pages
* category
* quantity
* availability

### 👤 members

Stores member information:

* name
* email
* active status

### 🔄 borrowings

Tracks borrowing operations:

* member_id
* book_id
* borrow_date
* return_date
* actual_return_date

---

## 📊 Key Queries

* Borrowing Details → shows full borrowing info
* Currently Borrowed Books → shows books not yet returned
* Most Active Member → member with highest borrow count
* Most Borrowed Book → most borrowed book
* Overdue Borrowings → books not returned on time

---

## ⚙️ How to Run

1. Run `schema.sql` to create database and tables
2. Run `seed.sql` to insert sample data
3. Run `queries.sql` to test queries

---

## 🧠 Technologies Used

* MySQL

---

## 👨‍💻 Author

Your Name
ahmad-dev77