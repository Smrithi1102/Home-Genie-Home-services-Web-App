-- Active: 1732025880007@@127.0.0.1@3308@mydb1
-- Active: 1732025880007@@127.0.0.1@3308@mydb
CREATE DATABASE mydb1;
USE mydb1;-- Users table
CREATE TABLE User (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
    FOREIGN KEY (CustomerID) REFERENCES User(id) ON DELETE CASCADE,
    FOREIGN KEY (ProviderID) REFERENCES User(id) ON DELETE CASCADE,
    FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID) ON DELETE CASCADE
);

-- Reviews table
CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY AUTO_INCREMENT,
    BookingID INT NOT NULL,
    Rating INT CHECK(Rating BETWEEN 1 AND 5),
    Comments TEXT,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE CASCADE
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
SELECT DISTINCT 
    b.BookingID,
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
    User c ON b.CustomerID = c.id
JOIN 
    User p ON b.ProviderID = p.id
JOIN 
    Services s ON b.ServiceID = s.ServiceID
JOIN 
    ServiceCategories cat ON s.CategoryID = cat.CategoryID
LEFT JOIN 
    Reviews r ON b.BookingID = r.BookingID
WHERE 
    1 = 1 -- Always true condition to simplify appending filters dynamically

    -- Filter by Service Name
    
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
    