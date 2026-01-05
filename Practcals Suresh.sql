
create database Practical

use Practical


-- PRACTICAL 1 ) Student Records Database :-

-- Create a table for students with attributes like name,roll number,department,marks.
-- SELECT all students.
-- WHERE → students with marks > 80.
-- ORDER BY → rank students by marks.
-- GROUP BY count students in each department.

-- ANS:-

CREATE TABLE Students
(sname varchar(10),
roll_number varchar(50) primary key,
department varchar(15),
marks int)


INSERT INTO Students VALUES 
('Suresh',28,'IT',90),
('Rudra',21,'Data Science',87),
('Jay',38,'Marketing',60),
('Sujal',15,'Data Analysis',77),
('Dharmesh',8,'Accounting',69),
('Savan',23,'IT',95),
('Harshil',16,'Marketing',79);


-- Query 1 ) SELECT all students.


select * from Students


-- Query 2 ) students with marks > 80.


select * from Students
where marks > 80


-- Query 3 ) rank students by marks.


select * from Students
order by marks DESC


-- Query 4 ) GROUP BY count students in each department.


select department,COUNT(*) [Total Students] from Students
group by department





-- PRACTICAL 2 ) Library Management Database :-

-- Tables: Books, Authors, Borrowers.
-- Find books borrowed by a student (INNER JOIN).
-- Use LIKE with % to search books by title keyword.
-- OUTER JOIN books never borrowed.

-- Ans:-

CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100),
    Country VARCHAR(50)
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(150),
    AuthorID INT,
    Genre VARCHAR(50),
    YearPublished INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

CREATE TABLE Borrowers (
    BorrowerID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    BookID INT,
    BorrowDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Authors
INSERT INTO Authors VALUES
(1, 'J.K. Rowling', 'UK'),
(2, 'George Orwell', 'UK'),
(3, 'Agatha Christie', 'UK'),
(4, 'R.K. Narayan', 'India'),
(5, 'Mark Twain', 'USA');

-- Books
INSERT INTO Books VALUES
(101, 'Harry Potter and the Sorcerer''s Stone', 1, 'Fantasy', 1997),
(102, 'Harry Potter and the Chamber of Secrets', 1, 'Fantasy', 1998),
(103, '1984', 2, 'Dystopian', 1949),
(104, 'Animal Farm', 2, 'Political Satire', 1945),
(105, 'Murder on the Orient Express', 3, 'Mystery', 1934),
(106, 'Malgudi Days', 4, 'Fiction', 1943),
(107, 'Adventures of Tom Sawyer', 5, 'Adventure', 1876);

-- Borrowers
INSERT INTO Borrowers VALUES
(1, 'Rahul Sharma', 101, '2025-10-01', '2025-10-15'),
(2, 'Priya Mehta', 103, '2025-10-03', '2025-10-10'),
(3, 'Amit Patel', 105, '2025-10-05', '2025-10-20'),
(4, 'Rahul Sharma', 104, '2025-10-10', '2025-10-25');



-- Query 1 ) Find books borrowed by a student (INNER JOIN).


select br.StudentName,bo.BookID,br.BorrowDate,br.ReturnDate from Books as bo
inner join Borrowers as br
on bo.BookID = br.BookID
 

-- Query 2 ) Use LIKE with % to search books by title keyword.


select * from Books
where Title like '%harry potter%';


-- Query 3 ) OUTER JOIN books never borrowed.


select * from Books as bo
left outer join Borrowers as br
on bo.BookID = br.BookID
where br.BookID is null;





-- PRACTICAL 3 ) Hospital Patient Database :-

-- Tables: Patients, Doctors, Treatments.
-- Patients assigned to a doctor (JOIN).
-- WHERE age > 60.
-- GROUP BY disease number of cases per disease.

-- ANS:-

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100),
    Specialty VARCHAR(100),
    ExperienceYears INT
);

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100),
    Age INT,
    Gender CHAR(1),
    Disease VARCHAR(100),
    DoctorID INT,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

CREATE TABLE Treatments (
    TreatmentID INT PRIMARY KEY,
    PatientID INT,
    TreatmentDate DATE,
    TreatmentType VARCHAR(100),
    Cost DECIMAL(10,2),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

-- Doctors
INSERT INTO Doctors VALUES
(1, 'Dr. Meena Kapoor', 'Cardiology', 15),
(2, 'Dr. Rajesh Verma', 'Orthopedics', 12),
(3, 'Dr. Anita Desai', 'Neurology', 10),
(4, 'Dr. Arjun Nair', 'General Medicine', 8);

-- Patients
INSERT INTO Patients VALUES
(101, 'Ramesh Sharma', 65, 'M', 'Hypertension', 1),
(102, 'Sita Patel', 72, 'F', 'Arthritis', 2),
(103, 'Amit Deshmukh', 45, 'M', 'Migraine', 3),
(104, 'Kiran Joshi', 59, 'F', 'Diabetes', 4),
(105, 'Lata Mehra', 83, 'F', 'Hypertension', 1),
(106, 'Sanjay Singh', 68, 'M', 'Arthritis', 2),
(107, 'Priya Nair', 34, 'F', 'Anxiety', 3);

-- Treatments
INSERT INTO Treatments VALUES
(201, 101, '2025-09-01', 'Blood Pressure Control', 1500.00),
(202, 102, '2025-09-03', 'Joint Pain Therapy', 2000.00),
(203, 103, '2025-09-05', 'Migraine Medication', 1200.00),
(204, 105, '2025-09-07', 'Cardiac Monitoring', 2500.00),
(205, 106, '2025-09-09', 'Physiotherapy', 1800.00);



-- Query 1 ) Patients assigned to a doctor (JOIN).


