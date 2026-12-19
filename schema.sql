
-- ============================================
-- Student Course Registration Database
-- DBMS: PostgreSQL
-- Normalization: 3NF
-- ============================================

-- Drop existing tables in the correct order

DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS StudentPhones;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Instructors;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Students;


-- 1. Students

CREATE TABLE Students (
    StudentID VARCHAR(20) PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    StudentEmail VARCHAR(100) NOT NULL UNIQUE
);


-- 2. StudentPhones

CREATE TABLE StudentPhones (
    StudentID VARCHAR(20) NOT NULL,
    Phone VARCHAR(30) NOT NULL,

    PRIMARY KEY (StudentID, Phone),

    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID)
        ON DELETE CASCADE
);


-- 3. Departments

CREATE TABLE Departments (
    DeptID VARCHAR(20) PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL UNIQUE,
    DeptBuilding VARCHAR(100) NOT NULL
);


-- 4. Instructors

CREATE TABLE Instructors (
    InstructorID VARCHAR(20) PRIMARY KEY,
    InstructorName VARCHAR(100) NOT NULL,
    DeptID VARCHAR(20) NOT NULL,

    FOREIGN KEY (DeptID)
        REFERENCES Departments(DeptID)
);


-- 5. Courses

CREATE TABLE Courses (
    CourseCode VARCHAR(20) PRIMARY KEY,
    CourseTitle VARCHAR(150) NOT NULL,
    Credits INT NOT NULL
        CHECK (Credits BETWEEN 1 AND 6),
    DeptID VARCHAR(20) NOT NULL,
    InstructorID VARCHAR(20) NOT NULL,

    FOREIGN KEY (DeptID)
        REFERENCES Departments(DeptID),

    FOREIGN KEY (InstructorID)
        REFERENCES Instructors(InstructorID)
);


-- 6. Enrollments

CREATE TABLE Enrollments (
    StudentID VARCHAR(20) NOT NULL,
    CourseCode VARCHAR(20) NOT NULL,
    Semester VARCHAR(30) NOT NULL,
    Grade DECIMAL(5,2)
        CHECK (Grade BETWEEN 0 AND 100),

    PRIMARY KEY (StudentID, CourseCode, Semester),

    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),

    FOREIGN KEY (CourseCode)
        REFERENCES Courses(CourseCode)
);

-- ============================================
-- End of schema.sql
-- ============================================
