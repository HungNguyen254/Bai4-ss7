-- tai vi trong cau truy van con khong co rang buoc loai bo null nen la khi trong du lieu co null se dan den loi toan he thong
CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100)
);
CREATE TABLE Enrollments (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT
);
INSERT INTO Courses (id, title) VALUES
(1, 'SQL Cơ bản'),
(2, 'Python cơ bản'),
(3, 'Data Analysis'),
(4, 'Machine Learning'),
(5, 'Excel');
INSERT INTO Enrollments (id, student_id, course_id) VALUES
(101, 1, 1),
(102, 2, 2),
(103, 3, NULL),
(104, 4, 1);
select *
from courses
where id not in(select course_id from enrollments where course_id is not null);