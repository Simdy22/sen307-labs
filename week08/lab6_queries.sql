-- =====================================================
-- VUA-SEN307: DATABASE SYSTEMS
-- WEEK 8 PRACTICAL - LAB 6
-- Aggregate Functions, Grouping and Subqueries
-- =====================================================

USE sen307_2411214;


-- =====================================================
-- TASK 1: Count students enrolled in each course
-- =====================================================

SELECT
    c.course_id,
    c.course_title,
    COUNT(e.student_id) AS total_students
FROM Course c
LEFT JOIN Enrolment e
    ON c.course_id = e.course_id
GROUP BY
    c.course_id,
    c.course_title
ORDER BY total_students DESC;



-- =====================================================
-- TASK 2: Find courses with more than a given number
-- of students using HAVING
-- =====================================================
SELECT
    c.course_title,
    COUNT(e.student_id) AS total_students
FROM Course c
LEFT JOIN Enrolment e
    ON c.course_id = e.course_id
GROUP BY
    c.course_id,
    c.course_title
HAVING COUNT(e.student_id) > 3
ORDER BY total_students DESC;


-- =====================================================
-- TASK 3: Calculate the average number of courses
-- taken per student, including students with zero
-- courses
-- =====================================================

SELECT
    s.student_id,
    s.full_name,
    COUNT(e.course_id) AS course_count
FROM Student s
LEFT JOIN Enrolment e
    ON s.student_id = e.student_id
GROUP BY
    s.student_id,
    s.full_name
ORDER BY s.student_id;

-- Calculate the average number of courses per student

SELECT ROUND(AVG(course_count), 2) AS average_courses
FROM (
    SELECT
        s.student_id,
        s.full_name,
        COUNT(e.course_id) AS course_count
    FROM Student s
    LEFT JOIN Enrolment e
        ON s.student_id = e.student_id
    GROUP BY
        s.student_id,
        s.full_name
) AS per_student;


-- =====================================================
-- TASK 4: Find students who are not enrolled in any course
-- Using a non-correlated subquery
-- =====================================================

SELECT
    student_id,
    full_name
FROM Student
WHERE student_id NOT IN (
    SELECT student_id
    FROM Enrolment
);


-- =====================================================
-- TASK 5: Find the student(s) with the highest number
-- of enrolments in each department
-- Using a correlated subquery
-- =====================================================


SELECT
    d.dept_name,
    s.full_name,
    (
        SELECT COUNT(*)
        FROM Enrolment e
        WHERE e.student_id = s.student_id
    ) AS courses
FROM Student s
JOIN Department d
    ON s.dept_id = d.dept_id
WHERE (
    SELECT COUNT(*)
    FROM Enrolment e
    WHERE e.student_id = s.student_id
) = (
    SELECT MAX(
        (
            SELECT COUNT(*)
            FROM Enrolment e2
            WHERE e2.student_id = s2.student_id
        )
    )
    FROM Student s2
    WHERE s2.dept_id = s.dept_id
)
ORDER BY d.dept_name;