-- ============================================
-- Student Course Registration Database
-- DBMS: PostgreSQL
-- SQL Queries
-- ============================================


-- Q1. Bütün tələbələri ada görə sıralayın (A -> Z).

SELECT *
FROM Students
ORDER BY StudentName ASC;


-- Q2. Krediti 4 və daha çox olan bütün kursları göstərin.

SELECT *
FROM Courses
WHERE Credits >= 4;


-- Q3. Adı A hərfi ilə başlayan tələbələri tapın (LIKE istifadə edin).

SELECT *
FROM Students
WHERE StudentName LIKE 'A%';


-- Q4. Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).

SELECT
    s.StudentName,
    c.CourseTitle,
    e.Semester,
    e.Grade
FROM Enrollments e
JOIN Students s
    ON e.StudentID = s.StudentID
JOIN Courses c
    ON e.CourseCode = c.CourseCode;


-- Q5. Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.

SELECT
    c.CourseCode,
    c.CourseTitle,
    i.InstructorName,
    d.DeptName
FROM Courses c
JOIN Instructors i
    ON c.InstructorID = i.InstructorID
JOIN Departments d
    ON c.DeptID = d.DeptID;


-- Q6. Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla.

SELECT
    c.CourseCode,
    c.CourseTitle,
    COUNT(e.StudentID) AS StudentCount
FROM Courses c
LEFT JOIN Enrollments e
    ON c.CourseCode = e.CourseCode
GROUP BY c.CourseCode, c.CourseTitle
ORDER BY StudentCount DESC;


-- Q7. Hər kursun orta qiymətini göstərin,
-- yalnız ən azı 3 tələbəsi olan kurslar üçün.

SELECT
    c.CourseCode,
    c.CourseTitle,
    AVG(e.Grade) AS AverageGrade
FROM Courses c
JOIN Enrollments e
    ON c.CourseCode = e.CourseCode
GROUP BY c.CourseCode, c.CourseTitle
HAVING COUNT(e.StudentID) >= 3;


-- Q8. Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.

SELECT
    s.StudentID,
    s.StudentName,
    COUNT(e.CourseCode) AS CourseCount
FROM Students s
JOIN Enrollments e
    ON s.StudentID = e.StudentID
WHERE e.Semester = 'Fall 2026'
GROUP BY s.StudentID, s.StudentName
HAVING COUNT(e.CourseCode) > 3;


-- Q9. Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın.

SELECT
    s.StudentID,
    s.StudentName,
    AVG(e.Grade) AS StudentAverage
FROM Students s
JOIN Enrollments e
    ON s.StudentID = e.StudentID
GROUP BY s.StudentID, s.StudentName
HAVING AVG(e.Grade) > (
    SELECT AVG(Grade)
    FROM Enrollments
);


-- Q10. Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.

SELECT
    s.StudentID,
    s.StudentName,
    COALESCE(SUM(c.Credits), 0) AS TotalCredits
FROM Students s
LEFT JOIN Enrollments e
    ON s.StudentID = e.StudentID
    AND e.Semester = 'Fall 2026'
LEFT JOIN Courses c
    ON e.CourseCode = c.CourseCode
GROUP BY s.StudentID, s.StudentName
ORDER BY TotalCredits DESC;


-- Q11. UPDATE: S001 tələbəsinin CS101 kursundakı qiymətini dəyişin.

UPDATE Enrollments
SET Grade = 95
WHERE StudentID = 'S001'
  AND CourseCode = 'CS101'
  AND Semester = 'Fall 2026'
RETURNING *;


-- Q12. DELETE: S014 tələbəsinin CS205 kursundakı qeydiyyatını silin.

DELETE FROM Enrollments
WHERE StudentID = 'S014'
  AND CourseCode = 'CS205'
  AND Semester = 'Fall 2026'
RETURNING *;


-- ============================================
-- End of queries.sql
-- ============================================