-- Display all students

SELECT *
FROM student;


-- Display all departments

SELECT *
FROM department;


-- Display all courses

SELECT *
FROM course;


-- Display all faculty

SELECT *
FROM faculty;


-- Display all enrollments

SELECT *
FROM enrollment;


-- =====================================================
-- JOIN QUERIES
-- =====================================================

-- 1. Display student name and department name

SELECT s.student_name, d.dept_name
FROM student s
JOIN department d
ON s.dept_id = d.dept_id;


-- 2. Display student name, department and city

SELECT s.student_name, d.dept_name, s.city
FROM student s
JOIN department d
ON s.dept_id = d.dept_id;


-- 3. Display faculty name and department name

SELECT f.faculty_name, d.dept_name
FROM faculty f
JOIN department d
ON f.dept_id = d.dept_id;


-- 4. Display course name and faculty name

SELECT c.course_name, f.faculty_name
FROM course c
JOIN faculty f
ON c.faculty_id = f.faculty_id;


-- 5. Display student name, course name and marks

SELECT s.student_name, c.course_name, e.marks
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN course c
ON e.course_id = c.course_id;


-- 6. Display student, course, department and marks

SELECT s.student_name,
       c.course_name,
       d.dept_name,
       e.marks
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN course c
ON e.course_id = c.course_id
JOIN department d
ON s.dept_id = d.dept_id;


-- =====================================================
-- AGGREGATE QUERIES
-- =====================================================

-- 7. Count students in each department

SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM department d
JOIN student s
ON d.dept_id = s.dept_id
GROUP BY d.dept_name;


-- 8. Average marks for each course

SELECT c.course_name, AVG(e.marks) AS average_marks
FROM course c
JOIN enrollment e
ON c.course_id = e.course_id
GROUP BY c.course_name;


-- 9. Highest marks in each course

SELECT c.course_name, MAX(e.marks) AS highest_marks
FROM course c
JOIN enrollment e
ON c.course_id = e.course_id
GROUP BY c.course_name;


-- 10. Students who scored more than 80

SELECT s.student_name, c.course_name, e.marks
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
JOIN course c
ON e.course_id = c.course_id
WHERE e.marks > 80
ORDER BY e.marks DESC;


-- =====================================================
-- SUBQUERY
-- =====================================================

-- 11. Students who scored more than average marks

SELECT s.student_name, e.marks
FROM student s
JOIN enrollment e
ON s.student_id = e.student_id
WHERE e.marks > (
    SELECT AVG(marks)
    FROM enrollment
);