select p.PatientID,p.PatientName,d.DoctorName,d.Specialty from Doctors as d
inner join Patients as p
on d.DoctorID = p.DoctorID
 

-- Query 2 ) WHERE age > 60.


select * from Patients
where Age > 60


-- Query 3 ) GROUP BY disease number of cases per disease.


select Disease,COUNT(*) as [Number Of Cases]  from Patients
group by Disease
order by [Number Of Cases] DESC





-- PRACTICAL 4 ) Online Movie Database :

-- Tables: Movies, Actors, Directors.
-- Movies by a director (WHERE).
-- LIKE find movies with 'Love' in title.
-- GROUP BY genre count of movies per genre.

-- Ans:-


-- Create Tables
CREATE TABLE Directors (
    DirectorID INT PRIMARY KEY,
    DirectorName VARCHAR(100),
    Country VARCHAR(50)
);

CREATE TABLE Actors (
    ActorID INT PRIMARY KEY,
    ActorName VARCHAR(100),
    Age INT,
    Gender VARCHAR(10)
);

CREATE TABLE Movies (
    MovieID INT PRIMARY KEY,
    Title VARCHAR(150),
    Genre VARCHAR(50),
    ReleaseYear INT,
    DirectorID INT,
    ActorID INT,
    FOREIGN KEY (DirectorID) REFERENCES Directors(DirectorID),
    FOREIGN KEY (ActorID) REFERENCES Actors(ActorID)
);


INSERT INTO Directors VALUES
(1, 'Christopher Nolan', 'UK'),
(2, 'Sanjay Leela Bhansali', 'India'),
(3, 'James Cameron', 'Canada'),
(4, 'Karan Johar', 'India'),
(5, 'Steven Spielberg', 'USA');

INSERT INTO Actors VALUES
(1, 'Leonardo DiCaprio', 49, 'Male'),
(2, 'Deepika Padukone', 38, 'Female'),
(3, 'Ranbir Kapoor', 41, 'Male'),
(4, 'Kate Winslet', 49, 'Female'),
(5, 'Shah Rukh Khan', 59, 'Male');

INSERT INTO Movies VALUES
(1, 'Inception', 'Sci-Fi', 2010, 1, 1),
(2, 'Titanic', 'Romance', 1997, 3, 4),
(3, 'Padmaavat', 'Historical', 2018, 2, 2),
(4, 'Ae Dil Hai Mushkil', 'Romance', 2016, 4, 3),
(5, 'Love Aaj Kal', 'Romance', 2009, 4, 2),
(6, 'Jurassic Park', 'Adventure', 1993, 5, 1),
(7, 'Interstellar', 'Sci-Fi', 2014, 1, 1),
(8, 'Love Story 2050', 'Sci-Fi', 2008, 2, 3),
(9, 'Catch Me If You Can', 'Biography', 2002, 5, 1),
(10, 'Kuch Kuch Hota Hai', 'Romance', 1998, 4, 5);



-- Query 1 ) Movies by a director (WHERE).


select m.MovieID,m.Title,d.DirectorID,d.DirectorName from Movies m
inner join Directors d
on m.DirectorID = d.DirectorID
where DirectorName = 'James Cameron'


-- Query 2 ) LIKE find movies with 'Love' in title.


select * from Movies
where Title like '%love%'


-- Query 3 ) GROUP BY genre count of movies per genre.


select Genre,COUNT(*) [Total Movies] from Movies
group by Genre
order by [Total Movies] DESC





-- PRACTICAL 5 ) E-commerce Database :-

-- Tables: Customers, Orders, Products.
-- WHERE orders above $500.
-- INNER JOIN → orders with customer details.
-- RIGHT JOIN products never ordered.
-- GROUP BY → sales by product category.


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50)
);


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    OrderDate DATE,
    Quantity INT,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'alice@example.com', 'New York'),
(2, 'Bob Smith', 'bob@example.com', 'Los Angeles'),
(3, 'Charlie Brown', 'charlie@example.com', 'Chicago'),
(4, 'Diana Prince', 'diana@example.com', 'Houston'),
(5, 'Ethan Hunt', 'ethan@example.com', 'Miami');


INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 800.00),
(102, 'Headphones', 'Electronics', 150.00),
(103, 'Office Chair', 'Furniture', 200.00),
(104, 'Coffee Maker', 'Appliances', 120.00),
(105, 'Smartphone', 'Electronics', 700.00),
(106, 'Bookshelf', 'Furniture', 180.00);


