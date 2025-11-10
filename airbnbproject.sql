-- Creating Database
CREATE DATABASE airbnb_db;
USE airbnb_db;

-- Creatng tables
CREATE TABLE Users (
UserID INT AUTO_INCREMENT PRIMARY KEY,
UserType ENUM('host', 'guest') NOT NULL,
UserPassword VARCHAR(255) NOT NULL
);

CREATE TABLE Guests (
GuestID INT PRIMARY KEY,  
FirstName VARCHAR(20) NOT NULL,
LastName VARCHAR(20) NOT NULL,
EmailAddress VARCHAR(50) UNIQUE NOT NULL, 
PhoneNumber VARCHAR(15) NOT NULL, 
FOREIGN KEY (GuestID) REFERENCES Users(UserID) ON DELETE CASCADE
);

CREATE TABLE HostTable (
HostID INT PRIMARY KEY, 
FirstName VARCHAR(20) NOT NULL,
LastName VARCHAR(20) NOT NULL,
EmailAddress VARCHAR(50) UNIQUE NOT NULL,
PhoneNumber VARCHAR(15) NOT NULL,
HostVerification INT, 
FOREIGN KEY (HostID) REFERENCES Users(UserID) ON DELETE CASCADE
); 

CREATE TABLE Availability (
    AvailabilityID INT PRIMARY KEY,
    PropertyID INT,
    StartDate DATE,
    EndDate DATE
);
CREATE TABLE CleaningFees (
CleaningFeeID INT PRIMARY KEY,
PropertyID INT,
AmountForOverWeekStay DECIMAL,
AmountForShortStay DECIMAL
);

