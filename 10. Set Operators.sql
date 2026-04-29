CREATE TABLE student_2025 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(50)
);

INSERT INTO student_2025 (student_id, student_name, course) VALUES
(1, 'Noah Smith', 'Artificial Intelligence'),
(2, 'Olivia Davis', 'Data Science'),
(3, 'Ethan Wilson', 'Cloud Computing'),
(4, 'Ava Taylor', 'Information Technology'),
(5, 'James Anderson', 'Network Engineering');

SELECT * FROM student_2025;

CREATE TABLE student_2026 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(50)
);

INSERT INTO student_2026 (student_id, student_name, course) VALUES
(1, 'Noah Smith', 'Artificial Intelligence'),
(2, 'Olivia Davis', 'Data Science'),
(6, 'Daniel Lee', 'Cyber Security'),
(7, 'Mia Clark', 'Business Management'),
(8, 'Lucas Martin', 'Software Engineering');

SELECT * FROM student_2026;


-- UNION -- Combine results, remove Duplicates.

SELECT student_name, course FROM student_2025
UNION
SELECT student_name, course FROM student_2026;


-- UNION ALL


SELECT student_name, course FROM student_2025
UNION ALL
SELECT student_name, course FROM student_2026;

-- INTERSECT


SELECT student_name, course FROM student_2025
INTERSECT
SELECT student_name, course FROM student_2026;

-- EXCEPT
SELECT student_name, course FROM student_2025
EXCEPT
SELECT student_name, course FROM student_2026;


