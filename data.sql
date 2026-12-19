-- ============================================
-- Student Course Registration Database
-- DBMS: PostgreSQL
-- Sample Data
-- ============================================


-- 1. Departments

INSERT INTO Departments (DeptID, DeptName, DeptBuilding)
VALUES
('D01', 'Kompüter elmləri', 'A korpusu'),
('D02', 'Riyaziyyat', 'C korpusu'),
('D03', 'İqtisadiyyat', 'B korpusu'),
('D04', 'İnformasiya texnologiyaları', 'D korpusu');


-- 2. Students

INSERT INTO Students (StudentID, StudentName, StudentEmail)
VALUES
('S001', 'Aysel Məmmədova', 'aysel@uni.edu'),
('S002', 'Tural Kərimov', 'tural@uni.edu'),
('S003', 'Leyla Hüseynova', 'leyla@uni.edu'),
('S004', 'Murad Əliyev', 'murad@uni.edu'),
('S005', 'Nigar Həsənova', 'nigar@uni.edu'),
('S006', 'Elvin Quliyev', 'elvin@uni.edu'),
('S007', 'Günel İsmayılova', 'gunel@uni.edu'),
('S008', 'Rəşad Abbasov', 'resad@uni.edu'),
('S009', 'Fidan Məlikova', 'fidan@uni.edu'),
('S010', 'Orxan Cəfərov', 'orxan@uni.edu'),
('S011', 'Ayan Rzayeva', 'ayan@uni.edu'),
('S012', 'Kamal Vəliyev', 'kamal@uni.edu'),
('S013', 'Sevinc Babayeva', 'sevinc@uni.edu'),
('S014', 'Emil Əhmədov', 'emil@uni.edu'),
('S015', 'Lalə Məmmədli', 'lale@uni.edu');


-- 3. Instructors

INSERT INTO Instructors (InstructorID, InstructorName, DeptID)
VALUES
('I01', 'R. Həsənov', 'D01'),
('I02', 'L. Əliyeva', 'D02'),
('I03', 'N. İsmayılov', 'D01'),
('I04', 'F. Quliyev', 'D03'),
('I05', 'A. Məmmədov', 'D04'),
('I06', 'S. Rzayeva', 'D02');


-- 4. StudentPhones

INSERT INTO StudentPhones (StudentID, Phone)
VALUES
('S001', '050-111-2233'),
('S001', '055-444-5566'),
('S002', '070-222-3344'),
('S003', '051-333-4455'),
('S003', '077-666-7788'),
('S004', '050-444-1122'),
('S005', '055-555-2233'),
('S006', '070-666-3344'),
('S007', '051-777-4455'),
('S008', '077-888-5566'),
('S009', '050-999-6677'),
('S010', '055-123-4567'),
('S011', '070-234-5678'),
('S012', '051-345-6789'),
('S013', '077-456-7890'),
('S014', '050-567-8901'),
('S015', '055-678-9012');


-- 5. Courses

INSERT INTO Courses
(CourseCode, CourseTitle, Credits, DeptID, InstructorID)
VALUES
('CS101', 'Proqramlaşdırmaya giriş', 4, 'D01', 'I01'),
('MATH201', 'Xətti cəbr', 3, 'D02', 'I02'),
('CS205', 'Verilənlər bazası', 3, 'D01', 'I03'),
('ECON110', 'Mikroiqtisadiyyat', 3, 'D03', 'I04'),
('IT220', 'Kompüter şəbəkələri', 4, 'D04', 'I05'),
('CS230', 'Alqoritmlər', 5, 'D01', 'I03'),
('MATH210', 'Ehtimal nəzəriyyəsi', 3, 'D02', 'I06'),
('ECON205', 'Makroiqtisadiyyat', 3, 'D03', 'I04'),
('IT250', 'İnformasiya təhlükəsizliyi', 5, 'D04', 'I05'),
('CS310', 'Süni intellekt', 4, 'D01', 'I01');


-- 6. Enrollments

INSERT INTO Enrollments
(StudentID, CourseCode, Semester, Grade)
VALUES

-- Fall 2026

('S001', 'CS101', 'Fall 2026', 91),
('S001', 'MATH201', 'Fall 2026', 78),
('S001', 'CS205', 'Fall 2026', 88),
('S001', 'IT220', 'Fall 2026', 85),

('S002', 'CS101', 'Fall 2026', 65),
('S002', 'CS205', 'Fall 2026', 88),
('S002', 'CS230', 'Fall 2026', 90),
('S002', 'MATH210', 'Fall 2026', 76),

('S003', 'MATH201', 'Fall 2026', 95),
('S003', 'ECON110', 'Fall 2026', 82),
('S003', 'IT220', 'Fall 2026', 89),
('S003', 'ECON205', 'Fall 2026', 93),

('S004', 'CS101', 'Fall 2026', 87),
('S004', 'CS230', 'Fall 2026', 79),
('S004', 'IT250', 'Fall 2026', 91),

('S005', 'CS205', 'Fall 2026', 84),
('S005', 'MATH210', 'Fall 2026', 88),
('S005', 'ECON205', 'Fall 2026', 75),

('S006', 'CS101', 'Fall 2026', 72),
('S006', 'ECON110', 'Fall 2026', 81),
('S006', 'IT250', 'Fall 2026', 86),

('S007', 'CS230', 'Fall 2026', 94),
('S007', 'MATH201', 'Fall 2026', 77),
('S007', 'CS205', 'Fall 2026', 80),

('S008', 'IT220', 'Fall 2026', 90),
('S008', 'ECON205', 'Fall 2026', 85),
('S008', 'CS101', 'Fall 2026', 68),

('S009', 'MATH210', 'Fall 2026', 92),
('S009', 'IT250', 'Fall 2026', 83),
('S009', 'ECON110', 'Fall 2026', 79),

('S010', 'CS205', 'Fall 2026', 87),
('S010', 'CS230', 'Fall 2026', 91),
('S010', 'IT220', 'Fall 2026', 88),

('S011', 'CS101', 'Fall 2026', 76),
('S012', 'MATH201', 'Fall 2026', 89),
('S013', 'ECON110', 'Fall 2026', 73),
('S014', 'CS205', 'Fall 2026', 90),

-- Spring 2026

('S001', 'MATH201', 'Spring 2026', 86),
('S004', 'ECON110', 'Spring 2026', 80),
('S008', 'CS205', 'Spring 2026', 92);


-- ============================================
-- End of data.sql
-- ============================================