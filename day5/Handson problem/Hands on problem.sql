CREATE DATABASE TMS_Practical;
GO

USE TMS_Practical;
GO


USE TMS_Practical;
GO

-- 1. Learner Table
CREATE TABLE Learner_Practical (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(100)
);
GO

-- 2. Course Table
CREATE TABLE Course_Practical (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Fee DECIMAL(10,2) CHECK (Fee > 0)
);
GO

-- 3. Trainer Table
CREATE TABLE Trainer_Practical (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);
GO

-- 4. Enrollment Table
CREATE TABLE Enrollment_Practical (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Course_ID INT,

    FOREIGN KEY (Learner_ID)
        REFERENCES Learner_Practical(Learner_ID),

    FOREIGN KEY (Course_ID)
        REFERENCES Course_Practical(Course_ID)
);
GO



-- Insert 4 Learners
INSERT INTO Learner_Practical
(Learner_ID, Learner_Name, Email, City)
VALUES
(101, 'Amit', 'amit@gmail.com', 'Salem'),
(102, 'Neha', 'neha@gmail.com', 'Chennai'),
(103, 'Raj', 'raj@gmail.com', 'Salem'),
(104, 'Priya', 'priya@gmail.com', 'Coimbatore');


-- Insert 2 Courses
INSERT INTO Course_Practical
(Course_ID, Course_Name, Fee)
VALUES
(201, 'Python Foundation', 5000.00),
(202, 'Java Development', 6500.00);


-- Insert 2 Trainers
INSERT INTO Trainer_Practical
(Trainer_ID, Trainer_Name, Email)
VALUES
(301, 'Kumar', 'kumar@gmail.com'),
(302, 'Divya', 'divya@gmail.com');


-- Insert 2 Enrollments
INSERT INTO Enrollment_Practical
(Enrollment_ID, Learner_ID, Course_ID)
VALUES
(1001, 101, 201),
(1002, 102, 202);


SELECT * FROM Learner_Practical;
SELECT * FROM Course_Practical;
SELECT * FROM Trainer_Practical;
SELECT * FROM Enrollment_Practical;


SELECT *
FROM Learner_Practical
WHERE City = 'Salem';


UPDATE Course_Practical
SET Fee = 5500.00
WHERE Course_ID = 201;

-- Verify updated fee
SELECT * 
FROM Course_Practical
WHERE Course_ID = 201;


DELETE FROM Learner_Practical
WHERE Learner_ID = 104;

-- Verify deletion
SELECT * FROM Learner_Practical;



INSERT INTO Enrollment_Practical
(Enrollment_ID, Learner_ID, Course_ID)
VALUES
(1003, 999, 201);

SELECT * FROM Learner_Practical;
SELECT * FROM Course_Practical;
SELECT * FROM Trainer_Practical;
SELECT * FROM Enrollment_Practical;