INSERT INTO Orders VALUES
(1001, 1, 101, '2025-11-01', 1, 800.00),
(1002, 2, 102, '2025-11-02', 2, 300.00),
(1003, 1, 103, '2025-11-03', 1, 200.00),
(1004, 3, 105, '2025-11-04', 1, 700.00),
(1005, 4, 104, '2025-11-05', 3, 360.00);

-- Ans:-

-- Query 1 ) WHERE orders above $500.


select * from Orders o
inner join Products p
on o.ProductID = p.ProductID
where p.Price > 500


-- Query 2 ) INNER JOIN → orders with customer details.


select o.OrderID,c.CustomerID,c.CustomerName,c.City from Orders o
inner join Customers c
on o.CustomerID = c.CustomerID


-- Query 3 ) RIGHT JOIN products never ordered.


select * from Orders o
right join Products p
on o.ProductID = p.ProductID
where OrderID is null


-- Query 4 ) GROUP BY → sales by product category.


select p.Category,SUM(o.TotalAmount) [Total Sales] from Products p
inner join Orders o
on p.ProductID = o.ProductID
group by p.Category
order by [Total Sales] DESC





-- PRACTICAL 6 ) Employee Payroll Database :-

-- Tables: Employees, Departments, Salaries.
-- WHERE salary > 50,000.
-- INNER JOIN → employees with their department.
-- GROUP BY department average salary.
-- Handle duplicates same employee in multiple salary records.


CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100)
);


CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    Gender CHAR(1),
    DeptID INT,
    HireDate DATE,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);


CREATE TABLE Salaries (
    SalaryID INT PRIMARY KEY,
    EmpID INT,
    Salary DECIMAL(10,2),
    PayDate DATE,
    FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);


INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Sales');


INSERT INTO Employees VALUES
(101, 'Alice Johnson', 'F', 3, '2020-05-15'),
(102, 'Bob Smith', 'M', 2, '2019-03-10'),
(103, 'Charlie Brown', 'M', 1, '2021-07-12'),
(104, 'Diana Prince', 'F', 4, '2018-02-01'),
(105, 'Ethan Hunt', 'M', 3, '2017-11-25');


INSERT INTO Salaries VALUES
(1001, 101, 60000.00, '2025-01-01'),
(1002, 101, 62000.00, '2025-06-01'),
(1003, 102, 48000.00, '2025-01-01'),
(1004, 103, 52000.00, '2025-01-01'),
(1005, 104, 75000.00, '2025-01-01'),
(1006, 105, 50000.00, '2025-01-01'),
(1007, 105, 52000.00, '2025-06-01');

-- Ans:-

-- Query 1 ) WHERE salary > 50,000.


select * from Salaries
where Salary > 50000


-- Query 2 ) INNER JOIN → employees with their department.


select e.EmpID,e.EmpName,d.DeptID,d.DeptName from Employees e
inner join Departments d
on e.DeptID = d.DeptID


-- Query 3 ) GROUP BY department average salary. Handle duplicates same employee in multiple salary records.


select d.DeptName,AVG(latest.Salary) [Average Salary] from Departments d
inner join Employees e
on d.DeptID = e.DeptID

inner join (
select distinct * from Salaries s
) as latest
on e.EmpID = latest.EmpID

group by d.DeptName



-- PRACTICAL 7 ) College Admission Database :-

-- Tables: Applicants, Courses, Admissions.
-- WHERE cutoff marks > 90.
-- JOIN → applicants admitted to course.
-- ORDER BY → sort by rank.


CREATE TABLE Applicants (
    ApplicantID INT PRIMARY KEY,
    ApplicantName VARCHAR(100),
    Gender CHAR(1),
    Marks DECIMAL(5,2),
    Rank INT
);


CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Department VARCHAR(50),
    CutoffMarks DECIMAL(5,2)
);


CREATE TABLE Admissions (
    AdmissionID INT PRIMARY KEY,
    ApplicantID INT,
    CourseID INT,
    AdmissionDate DATE,
    FOREIGN KEY (ApplicantID) REFERENCES Applicants(ApplicantID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Applicants VALUES
(1, 'Alice Johnson', 'F', 95.50, 2),
(2, 'Bob Smith', 'M', 88.00, 5),
(3, 'Charlie Brown', 'M', 91.00, 3),
(4, 'Diana Prince', 'F', 97.20, 1),
(5, 'Ethan Hunt', 'M', 85.50, 6),
(6, 'Fiona Davis', 'F', 90.50, 4);


INSERT INTO Courses VALUES
(101, 'Computer Science', 'Engineering', 90.00),
(102, 'Mechanical Engineering', 'Engineering', 85.00),
(103, 'BBA', 'Management', 80.00),
(104, 'Psychology', 'Arts', 88.00),
(105, 'Data Science', 'Engineering', 92.00);


INSERT INTO Admissions VALUES
(1001, 1, 105, '2025-06-10'),
(1002, 3, 101, '2025-06-11'),
(1003, 4, 105, '2025-06-09'),
(1004, 6, 101, '2025-06-12');

-- Ans:-

-- Query 1 ) WHERE cutoff marks > 90.


select * from Courses 
where CutoffMarks > 90


-- Query 2 ) JOIN → applicants admitted to course.