CREATE TABLE Properties(
    PropertyID INT PRIMARY KEY,
    HostID INT, 
    LocationID INT,
    PropertyTypeID INT,
    RoomTypeID INT, 
    Title VARCHAR(20) NOT NULL,
    Descriptions TEXT NOT NULL,
    AvailabilityID INT, 
    CleaningFeeID INT, 
    FOREIGN KEY (HostID) REFERENCES HostTable(HostID) ON DELETE CASCADE, 
    FOREIGN KEY (LocationID) REFERENCES Locations(LocationID) ON DELETE CASCADE, 
    FOREIGN KEY (PropertyTypeID) REFERENCES PropertyTypes(PropertyTypeID) ON DELETE CASCADE, 
    FOREIGN KEY (RoomTypeID) REFERENCES RoomTypes(RoomTypeID) ON DELETE CASCADE, 
    FOREIGN KEY (AvailabilityID) REFERENCES Availability(AvailabilityID) ON DELETE CASCADE,
    FOREIGN KEY (CleaningFeeID) REFERENCES CleaningFees(CleaningFeeID) ON DELETE CASCADE
);
-- Adding foreign keys
ALTER TABLE CleaningFees ADD FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE;
ALTER TABLE Availability ADD COLUMN PropertyID INT;
ALTER TABLE Availability ADD FOREIGN KEY  (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE;



CREATE TABLE Payments (
PaymentID INT PRIMARY KEY,
BookingID INT,
Amount DECIMAL,
PaymentDay DATE,
PaymentMethod VARCHAR(20),
FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE CASCADE
);

CREATE TABLE Locations (
LocationID INT PRIMARY KEY,
Country VARCHAR(20),
City VARCHAR(20)
);

CREATE TABLE Reviews (
ReviewID INT PRIMARY KEY,
PropertyID INT,
HostID INT,
Score INT,
Comment TEXT,
ReviewDate DATE,
FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE,
FOREIGN KEY (HostID) REFERENCES HostTable(HostID) ON DELETE CASCADE
);


CREATE TABLE Amenities (
PropertyID INT PRIMARY KEY,
Hairdryer BOOLEAN,
Terrace BOOLEAN,
Garden BOOLEAN,
Kitchen BOOLEAN,
PrivateBathroom BOOLEAN,
Cutlery BOOLEAN,
Bike BOOLEAN,
Wifi BOOLEAN,
FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

CREATE TABLE CleaningFees (
CleaningFeeID INT PRIMARY KEY,
PropertyID INT,
AmountForOverWeekStay DECIMAL,
AmountForShortStay DECIMAL,
FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

CREATE TABLE Discount (
DiscountID INT PRIMARY KEY,
PropertyID INT,
Amount DECIMAL,
StartDate DATE,
EndDate DATE,
FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

CREATE TABLE Photos (
PhotoID INT PRIMARY KEY,
PropertyID INT,
ImageURL VARCHAR(100),
UploadDate DATE,
FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);

CREATE TABLE CancellationPolicies (
CancellationPolicyID INT PRIMARY KEY,
Description TEXT,
RefundPercentage DECIMAL,
CancellationPeriod INT
);

CREATE TABLE PropertyTypes (
PropertyTypeID INT PRIMARY KEY,
Name VARCHAR(50),
Description TEXT
);

CREATE TABLE RoomTypes (
RoomTypeID INT PRIMARY KEY,
TypeName VARCHAR(50),
Description TEXT
);


CREATE TABLE Messages (
MessageID INT PRIMARY KEY,
SenderID INT,
ReceiverID INT,
MessageText TEXT,
Timestamp DATETIME,
FOREIGN KEY (SenderID) REFERENCES Users(UserID) ON DELETE CASCADE,
FOREIGN KEY (ReceiverID) REFERENCES Users(UserID) ON DELETE CASCADE
);

CREATE TABLE Coupons (
CouponID INT PRIMARY KEY,
Code VARCHAR(20),
Amount DECIMAL,
ValidUntil DATE
);

CREATE TABLE BookingStatus (
StatusID INT PRIMARY KEY,
StatusName VARCHAR(20),
Descriptions TEXT
);

CREATE TABLE HouseRules (
PropertyID INT PRIMARY KEY,
NoSmoking BOOLEAN,
SilenceAfter10PM BOOLEAN,
NoAdditionalGuests BOOLEAN,
AdditionalRules TEXT,
FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE
);
CREATE TABLE Bookings (
BookingID INT PRIMARY KEY,
PropertyID INT,
GuestID INT,
StartDate DATE,
EndDate DATE,
BookingStatusID INT,
DiscountID INT,
CouponID INT
);
-- Adding foregins Keys to dependent tables
ALTER TABLE Bookings ADD FOREIGN KEY (PropertyID) REFERENCES Properties(PropertyID) ON DELETE CASCADE;
ALTER TABLE Bookings ADD FOREIGN KEY (GuestID) REFERENCES Guests(GuestID) ON DELETE CASCADE;
ALTER TABLE Bookings ADD FOREIGN KEY (BookingStatusID) REFERENCES BookingStatus(StatusID) ON DELETE CASCADE;
ALTER TABLE Bookings ADD FOREIGN KEY (DiscountID) REFERENCES Discount(DiscountID) ON DELETE CASCADE;
ALTER TABLE Bookings ADD FOREIGN KEY (CouponID) REFERENCES Coupons(CouponID) ON DELETE CASCADE;
SHOW TABLES;

-- Inserting Data into Tables
INSERT INTO BookingStatus (StatusID, StatusName, Descriptions) VALUES
(1, 'Pending', 'The booking request is awaiting confirmation'),
(2, 'Confirmed', 'The booking has been confirmed by the host'),
(3, 'Cancelled', 'The booking has been cancelled by the guest or host'),
(4, 'Completed', 'The stay has been completed successfully'),
(5, 'Declined', 'The booking request was declined by the host');


-- Adding users
INSERT INTO Users (UserType, UserPassword) VALUES 
('guest', 'password123'),
('guest', 'securepass456'),
('host', 'hostpass789'),
('host', 'welcomeHost1'),
('guest', 'guest456'),
('host', 'hostsecure999');

-- Adding Guests
INSERT INTO Guests (GuestID, FirstName, LastName, EmailAddress, PhoneNumber) VALUES 
(1, 'Alice', 'Smith', 'alice@example.com', '123456789'),
(2, 'Bob', 'Johnson', 'bob@example.com', '987654321'),
(5, 'Charlie', 'Brown', 'charlie@example.com', '555666777');

-- Adding hosts
INSERT INTO HostTable (HostID, FirstName, LastName, EmailAddress, PhoneNumber, HostVerification) VALUES 
(3, 'David', 'White', 'david@example.com', '444555666', 1),
(4, 'Eva', 'Green', 'eva@example.com', '222333444', 1),
(6, 'Frank', 'Black', 'frank@example.com', '777888999', 0);

-- Adding Locations
INSERT INTO Locations (LocationID, Country, City) VALUES 
(1, 'USA', 'New York'),
(2, 'France', 'Paris'),
(3, 'Italy', 'Rome');

-- Adding PropertyTypes
INSERT INTO PropertyTypes (PropertyTypeID, Name, Description) VALUES 
(1, 'Apartment', 'A modern apartment in city center'),
(2, 'House', 'A cozy house with a garden'),
(3, 'Villa', 'A luxurious villa near the beach');

-- Adding RoomTypes
INSERT INTO RoomTypes (RoomTypeID, TypeName, Description) VALUES 
(1, 'Entire place', 'Entire property for rent'),
(2, 'Private room', 'Private room in a shared property'),
(3, 'Shared room', 'Bed in a shared room');

-- Adding Properties
INSERT INTO Properties (PropertyID, HostID, LocationID, PropertyTypeID, RoomTypeID, Title, Descriptions) VALUES 
(1, 3, 1, 1, 1, 'Luxury Apartment NY', 'A stylish apartment in New York City'),
(2, 4, 2, 2, 2, 'Cozy House in Paris', 'A small house with a beautiful garden'),
(3, 6, 3, 3, 1, 'Seaside Villa Rome', 'A villa with ocean view');

-- Adding Bookings
INSERT INTO Bookings (BookingID, PropertyID, GuestID, StartDate, EndDate, BookingStatusID) VALUES 
(1, 1, 1, '2024-07-01', '2024-07-07', 1),
(2, 2, 2, '2024-08-15', '2024-08-20', 2),
(3, 3, 5, '2024-09-10', '2024-09-18', 1);

-- Adding Payments
INSERT INTO Payments (PaymentID, BookingID, Amount, PaymentDay, PaymentMethod) VALUES 
(1, 1, 1200.00, '2024-06-25', 'Credit Card'),
(2, 2, 800.00, '2024-08-10', 'PayPal'),
(3, 3, 1500.00, '2024-09-05', 'Bank Transfer');

-- Adding Reviews
INSERT INTO Reviews (ReviewID, PropertyID, HostID, Score, Comment, ReviewDate) VALUES 
(1, 1, 3, 5, 'Amazing place, very clean!', '2024-07-08'),
(2, 2, 4, 4, 'Nice stay but a bit noisy.', '2024-08-22'),
(3, 3, 6, 3, 'Great view, but needs renovation.', '2024-09-20');

-- Addind Messanges
INSERT INTO Messages (MessageID, SenderID, ReceiverID, MessageText, Timestamp) VALUES 
(1, 1, 3, 'Hi, I am interested in your apartment!', '2024-06-20 14:30:00'),
(2, 2, 4, 'Is the house available for next month?', '2024-08-05 10:15:00'),
(3, 5, 6, 'Can I get a discount for a long stay?', '2024-09-01 18:45:00');

-- Checking tables and queries
SELECT * FROM Users;
SELECT * FROM Guests;
SELECT * FROM HostTable;
SELECT * FROM Properties;
SELECT * FROM Bookings;
SELECT * FROM Locations;
-- Takind Data from Multiple tables
SELECT g.FirstName, g.LastName, p.Title, p.LocationID
FROM Guests g
JOIN Bookings b ON g.GuestID = b.GuestID
JOIN Properties p ON b.PropertyID = p.PropertyID;

-- Take a guest with name Smith
SELECT * FROM Guests WHERE LastName = 'Smith';

-- unique locations
SELECT DISTINCT LocationID
FROM Properties;

-- Take name and email from guests
SELECT FirstName, EmailAddress FROM Guests;

-- number of reservations for each booking
SELECT BookingStatusID, COUNT(*) AS TotalBookings
FROM Bookings
GROUP BY BookingStatusID;

-- guests that didn't make reservation yet
SELECT GuestID, FirstName
FROM Guests
WHERE GuestID NOT IN (SELECT GuestID FROM Bookings);

-- reservations without discount
SELECT * FROM Bookings WHERE DiscountID IS NULL;

