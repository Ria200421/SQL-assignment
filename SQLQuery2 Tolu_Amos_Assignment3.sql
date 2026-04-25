CREATE DATABASE QUICKMART;
/* Creating and inserting values to the tables accordingly */
CREATE TABLE Employees (
    Employee_ID VARCHAR(10) PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10, 2),
    Hire_Date DATE
);
INSERT INTO Employees VALUES 
('0001', 'Alice peter', 'Sales', 55000.10, '2022-01-15'),
('0002', 'Bob Risky', 'cleaner', 900.99, '1999-06-20'),
('0003', 'Charlie Davis', 'Sales', 52000.50, '2023-03-10'),
('0004', 'Jeffery Epstein', 'IT', 75000.00, '2026-11-05'),
('0005', 'Charles fedrick', 'Sales', 51000.5, '2022-08-12'),
('0006', 'Billie Williams', 'Marketing', 60000.00, '2019-04-22'),
('0007', 'Ade John', 'IT', 72000.40, '2021-01-30'),
('0008', 'Albert Einstein', 'Sales', 53000.99, '2023-07-01'),
('0009', 'Raymond Ray', 'Marketing', 61000.30, '2020-05-15'),
('0010', 'Yakubu Manage', 'HR', 49000.00, '2022-12-10'),
('0011', 'Linda Joseph', 'Sales', 54000.20, '2023-02-18'),
('0012', 'David Yakubu', 'IT', 73000.00, '2021-09-25'),
('0013', 'Micheal Friday', 'Sales', 48000.00, '2020-11-05'),
('0014', 'Aishat Buhari', 'Sales', 62000.00, '2022-06-15'),
('0015', 'Kunle Adetayo', 'Sales', 55000.00, '2023-04-10');
select* from Employees
CREATE TABLE Products (
    Product_ID VARCHAR(10) PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10, 2),
   Stock_Quantity INT
);
INSERT INTO products VALUES 
('0001', 'Lenovo Laptop', 'Electronics', 1000000.00, 50),
('0002', 'LED wireless mouse', 'Electronics', 5000.00, 200),
('0003', 'Desk Chair', 'Furniture', 15000.00, 30),
('0004', 'Blender', 'Appliances', 85000.00, 45),
('0005', 'Notebook', 'Stationery', 1000, 500),
('0006', 'Smartphone', 'Electronics', 800000.00, 80),
('0007', 'Keyboard&case', 'Electronics', 12000.00, 40),
('0008', 'Disposable wet wipes', 'toiletry', 3000.00, 60),
('0009', 'Headphones', 'Electronics', 90000.00, 100),
('0010', 'Bookshelf', 'Furniture', 22000.00, 15),
('0011', 'Laptop desk', 'Furniture', 12000.00, 25),
('0012', 'Pen Set', 'Stationery', 1200.00, 300),
('0013', 'Fan', 'Electronics', 30000.00, 120),
('0014', 'Toaster', 'Appliances', 300000.00, 20),
('0015', 'Dining Table', 'Furniture', 98000.00, 10);



CREATE TABLE customers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    Age INT
);
INSERT INTO customers VALUES 
('0001', 'Isreal Marcus', 'Ikeja', 28),
('0002', 'Jane Jimmy', 'Ibeju-lekki', 34),
('0003', 'Samuel Green', 'Ikorodu', 45),
('0004', 'Sheyi Ibukunoluwa', 'Badagry', 22),
('0005', 'Micheal Frraday', 'Epe', 40),
('0006', 'Aishat Mohammadu', 'Mina', 31),
('0007', 'David Yakubu', 'Barnawa', 48),
('0008', 'Linda Joseph', 'Ikeja', 29),
('0009', 'Peter Parker', 'New York', 21),
('0010', 'Juice Sule', 'Badagry', 35),
('0011', 'Raymond Okolo', 'lekki phase1', 33),
('0012', 'Kunle Adebisi', 'Epe', 42);
select* from customers
CREATE TABLE sales (
    Sale_ID VARCHAR PRIMARY KEY,
    Product_ID VARCHAR(10) ,
    Customer_ID VARCHAR(10),
    Employee_ID VARCHAR(10),
    Quantity INT,
    Sale_Date DATE,
    FOREIGN KEY (Product_id) REFERENCES Products(Product_id),
    FOREIGN KEY (Customer_id) REFERENCES Customers(Customer_id),
    FOREIGN KEY (Employee_id) REFERENCES Employees(Employee_id)
);
DROP TABLE sales;

CREATE TABLE sales (
    Sale_ID VARCHAR(10) PRIMARY KEY,
    Product_ID VARCHAR(10),
    Customer_ID VARCHAR(10),
    Employee_ID VARCHAR(10),
    Quantity INT,
    Sale_Date DATE,
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID)
);
INSERT INTO sales VALUES 
('0001', '0001', '0001', '0001', 1, '2024-01-05'),
('0002', '0002', '0002', '0003', 20, '2024-01-06'),
('0003', '0003', '0003', '0005', 18, '2024-01-10'),
('0004', '0004', '0004', '0008', 13, '2024-01-12'),
('0005', '0005', '0005', '0013', 10, '2024-01-15'),
('0006', '0006', '0006', '0003', 13, '2024-01-18'),
('0007', '0007', '0007', '0005', 14, '2024-01-20'),
('0008', '0008', '0008', '0008', 3, '2024-01-22'),
('0009', '0009', '0009', '0015', 2, '2024-01-25'),
('0010', '0010', '0010', '0003', 10, '2024-01-28'),
('0011', '0011', '0011', '0005', 11, '2024-02-01'),
('0012', '0012', '0012', '0013', 5, '2024-02-03'),
('0013', '0013', '0001', '0001', 15, '2024-02-05'),
('0014', '0014', '0002', '0003', 8, '2024-02-08'),
('0015', '0015', '0003', '0005', 8, '2024-02-10'),
('0016', '0001', '0004', '0014', 4, '2024-02-12'),
('0017', '0006', '0005', '0001', 6, '2024-02-15'),
('0018', '0009', '0006', '0003', 2, '2024-02-18'),
('0019', '0011', '0007', '0005', 9, '2024-02-20'),
('0020', '0013', '0008', '0008', 2, '2024-02-22'); 
/
SELECT * FROM Sales;
/* data query*/

SELECT product_name, price FROM products;
SELECT DISTINCT Category FROM products;
/*data filtering*/
SELECT * FROM Products WHERE price>50 ;
SELECT * FROM Employees WHERE Department= 'sales'
SELECT * FROM Products ORDER BY Price DESC;
SELECT * FROM customers ORDER BY Age ASC;
/*aggregation and grouping*/
/* Total sales and average product price */
SELECT COUNT(*) AS total_sales_count FROM sales;
SELECT AVG(price) AS average_product_price FROM products;

/* Sales handled by each emloyee*/
SELECT employee_id, COUNT(sale_id) AS sales_count 
FROM sales 
GROUP BY employee_id;

/*Average salary per department*/
SELECT department, AVG(salary) AS avg_dept_salary 
FROM employees 
GROUP BY department;

/*Total quantity of products sold per category*/
SELECT p.category, SUM(s.quantity) AS total_quantity_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category;
