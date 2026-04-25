CREATE DATABASE COURSE_SEARCH;
USE COURSE_SEARCH;

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10,2),
    instructor_id INT
);

INSERT INTO Courses (id, title, price, instructor_id) VALUES
(1, 'SQL Cơ Bản', 100.00, 5),
(2, 'Python Cơ Bản', 150.00, 2),
(3, 'Java Cơ Bản', 200.00, 3),
(4, 'SQL Nâng Cao', 100.00, 4),
(5, 'SQL Mastery', 120.00, 5),
(6, 'Data Analysis', 150.00, 5);


SELECT title,price
FROM Courses
WHERE price IN ( SELECT price FROM Courses WHERE instructor_id = 5);

-- Nguyên nhân gây ra dòng lỗi đỏ chót: "Subquery returns more than 1 row" là dấu = chỉ dùng khi kết quả trả về 1 giá trị => Sửa lại thành IN.