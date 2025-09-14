USE library_DB;

-- ========================
-- Users
-- ========================
INSERT INTO Users (first_name, last_name, email, phone) VALUES
('Ali', 'Hassan', 'ali.hassan@email.com', '+966500000001'),
('Sara', 'Mohammed', 'sara.mohammed@email.com', '+966500000002'),
('Omar', 'Yousef', 'omar.yousef@email.com', '+966500000003'),
('Laila', 'Ahmad', 'laila.ahmad@email.com', '+966500000004'),
('Khalid', 'Ibrahim', 'khalid.ibrahim@email.com', '+966500000005'),
('Mona', 'Fahad', 'mona.fahad@email.com', '+966500000006'),
('Huda', 'Ali', 'huda.ali@email.com', '+966500000007'),
('Yasir', 'Salem', 'yasir.salem@email.com', '+966500000008'),
('Fatima', 'Nasser', 'fatima.nasser@email.com', '+966500000009'),
('Tariq', 'Othman', 'tariq.othman@email.com', '+966500000010');

-- ========================
-- Authors
-- ========================
INSERT INTO authers (first_name, last_name) VALUES
('George', 'Orwell'),
('Jane', 'Austen'),
('Mark', 'Twain'),
('Agatha', 'Christie'),
('J.K.', 'Rowling'),
('Ernest', 'Hemingway');

-- ========================
-- Publishers
-- ========================
INSERT INTO publisher (name) VALUES
('Penguin Random House'),
('Oxford Press'),
('HarperCollins'),
('Bloomsbury Publishing'),
('Vintage Books');

-- ========================
-- Books
-- ========================
INSERT INTO books (title, price, number_of_copy, auther_id, publisher_id) VALUES
('1984', 45.50, 10, 1, 1),
('Pride and Prejudice', 60.00, 5, 2, 2),
('Adventures of Huckleberry Finn', 50.25, 8, 3, 3),
('Murder on the Orient Express', 55.75, 7, 4, 1),
('Harry Potter and the Philosopher''s Stone', 120.00, 12, 5, 4),
('The Old Man and the Sea', 40.00, 6, 6, 5),
('Animal Farm', 35.00, 15, 1, 1),
('Emma', 58.00, 4, 2, 2),
('The Mysterious Affair at Styles', 42.00, 9, 4, 3),
('Harry Potter and the Chamber of Secrets', 125.00, 10, 5, 4);

-- ========================
-- Purchases
-- ========================
INSERT INTO Purshases (User_id, book_id, quantity, date) VALUES
(1, 1, 1, '2025-09-01'),
(2, 2, 2, '2025-09-02'),
(3, 3, 1, '2025-09-03'),
(4, 4, 1, '2025-09-04'),
(5, 5, 1, '2025-09-05'),
(6, 6, 2, '2025-09-06'),
(7, 7, 1, '2025-09-07'),
(8, 8, 1, '2025-09-08'),
(9, 9, 3, '2025-09-09'),
(10, 10, 1, '2025-09-10'),
(1, 5, 1, '2025-09-11'),
(2, 7, 2, '2025-09-12'),
(3, 2, 1, '2025-09-12'),
(4, 10, 1, '2025-09-13'),
(5, 1, 1, '2025-09-13');

-- ========================
-- Reviews
-- ========================
INSERT INTO Reviews (User_id, book_id, out_of_5) VALUES
(1, 1, 5),
(2, 2, 4),
(3, 3, 3),
(4, 4, 5),
(5, 5, 5),
(6, 6, 4),
(7, 7, 3),
(8, 8, 4),
(9, 9, 5),
(10, 10, 5),
(1, 7, 4),
(2, 5, 5);