select * from Applicants a
inner join Admissions ad
on a.ApplicantID = ad.ApplicantID

inner join Courses c
on ad.CourseID = c.CourseID


-- Query 3 ) ORDER BY → sort by rank.


select * from Applicants
order by Rank 





-- PRACTICAL 8 ) Food Delivery Database :-

-- Tables: Customers, Restaurants, Orders, Menu.
-- WHERE → filter orders by location.
-- JOIN → orders with restaurant details.
-- GROUP BY number of orders per restaurant.


CREATE TABLE Customers1 (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Phone VARCHAR(15)
);


CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(100),
    Location VARCHAR(50),
    CuisineType VARCHAR(50)
);

CREATE TABLE Menu (
    MenuID INT PRIMARY KEY,
    RestaurantID INT,
    ItemName VARCHAR(100),
    Price DECIMAL(10,2),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE Orders1 (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    MenuID INT,
    OrderDate DATE,
    Quantity INT,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers1(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID),
    FOREIGN KEY (MenuID) REFERENCES Menu(MenuID)
);

INSERT INTO Customers1 VALUES
(1, 'Alice Johnson', 'New York', '9876543210'),
(2, 'Bob Smith', 'Los Angeles', '9123456780'),
(3, 'Charlie Brown', 'New York', '9988776655'),
(4, 'Diana Prince', 'Chicago', '9765432109'),
(5, 'Ethan Hunt', 'Los Angeles', '9345678901');


INSERT INTO Restaurants VALUES
(101, 'Pizza Palace', 'New York', 'Italian'),
(102, 'Burger Hub', 'Los Angeles', 'American'),
(103, 'Sushi World', 'Chicago', 'Japanese'),
(104, 'Taco Town', 'Los Angeles', 'Mexican'),
(105, 'Curry House', 'New York', 'Indian');

INSERT INTO Menu VALUES
(1001, 101, 'Pepperoni Pizza', 15.00),
(1002, 101, 'Veggie Pizza', 12.00),
(1003, 102, 'Cheese Burger', 10.00),
(1004, 104, 'Chicken Taco', 8.00),
(1005, 105, 'Butter Chicken', 14.00),
(1006, 103, 'Salmon Sushi', 18.00);

INSERT INTO Orders1 VALUES
(5001, 1, 101, 1001, '2025-11-01', 2, 30.00),
(5002, 2, 102, 1003, '2025-11-02', 1, 10.00),
(5003, 3, 105, 1005, '2025-11-03', 2, 28.00),
(5004, 4, 103, 1006, '2025-11-04', 1, 18.00),
(5005, 5, 104, 1004, '2025-11-05', 3, 24.00),
(5006, 1, 105, 1005, '2025-11-06', 1, 14.00);


-- Ans:-

-- Query 1 ) WHERE → filter orders by location.


select o.OrderID,o.OrderDate,o.Quantity,o.TotalAmount,r.Location from Orders1 o
inner join Restaurants r
on o.RestaurantID = r.RestaurantID
where r.Location = 'New York'


-- Query 2 ) JOIN → orders with restaurant details.


select o.OrderID,o.OrderDate,o.Quantity,o.TotalAmount,o.RestaurantID,r.RestaurantName,r.CuisineType,m.MenuID,m.ItemName,m.Price from Orders1 o
inner join Restaurants r
on o.RestaurantID = r.RestaurantID

inner join Customers1 c
on c.CustomerID = o.CustomerID

inner join Menu m
on o.MenuID = m.MenuID


-- Query 3 ) GROUP BY number of orders per restaurant.


select r.RestaurantName,COUNT(o.OrderID) [Total Order] from Orders1 o
inner join Restaurants r
on o.RestaurantID = r.RestaurantID
group by r.RestaurantName
order by [Total Order] DESC





-- PRACTICAL 9 ) Travel Booking Database :-

-- Tables: Customers, Flights/Trains, Tickets.
-- WHERE → filter trips in future.
-- ORDER BY departure time.
-- JOIN customers with tickets.
-- Count total bookings per flight.

CREATE TABLE Customers2 (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Gender CHAR(1),
    City VARCHAR(50),
    Phone VARCHAR(15)
);


CREATE TABLE Flights (
    FlightID INT PRIMARY KEY,
    FlightName VARCHAR(100),
    Source VARCHAR(50),
    Destination VARCHAR(50),
    DepartureTime DATETIME,
    ArrivalTime DATETIME,
    Fare DECIMAL(10,2)
);


CREATE TABLE Tickets (
    TicketID INT PRIMARY KEY,
    CustomerID INT,
    FlightID INT,
    BookingDate DATE,
    TravelDate DATE,
    SeatNo VARCHAR(10),
    FOREIGN KEY (CustomerID) REFERENCES Customers2(CustomerID),
    FOREIGN KEY (FlightID) REFERENCES Flights(FlightID)
);


INSERT INTO Customers2 VALUES
(1, 'Alice Johnson', 'F', 'New York', '9876543210'),
(2, 'Bob Smith', 'M', 'Los Angeles', '9123456780'),
(3, 'Charlie Brown', 'M', 'Chicago', '9988776655'),
(4, 'Diana Prince', 'F', 'Houston', '9765432109'),
(5, 'Ethan Hunt', 'M', 'Miami', '9345678901');


