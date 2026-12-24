-- =========================================
-- UNIVERSITY COURSE MANAGEMENT SYSTEM
-- =========================================

CREATE DATABASE university_course_management_system;

USE university_course_management_system;


-- =========================================
-- 1. DEPARTMENTS TABLE
-- =========================================

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);


-- =========================================
-- 2. STUDENTS TABLE
-- =========================================

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);


-- =========================================
-- 3. COURSES TABLE
-- =========================================

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);


-- =========================================
-- 4. INSTRUCTORS TABLE
-- =========================================

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);


-- =========================================
-- 5. ENROLLMENTS TABLE
-- =========================================

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);


-- =========================================
-- INSERTING DEPARTMENT VALUES
-- =========================================

INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');


-- =========================================
-- INSERTING STUDENT VALUES
-- =========================================

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');


-- =========================================
-- INSERTING COURSE VALUES
-- =========================================

INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);


-- =========================================
-- INSERTING INSTRUCTOR VALUES
-- =========================================

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);


-- =========================================
-- INSERTING ENROLLMENT VALUES
-- =========================================

INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');


-- =========================================
-- DISPLAYING ALL TABLES
-- =========================================

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Instructors;

SELECT * FROM Enrollments;


-- =========================================
-- END OF DATABASE CREATION
-- =========================================




USE university_course_management_system;


-- =====================================
-- 1. ADDING MORE DEPARTMENTS
-- =====================================

INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(3, 'Commerce'),
(4, 'Physics'),
(5, 'Economics'),
(6, 'Statistics');


-- =====================================
-- 2. ADDING MORE STUDENTS
-- =====================================

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(3, 'Rahul', 'Sharma', 'rahul.sharma@email.com', '2001-03-12', '2023-08-01'),
(4, 'Priya', 'Patel', 'priya.patel@email.com', '2002-06-20', '2023-08-05'),
(5, 'Amit', 'Verma', 'amit.verma@email.com', '2000-11-10', '2022-08-10'),
(6, 'Sneha', 'Shah', 'sneha.shah@email.com', '2001-09-15', '2023-08-12'),
(7, 'Karan', 'Mehta', 'karan.mehta@email.com', '2002-02-25', '2024-08-01'),
(8, 'Neha', 'Desai', 'neha.desai@email.com', '2001-07-18', '2024-08-05'),
(9, 'Arjun', 'Kapoor', 'arjun.kapoor@email.com', '2000-12-05', '2022-08-15'),
(10, 'Riya', 'Joshi', 'riya.joshi@email.com', '2002-04-22', '2024-08-10');


-- =====================================
-- 3. ADDING MORE COURSES
-- =====================================

INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(103, 'Database Management Systems', 1, 4),
(104, 'Operating Systems', 1, 3),
(105, 'Financial Accounting', 3, 4),
(106, 'Business Economics', 5, 3),
(107, 'Quantum Physics', 4, 4),
(108, 'Probability and Statistics', 6, 3),
(109, 'Calculus', 2, 4),
(110, 'Business Mathematics', 3, 3);


-- =====================================
-- 4. ADDING MORE INSTRUCTORS
-- =====================================

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(3, 'David', 'Miller', 'david.miller@univ.com', 1),
(4, 'Emma', 'Wilson', 'emma.wilson@univ.com', 2),
(5, 'Michael', 'Brown', 'michael.brown@univ.com', 3),
(6, 'Sophia', 'Taylor', 'sophia.taylor@univ.com', 4),
(7, 'James', 'Anderson', 'james.anderson@univ.com', 5),
(8, 'Olivia', 'Thomas', 'olivia.thomas@univ.com', 6);


-- =====================================
-- 5. ADDING MORE ENROLLMENTS
-- =====================================

INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(3, 3, 103, '2023-08-01'),
(4, 3, 104, '2023-08-02'),
(5, 4, 105, '2023-08-05'),
(6, 4, 106, '2023-08-06'),
(7, 5, 101, '2022-08-10'),
(8, 5, 109, '2022-08-11'),
(9, 6, 102, '2023-08-12'),
(10, 6, 108, '2023-08-13'),
(11, 7, 103, '2024-08-01'),
(12, 7, 107, '2024-08-02'),
(13, 8, 105, '2024-08-05'),
(14, 8, 110, '2024-08-06'),
(15, 9, 104, '2022-08-15'),
(16, 9, 108, '2022-08-16'),
(17, 10, 106, '2024-08-10'),
(18, 10, 109, '2024-08-11');


-- =====================================
-- DISPLAY ALL TABLES
-- =====================================

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Instructors;

SELECT * FROM Enrollments;



select * 
from students
where YEAR(EnrollmentDate)>2022;

SELECT *
FROM Courses
WHERE DepartmentID = (
    SELECT DepartmentID
    FROM Departments
    WHERE DepartmentName = 'Mathematics'
)
LIMIT 5;


SELECT
    C.CourseID,
    C.CourseName,
    COUNT(E.StudentID) AS Total_Students
FROM Courses C
INNER JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName
HAVING COUNT(E.StudentID) > 5;
SELECT
    S.StudentID,
    S.FirstName,
    S.LastName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN (
    'Introduction to SQL',
    'Data Structures'
)
GROUP BY S.StudentID, S.FirstName, S.LastName
HAVING COUNT(DISTINCT C.CourseName) = 2;
SELECT
    S.StudentID,
    S.FirstName,
    S.LastName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN (
    'Introduction to SQL',
    'Data Structures'
);

SELECT AVG(Credits) AS Average_Credits
FROM Courses;
ALTER TABLE Instructors
ADD Salary DECIMAL(10,2);
UPDATE Instructors
SET Salary = CASE InstructorID
    WHEN 1 THEN 50000
    WHEN 2 THEN 45000
    WHEN 3 THEN 60000
    WHEN 4 THEN 55000
    WHEN 5 THEN 48000
    WHEN 6 THEN 52000
    WHEN 7 THEN 65000
    WHEN 8 THEN 58000
END;
SELECT MAX(I.Salary) AS Maximum_Salary
FROM Instructors I
INNER JOIN Departments D
ON I.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';

SELECT
    S.StudentID,
    S.FirstName,
    S.LastName,
    C.CourseID,
    C.CourseName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;
SELECT
    D.DepartmentID,
    D.DepartmentName,
    COUNT(DISTINCT E.StudentID) AS Total_Students
FROM Departments D
INNER JOIN Courses C
ON D.DepartmentID = C.DepartmentID
INNER JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY D.DepartmentID, D.DepartmentName;
SELECT
    S.StudentID,
    S.FirstName,
    S.LastName,
    C.CourseName
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;
SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS Enrollment_Year
FROM Students;
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS Instructor_Name
FROM Instructors;
SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentDate, EnrollmentID
    ) AS Running_Total
FROM Enrollments;

SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS Student_Status
FROM Students;