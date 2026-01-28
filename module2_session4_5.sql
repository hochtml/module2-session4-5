CREATE TABLE students (
studentId INT AUTO_INCREMENT PRIMARY KEY,
fullName VARCHAR (100) NOT NULL,
birthDate DATE NOT NULL,
gender VARCHAR (60) NOT NULL,
email VARCHAR (100)
);
INSERT INTO students (fullName, birthDate, gender, email)
VALUES 
('Tran Van A', '1995-01-01' ,'Nam' ,'nguyenvana@gmail.com'),
('Nguyen Thi B', '1995-12-10' ,'Nu', 'nghuyenthib@gmail.com'),
('Ha Van C', '1985-02-05' , 'Nam' , 'havanc@gmail.com'),
('Pham Thi D', '2005-10-07' , 'Nu' , 'phamthid@gmail.com'),
('Ngo Van E', '2003-11-01' , 'Nam', NULL),
('Nguyen Tuan K', '2009-01-06' , 'Nam', NULL);
;

SELECT * FROM students;
SELECT studentId, fullName, email FROM students;

UPDATE students
SET email = 'ngovane@gmail.com'
WHERE studentId = 5;
SELECT * FROM students;

DELETE FROM students
WHERE studentId = 3;
SELECT * FROM students;
SELECT fullName ,birthDate FROM students WHERE birthDate BETWEEN '2003-01-01' AND '2005-12-31';
SELECT fullName ,gender FROM students WHERE gender IN ('Nam','Nu');
SELECT fullName ,studentId FROM students WHERE studentId IN (1,4,5);
SELECT studentId, fullName ,birthDate FROM students;
SELECT * FROM students WHERE email IS NULL;
SELECT * FROM students WHERE email IS NOT NULL;
SELECT * FROM students WHERE fullName LIKE 'Ng%';
SELECT * FROM students WHERE gender <> 'Nam';