INSERT INTO Flights VALUES
(101, 'Air India AI202', 'New York', 'London', '2025-11-15 09:00:00', '2025-11-15 20:00:00', 750.00),
(102, 'Delta DL450', 'Los Angeles', 'Tokyo', '2025-11-18 12:00:00', '2025-11-19 06:00:00', 900.00),
(103, 'United UA300', 'Chicago', 'Paris', '2025-11-12 15:00:00', '2025-11-13 05:00:00', 820.00),
(104, 'Emirates EK500', 'Houston', 'Dubai', '2025-11-10 08:00:00', '2025-11-10 20:30:00', 950.00),
(105, 'American AA101', 'Miami', 'New York', '2025-11-20 07:30:00', '2025-11-20 10:30:00', 250.00);


INSERT INTO Tickets VALUES
(5001, 1, 101, '2025-11-01', '2025-11-15', '12A'),
(5002, 2, 102, '2025-11-05', '2025-11-18', '8B'),
(5003, 3, 103, '2025-11-07', '2025-11-12', '6C'),
(5004, 4, 104, '2025-11-03', '2025-11-10', '10D'),
(5005, 5, 105, '2025-11-08', '2025-11-20', '5A');

-- Ans:-

-- Query 1 ) WHERE → filter trips in future.


select * from Tickets t
inner join Customers2 c
on t.CustomerID = c.CustomerID

inner join Flights f
on t.FlightID = f.FlightID
where t.TravelDate > '2025-11-15'


-- Query 2 ) ORDER BY departure time.


select * from Tickets t
inner join Flights f
on t.FlightID = f.FlightID
order by f.DepartureTime



-- Query 3 ) JOIN customers with tickets.


select * from Tickets t
inner join Customers2 c
on t.CustomerID = c.CustomerID


-- Query 4 ) Count total bookings per flight.


select f.FlightName,COUNT(TicketID) [Total Booking] from Tickets t

inner join Flights f
on t.FlightID = f.FlightID
group by f.FlightName
order by [Total Booking] DESC






-- PRACTICAL 10 ) Inventory Management Database :-

-- Tables: Products, Suppliers, Purchases.
-- WHERE stock < 10.
-- JOIN supplier with product details.
-- GROUP BY stock per supplier.
-- Find total purchase cost per supplier.

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100),
    City VARCHAR(50),
    ContactNo VARCHAR(15)
);


CREATE TABLE Products1 (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    SupplierID INT,
    Stock INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);


CREATE TABLE Purchases (
    PurchaseID INT PRIMARY KEY,
    ProductID INT,
    SupplierID INT,
    PurchaseDate DATE,
    Quantity INT,
    TotalCost DECIMAL(10,2),
    FOREIGN KEY (ProductID) REFERENCES Products1(ProductID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);


INSERT INTO Suppliers VALUES
(1, 'Alpha Distributors', 'New York', '9876543210'),
(2, 'Beta Traders', 'Los Angeles', '9123456780'),
(3, 'Gamma Supplies', 'Chicago', '9988776655'),
(4, 'Delta Wholesale', 'Houston', '9765432109');


INSERT INTO Products1 VALUES
(101, 'Laptop', 'Electronics', 1, 8, 800.00),
(102, 'Mouse', 'Electronics', 1, 25, 15.00),
(103, 'Office Chair', 'Furniture', 3, 6, 120.00),
(104, 'Desk Lamp', 'Home Decor', 2, 9, 40.00),
(105, 'Notebook', 'Stationery', 4, 50, 5.00),
(106, 'Printer', 'Electronics', 2, 4, 150.00),
(107, 'Whiteboard', 'Office Supplies', 3, 12, 60.00);


INSERT INTO Purchases VALUES
(5001, 101, 1, '2025-10-20', 5, 4000.00),
(5002, 102, 1, '2025-10-25', 20, 300.00),
(5003, 103, 3, '2025-10-22', 10, 1200.00),
(5004, 104, 2, '2025-10-28', 8, 320.00),
(5005, 105, 4, '2025-10-29', 30, 150.00),
(5006, 106, 2, '2025-11-01', 5, 750.00);

-- Ans:-

-- Query 1 ) WHERE stock < 10.


select * from Products1
where Stock < 10


-- Query 2 ) JOIN supplier with product details.


select * from Products1 p
inner join Suppliers s
on p.SupplierID = s.SupplierID


-- Query 3 ) GROUP BY stock per supplier.


select s.SupplierName,COUNT(p.Stock) [Total Stock] from Products1 p
inner join Suppliers s
on p.SupplierID = s.SupplierID
group by s.SupplierName
order by [Total Stock] DESC


-- Query 4 ) Find total purchase cost per supplier.


select s.SupplierName,SUM(p.TotalCost) [Total Purchases Cost] from Purchases p
inner join Suppliers s
on p.SupplierID = s.SupplierID
group by s.SupplierName
order by [Total Purchases Cost] DESC





-- PRACTICAL 11 ) Banking Database :-

