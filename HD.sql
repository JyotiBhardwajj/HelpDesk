-- Create Users table
create database if not exists test0;
use test0;
drop table if exists Assignment;
drop table if exists Personnel;
drop table if exists Complaints;
drop table if exists Users;

CREATE TABLE if not exists Users(
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Role ENUM('student', 'staff', 'faculty') NOT NULL
);

-- Create Complaints table
CREATE TABLE Complaints (
    ComplaintID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    ComplaintType VARCHAR(50) NOT NULL,
    Description TEXT NOT NULL,
    Building VARCHAR(50) NOT NULL,
    Room VARCHAR(20) NOT NULL,
    Status ENUM('Open', 'Assigned', 'Completed') NOT NULL DEFAULT 'Open',
    TicketID VARCHAR(50)
);

-- Create Personnel table
CREATE TABLE Personnel (
    PersonnelID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    ContactNumber VARCHAR(20) NOT NULL,
    Role VARCHAR(50) NOT NULL
);

-- Create Assignment table
CREATE TABLE Assignment (
    AssignmentID INT AUTO_INCREMENT PRIMARY KEY,
    ComplaintID INT,
    FOREIGN KEY (ComplaintID) REFERENCES Complaints(ComplaintID),
    PersonnelID INT,
    FOREIGN KEY (PersonnelID) REFERENCES Personnel(PersonnelID),
    AssignedDate DATE NOT NULL,
    CompletionDate DATE
);


INSERT INTO Users (Username, Password, Role) VALUES ('Jyoti','871d8ff58f502d5d95c9c1ec93eb96e5fab4a193dedd1afb34e310f6a76f3170','student');
INSERT INTO Users (Username, Password, Role) VALUES ('Aashish','5be30154f61e6883e27840a22e2d6c3ab8843a1ccf2e17a841ffd8ea2ea81e47','student');

INSERT INTO Users (Username, Password, Role) VALUES ('Raghav','dd18e968519dfc2f5d36d3f720e71408c3c77ffe4f511cdffc2134ee0a33a71f','staff');

INSERT INTO Personnel (Name, ContactNumber, Role) VALUES ('Asher', '123-456-7890', 'staff');
INSERT INTO Personnel (Name, ContactNumber, Role) VALUES ('Yashraj', '987-654-3210', 'staff');

INSERT INTO Users (Username, Password, Role) VALUES ('Prof. Kp Singh','a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3','faculty');

