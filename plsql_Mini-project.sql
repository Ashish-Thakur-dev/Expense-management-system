CREATE DATABASE ExpenseDB;
USE ExpenseDB;
CREATE TABLE Users (
    User_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Password VARCHAR(50)
);

CREATE TABLE Category (
    Category_ID INT PRIMARY KEY AUTO_INCREMENT,
    Category_Name VARCHAR(50)
);

CREATE TABLE Expense (
    Expense_ID INT PRIMARY KEY AUTO_INCREMENT,
    User_ID INT,
    Category_ID INT,
    Amount DECIMAL(10,2),
    Date DATE,
    Payment_Mode VARCHAR(20),
    Description VARCHAR(100),
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID),
    FOREIGN KEY (Category_ID) REFERENCES Category(Category_ID)
);
-- Insert users
INSERT INTO Users (Name, Email, Password) VALUES
('Ashish', 'ashish@gmail.com', 'ash123'),
('Ravi', 'ravi@gmail.com', 'ravi123');

-- Insert categories
INSERT INTO Category (Category_Name) VALUES
('Food'),
('Travel'),
('Bills'),
('Shopping');

-- Insert expenses
INSERT INTO Expense (User_ID, Category_ID, Amount, Date, Payment_Mode, Description) VALUES
(1, 1, 250.00, '2025-11-01', 'Cash', 'Lunch'),
(1, 2, 1200.00, '2025-11-02', 'UPI', 'Train Ticket'),
(2, 3, 800.00, '2025-11-02', 'Card', 'Electric Bill'),
(1, 4, 1500.00, '2025-11-03', 'UPI', 'Clothes'),
(2, 1, 300.00, '2025-11-03', 'Cash', 'Snacks');

-- Display All Data
SELECT * FROM Users;

-- Show all categories:
SELECT * FROM Category;

-- Show all expenses:
SELECT * FROM Expense;

-- Show total expenses of each user
SELECT u.Name, SUM(e.Amount) AS Total_Spent
FROM Expense e
JOIN Users u ON e.User_ID = u.User_ID
GROUP BY u.Name;

-- Show category-wise total spending
SELECT c.Category_Name, SUM(e.Amount) AS Total
FROM Expense e
JOIN Category c ON e.Category_ID = c.Category_ID
GROUP BY c.Category_Name;

-- Show all expenses made using UPI
SELECT e.Expense_ID, u.Name, e.Amount, e.Date, e.Description
FROM Expense e
JOIN Users u ON e.User_ID = u.User_ID
WHERE e.Payment_Mode = 'UPI';

-- Show total amount spent on ‘Food’
SELECT SUM(e.Amount) AS Total_Food
FROM Expense e
JOIN Category c ON e.Category_ID = c.Category_ID
WHERE c.Category_Name = 'Food';

-- Delete an expense record
DELETE FROM Expense WHERE Expense_ID = 3;