-- Tables: Customers, Accounts, Transactions.
-- WHERE transaction_date > '2023-01-01'.
-- JOIN accounts with customer details.
-- GROUP BY → total deposits by account type.
-- Find total number of transactions per customer.

CREATE TABLE Customers3 (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Phone VARCHAR(15)
);


CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20), -- Savings, Current, etc.
    Balance DECIMAL(12,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers3(CustomerID)
);


CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionType VARCHAR(20), -- Deposit / Withdrawal
    Amount DECIMAL(10,2),
    TransactionDate DATE,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);


INSERT INTO Customers3 VALUES
(1, 'Alice Johnson', 'New York', '9876543210'),
(2, 'Bob Smith', 'Los Angeles', '9123456780'),
(3, 'Charlie Brown', 'Chicago', '9988776655'),
(4, 'Diana Prince', 'Houston', '9765432109'),
(5, 'Ethan Hunt', 'Miami', '9345678901');


INSERT INTO Accounts VALUES
(101, 1, 'Savings', 15000.00),
(102, 2, 'Current', 12000.00),
(103, 3, 'Savings', 18000.00),
(104, 4, 'Current', 25000.00),
(105, 5, 'Savings', 9000.00);


INSERT INTO Transactions VALUES
(1001, 101, 'Deposit', 5000.00, '2023-02-10'),
(1002, 101, 'Withdrawal', 2000.00, '2023-03-05'),
(1003, 102, 'Deposit', 3000.00, '2022-12-25'),
(1004, 103, 'Deposit', 4000.00, '2023-05-12'),
(1005, 104, 'Deposit', 10000.00, '2023-07-08'),
(1006, 105, 'Deposit', 2000.00, '2024-01-02'),
(1007, 105, 'Withdrawal', 1000.00, '2024-03-10');

-- Ans:-

-- Query 1 ) WHERE transaction_date > '2023-01-01'.


select * from Transactions
where TransactionDate > '2023-01-01'


-- Query 2 ) JOIN accounts with customer details.


select * from Accounts a
inner join Customers3 c
on a.CustomerID = c.CustomerID


-- Query 3 ) GROUP BY → total deposits by account type.


select a.AccountType,SUM(t.Amount) [Total Amount] from Accounts a
inner join Transactions t
on a.AccountID = t.AccountID

where t.TransactionType = 'deposit'
group by a.AccountType


-- Query 4 ) Find total number of transactions per customer.


select c.CustomerName,COUNT(t.TransactionID) [Total Transaction] from Customers3 c
inner join Accounts a
on c.CustomerID  = a.CustomerID

inner join Transactions t
on a.AccountID = t.AccountID
group by c.CustomerName
order by [Total Transaction] DESC







-- PRACTICAL 12 ) Music Database :-

-- Tables: Songs, Artists, Albums.
-- WHERE genre = 'Pop'.
-- LIKE → find artists starting with 'A'.
-- JOIN songs with artist details.
-- GROUP BY album number of songs per album.
-- Total duration of all songs per artist.

CREATE TABLE Artists (
    ArtistID INT PRIMARY KEY,
    ArtistName VARCHAR(100),
    Country VARCHAR(50)
);


CREATE TABLE Albums (
    AlbumID INT PRIMARY KEY,
    AlbumName VARCHAR(100),
    ReleaseYear INT,
    Genre VARCHAR(50)
);


CREATE TABLE Songs (
    SongID INT PRIMARY KEY,
    SongTitle VARCHAR(100),
    Duration DECIMAL(5,2),     -- duration in minutes
    ArtistID INT,
    AlbumID INT,
    FOREIGN KEY (ArtistID) REFERENCES Artists(ArtistID),
    FOREIGN KEY (AlbumID) REFERENCES Albums(AlbumID)
);


INSERT INTO Artists VALUES
(1, 'Ariana Grande', 'USA'),
(2, 'Bruno Mars', 'USA'),
(3, 'Adele', 'UK'),
(4, 'Coldplay', 'UK'),
(5, 'Taylor Swift', 'USA');


INSERT INTO Albums VALUES
(101, 'Sweetener', 2018, 'Pop'),
(102, '24K Magic', 2016, 'Funk'),
(103, '25', 2015, 'Pop'),
(104, 'Parachutes', 2000, 'Rock'),
(105, '1989', 2014, 'Pop');


INSERT INTO Songs VALUES
(1001, 'No Tears Left to Cry', 3.26, 1, 101),
(1002, 'God is a Woman', 3.18, 1, 101),
(1003, '24K Magic', 3.46, 2, 102),
(1004, 'When I Was Your Man', 3.33, 2, 102),
(1005, 'Hello', 4.55, 3, 103),
(1006, 'Someone Like You', 4.45, 3, 103),
(1007, 'Yellow', 4.29, 4, 104),
(1008, 'Fix You', 4.55, 4, 104),
(1009, 'Blank Space', 3.51, 5, 105),
(1010, 'Shake It Off', 3.39, 5, 105);

-- Ans:-

-- Query 1 ) WHERE genre = 'Pop'.


select * from Albums
where Genre = 'pop'


-- Query 2 ) LIKE → find artists starting with 'A'.


select * from Artists
where ArtistName like 'A%'


