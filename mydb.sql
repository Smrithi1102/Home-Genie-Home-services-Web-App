-- Active: 1732025880007@@127.0.0.1@3308@mydb
CREATE DATABASE mydb;
USE mydb;-- Users table
CREATE TABLE Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL,
    PhoneNumber VARCHAR(15),
    Address TEXT,
    UserType ENUM('Customer', 'Provider') NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP0
);


-- Service Categories table
CREATE TABLE ServiceCategories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) UNIQUE NOT NULL,
    Description TEXT,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Services table
CREATE TABLE Services (
    ServiceID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryID INT NOT NULL,
    ServiceName VARCHAR(100) NOT NULL,
    Description TEXT,
    Price DECIMAL(10, 2),
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CategoryID) REFERENCES ServiceCategories(CategoryID) ON DELETE CASCADE
);

-- Bookings table
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    ProviderID INT NOT NULL,
    ServiceID INT NOT NULL,
    BookingDate DATE NOT NULL,
    BookingTime TIME NOT NULL,
    Status ENUM('Pending', 'Confirmed', 'Completed', 'Cancelled') DEFAULT 'Pending',
    Notes TEXT,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CustomerID) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (ProviderID) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID) ON DELETE CASCADE
);

-- Reviews table
CREATE TABLE review (
    ReviewID INT PRIMARY KEY AUTO_INCREMENT,
    Rating INT CHECK(Rating BETWEEN 1 AND 5),
    Comments TEXT
    
);

-- Example data for Service Categories
INSERT INTO ServiceCategories (CategoryName, Description)
VALUES 
    ('Salon for Men', 'Haircut, shaving, and grooming services for men'),
    ('Salon for Women', 'Haircut, styling, makeup, and grooming services for women'),
    ('AC Services', 'Cleaning, repair, and maintenance of air conditioners'),
    ('Painting', 'Interior and exterior house painting'),
    ('General Repairs', 'Plumbing, electrical, and other small household repairs');

-- Example data for Services
INSERT INTO Services (CategoryID, ServiceName, Description, Price)
VALUES
    (1, 'Haircut', 'Basic haircut for men', 10.00),
    (1, 'Shaving', 'Shaving and beard grooming', 8.00),
    (2, 'Haircut and Styling', 'Haircut and hairstyling for women', 20.00),
    (3, 'AC Cleaning', 'Deep cleaning of AC units', 25.00),
    (4, 'Wall Painting', 'Painting of interior walls', 50.00),
    (5, 'Plumbing Repair', 'Fixing leaks and clogs', 30.00);
    -- Example data for Users
INSERT INTO Users (Email, Password)
VALUES
    ('johndoe@example.com', 'hashed_password1'),
    ('janesmith@example.com', 'hashed_password2'),
    ( 'mikejohnson@example.com', 'hashed_password3'),
    ('emilydavis@example.com', 'hashed_password4');
    -- Example data for Reviews
INSERT INTO review (ReviewID, Rating, Comments)
VALUES
    (1, 5, 'Great service! The haircut was perfect.'),
    (3, 4, 'Good job with the painting, but some spots were missed.'),
    (2, 3, 'Service was delayed, but the provider was polite.');


SELECT DISTINCT 
    b.BookingID,
    c.FullName AS CustomerName,
    p.FullName AS ProviderName,
    s.ServiceName,
    cat.CategoryName,
    b.BookingDate,
    b.BookingTime,
    b.Status,
    r.Rating,
    r.Comments,
    s.Price
FROM 
    Bookings b
JOIN 
    Users c ON b.CustomerID = c.UserID
JOIN 
    Users p ON b.ProviderID = p.UserID
JOIN 
    Services s ON b.ServiceID = s.ServiceID
JOIN 
    ServiceCategories cat ON s.CategoryID = cat.CategoryID
LEFT JOIN 
    Reviews r ON b.BookingID = r.BookingID
WHERE 
    1 = 1 -- Always true condition to simplify appending filters dynamically

    -- Filter by Service Name
    AND (s.ServiceName LIKE '%Haircut%' OR s.ServiceName LIKE '%Shaving%')
    
    -- Filter by Category Name
    AND (cat.CategoryName LIKE '%Salon%' OR cat.CategoryName LIKE '%Painting%')
    
    -- Filter by Price Range
    AND s.Price BETWEEN 10.00 AND 50.00

    -- Filter by Booking Date (e.g., Current Month)
    AND MONTH(b.BookingDate) = MONTH(CURRENT_DATE())
    AND YEAR(b.BookingDate) = YEAR(CURRENT_DATE())

    -- Filter by Booking Time Slot
    AND b.BookingTime BETWEEN '09:00:00' AND '12:00:00'

    -- Filter by Booking Status
    AND b.Status IN ('Pending', 'Confirmed')

    -- Filter by Rating (e.g., High Ratings Only)
    AND (r.Rating >= 4 OR r.Rating IS NULL) -- Includes high-rated or unrated bookings

    -- Filter by Customer Booking Count
    AND c.UserID IN (
        SELECT CustomerID 
        FROM Bookings 
        GROUP BY CustomerID 
        HAVING COUNT(BookingID) >= 3
    )

    -- Filter by Provider Booking Count
    AND p.UserID IN (
        SELECT ProviderID 
        FROM Bookings 
        GROUP BY ProviderID 
        HAVING COUNT(BookingID) >= 3
    )

    -- Filter for Recently Added Services
    AND s.CreatedAt >= NOW() - INTERVAL 30 DAY
ORDER BY 
    b.BookingDate, b.BookingTime;
    DELIMITER $$

CREATE DEFINER=root@localhost PROCEDURE RegisterUser(
    IN Email VARCHAR(100),
    IN Password VARCHAR(255)
)
BEGIN
    -- Check if the email is already registered
    IF EXISTS (SELECT 1 FROM users WHERE email = Email) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Email already registered';
    ELSE
        -- Insert the new user details
        INSERT INTO users (email, password_hash)
        VALUES (Email, SHA2(password, 256)); -- Store hashed password
    END IF;
END $$

DELIMITER ;
    