-- Query 3 ) GROUP BY album number of songs per album.


select a.AlbumName,COUNT(s.SongID) [Total Songs] from Albums a
inner join Songs s
on a.AlbumID = s.AlbumID
group by a.AlbumName
order by [Total Songs] DESC


-- Query 4 ) Total duration of all songs per artist.


select a.ArtistName,SUM(s.Duration) [Total Duration] from Artists a
inner join Songs s
on a.ArtistID = s.ArtistID
group by a.ArtistName
order by [Total Duration] DESC






-- PRACTICAL 13 ) Online Learning Database :-

-- Tables: Students, Courses, Enrollments.
-- WHERE → students in a specific course.
-- INNER JOIN student-course mapping.
-- LEFT JOIN → students without enrollment.
-- GROUP BY → total enrollments per course.
-- Find how many students enrolled from each city.

CREATE TABLE Students1 (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50)
);


CREATE TABLE Courses1 (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DurationMonths INT,
    Instructor VARCHAR(100)
);


CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students1(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses1(CourseID)
);


INSERT INTO Students1 VALUES
(1, 'Alice Johnson', 'alice@example.com', 'New York'),
(2, 'Bob Smith', 'bob@example.com', 'Los Angeles'),
(3, 'Charlie Brown', 'charlie@example.com', 'Chicago'),
(4, 'Diana Prince', 'diana@example.com', 'Houston'),
(5, 'Ethan Hunt', 'ethan@example.com', 'Miami'),
(6, 'Fiona Adams', 'fiona@example.com', 'Seattle');


INSERT INTO Courses1 VALUES
(101, 'Python Programming', 3, 'Dr. John Doe'),
(102, 'Data Science Fundamentals', 4, 'Dr. Sarah Lee'),
(103, 'Web Development', 5, 'Mr. David Clark'),
(104, 'Machine Learning', 6, 'Dr. Anna Kim');


INSERT INTO Enrollments VALUES
(1001, 1, 101, '2024-02-15'),
(1002, 2, 101, '2024-02-20'),
(1003, 3, 102, '2024-03-05'),
(1004, 4, 103, '2024-03-10'),
(1005, 1, 104, '2024-04-01'),
(1006, 5, 103, '2024-04-05');

-- Ans:-

-- Query 1 ) WHERE → students in a specific course.


select * from Students1 s
inner join Enrollments e
on s.StudentID = e.StudentID

inner join Courses1 c
on e.CourseID = c.CourseID
where c.CourseName = 'Python Programming'


-- Query 2 ) INNER JOIN student-course mapping.


select * from Students1 s
inner join Enrollments e
on s.StudentID = e.StudentID

inner join Courses1 c
on e.CourseID = c.CourseID
order by  s.StudentName


-- Query 3 ) LEFT JOIN → students without enrollment.


select * from Students1 s
left join Enrollments e
on s.StudentID = e.StudentID
where e.EnrollmentID is null


-- Query 4 ) GROUP BY → total enrollments per course.


select c.CourseName,COUNT(e.EnrollmentID) [Total Enrollment] from Enrollments e
inner join Courses1 c
on e.CourseID = c.CourseID
group by c.CourseName
order by [Total Enrollment] DESC


-- Query 5 ) Find how many students enrolled from each city.


select s.City,COUNT(e.EnrollmentID) [Total Enrollment] from Students1 s
inner join Enrollments e
on s.StudentID = e.StudentID
group by s.City
order by [Total Enrollment] DESC






-- PRACTICAL 14 ) Hotel Reservation Database :-

-- Tables: Guests, Rooms, Bookings.
-- WHERE room_type = 'Deluxe'.
-- ORDER BY price.
-- JOIN → guests with bookings.
-- OUTER JOIN→ rooms not booked.
-- Count number of bookings by room type.

CREATE TABLE Guests (
    GuestID INT PRIMARY KEY,
    GuestName VARCHAR(100),
    City VARCHAR(50),
    Phone VARCHAR(15)
);


CREATE TABLE Rooms (
    RoomID INT PRIMARY KEY,
    RoomType VARCHAR(50),
    PricePerNight DECIMAL(10,2),
    AvailabilityStatus VARCHAR(20) -- Available / Booked
);


CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    GuestID INT,
    RoomID INT,
    CheckInDate DATE,
    CheckOutDate DATE,
    FOREIGN KEY (GuestID) REFERENCES Guests(GuestID),
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID)
);

INSERT INTO Guests VALUES
(1, 'Alice Johnson', 'New York', '9876543210'),
(2, 'Bob Smith', 'Los Angeles', '9123456780'),
(3, 'Charlie Brown', 'Chicago', '9988776655'),
(4, 'Diana Prince', 'Houston', '9765432109'),
(5, 'Ethan Hunt', 'Miami', '9345678901');


INSERT INTO Rooms VALUES
(101, 'Deluxe', 250.00, 'Booked'),
(102, 'Standard', 150.00, 'Available'),
(103, 'Suite', 400.00, 'Booked'),
(104, 'Deluxe', 275.00, 'Available'),
(105, 'Standard', 160.00, 'Booked');


INSERT INTO Bookings VALUES
(1001, 1, 101, '2024-04-15', '2024-04-18'),
(1002, 2, 103, '2024-05-10', '2024-05-12'),
(1003, 5, 105, '2024-06-01', '2024-06-03');


-- Ans:-

-- Query 1 ) WHERE room_type = 'Deluxe'.


select * from Rooms
where RoomType = 'Deluxe'


-- Query 2 ) ORDER BY price.


select * from Rooms
order by PricePerNight DESC


-- Query 3 ) JOIN → guests with bookings.


select * from Guests g
inner join Bookings b
on g.GuestID = b.GuestID


-- Query 4 ) OUTER JOIN→ rooms not booked.


select * from Rooms r
left join Bookings b
on r.RoomID = b.RoomID
where b.BookingID is null


-- Query 5 ) Count number of bookings by room type.


select r.RoomType,COUNT(b.BookingID) [Total Booking] from Rooms r
inner join Bookings b
on r.RoomID = b.RoomID
group by r.RoomType
order by [Total Booking] DESC






-- PRACTICAL 15 ) Sports Tournament Database :-

-- Tables: Players, Teams, Matches, Scores.
-- WHERE → matches played by a specific team.
-- JOIN → players with team details.
-- GROUP BY → total goals by each player.
-- Handle duplicates in scores.
-- Total goals per team.

CREATE TABLE Teams (
    TeamID INT PRIMARY KEY,
    TeamName VARCHAR(100),
    CoachName VARCHAR(100),
    City VARCHAR(50)
);


CREATE TABLE Players (
    PlayerID INT PRIMARY KEY,
    PlayerName VARCHAR(100),
    Age INT,
    Position VARCHAR(50),
    TeamID INT,
    FOREIGN KEY (TeamID) REFERENCES Teams(TeamID)
);


CREATE TABLE Matches (
    MatchID INT PRIMARY KEY,
    MatchDate DATE,
    Location VARCHAR(50),
    Team1ID INT,
    Team2ID INT,
    FOREIGN KEY (Team1ID) REFERENCES Teams(TeamID),
    FOREIGN KEY (Team2ID) REFERENCES Teams(TeamID)
);


CREATE TABLE Scores (
    ScoreID INT PRIMARY KEY,
    MatchID INT,
    PlayerID INT,
    Goals INT,
    FOREIGN KEY (MatchID) REFERENCES Matches(MatchID),
    FOREIGN KEY (PlayerID) REFERENCES Players(PlayerID)
);


INSERT INTO Teams VALUES
(1, 'Eagles', 'John Smith', 'New York'),
(2, 'Tigers', 'Sarah Lee', 'Chicago'),
(3, 'Falcons', 'David Clark', 'Los Angeles'),
(4, 'Wolves', 'Anna Kim', 'Houston');


INSERT INTO Players VALUES
(101, 'Alex Johnson', 25, 'Forward', 1),
(102, 'Brian Davis', 27, 'Midfielder', 1),
(103, 'Chris Brown', 24, 'Forward', 2),
(104, 'Daniel Green', 26, 'Goalkeeper', 2),
(105, 'Ethan White', 28, 'Defender', 3),
(106, 'Frank Harris', 23, 'Forward', 3),
(107, 'George King', 29, 'Midfielder', 4),
(108, 'Henry Scott', 25, 'Forward', 4);


INSERT INTO Matches VALUES
(201, '2024-04-12', 'New York Stadium', 1, 2),
(202, '2024-04-20', 'Chicago Arena', 2, 3),
(203, '2024-05-05', 'LA Field', 3, 4),
(204, '2024-05-15', 'Houston Dome', 1, 4);


INSERT INTO Scores VALUES
(301, 201, 101, 2),  -- Alex Johnson scored 2 goals
(302, 201, 102, 1),  -- Brian Davis scored 1
(303, 202, 103, 1),  -- Chris Brown scored 1
(304, 203, 106, 2),  -- Frank Harris scored 2
(305, 204, 108, 1),  -- Henry Scott scored 1
(306, 204, 101, 1),  -- Alex Johnson scored 1
(307, 201, 101, 2);  -- Duplicate score entry for Alex Johnson

-- Ans:-

-- Query 1 ) matches played by a specific team.


select * from Matches m
inner join Teams t1
on m.Team1ID = t1.TeamID

inner join Teams t2
on m.Team2ID = t2.TeamID
where t1.TeamName = 'Eagles' or t2.TeamName = 'Eagles'


-- Query 2 )  players with team details.


select * from Players p
inner join Teams t
on p.TeamID = t.TeamID
order by p.PlayerName,t.TeamName


-- Query 3 ) total goals by each player. Handle duplicates in scores.


select p.PlayerName,SUM(distinct s.Goals) [Total Goals]  from Players p
inner join Scores s
on p.PlayerID = s.PlayerID
group by p.PlayerName
order by [Total Goals] DESC


-- Query 4 )  Total goals per team.


select t.TeamName,SUM(Distinct s.Goals) [Total Goals] from Teams t
inner join Players p
on t.TeamID = p.TeamID

inner join Scores s
on p.PlayerID = s.PlayerID

group by t.TeamName
order by [Total Goals] DESC