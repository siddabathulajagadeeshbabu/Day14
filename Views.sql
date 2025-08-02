use CollegeDB;

-- Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    email VARCHAR(50),
    major VARCHAR(50),
    enrollment_year INT
);

-- Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credit_hours INT,
    department VARCHAR(50)
);

-- Create StudentCourses table for enrollment
CREATE TABLE StudentCourses (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert sample data
INSERT INTO Students VALUES 
(1, 'John Doe', 'john@example.com', 'Computer Science', 2020),
(2, 'Jane Smith', 'jane@example.com', 'Mathematics', 2021),
(3, 'Mike Johnson', 'mike@example.com', 'Physics', 2020);

INSERT INTO Courses VALUES
(101, 'Database Systems', 3, 'CS'),
(102, 'Calculus II', 4, 'MATH'),
(103, 'Quantum Physics', 4, 'PHYSICS');

INSERT INTO StudentCourses VALUES
(1, 1, 101, 'Fall 2023', 'A'),
(2, 1, 102, 'Spring 2024', 'B'),
(3, 2, 102, 'Fall 2023', 'A'),
(4, 3, 103, 'Spring 2024', 'B+');

Select * From Students,Courses,StudentCourses;

--Simple view
CREATE VIEW CS_Students AS
SELECT Student_id,student_name,email
from students
where major = 'Computer Science';

Select * from CS_Students;

--Complex view (From multiple Table with Joins
Create VIEW dbo.StudentEnrollments AS
select s.Student_name,c.course_name,sc.semester,sc.grade
FROM dbo.Students s
Inner Join dbo.StudentCourses sc on s.student_id = sc.student_id
Inner Join dbo.Courses c on sc.course_id = c.course_id;

--Alter the table
alter view dbo.StudentEnrollments as select s.Student_name,c.course_name,sc.semester,sc.grade,c.credit_hours
from dbo.Students s
Inner Join dbo.StudentCourses sc on s.student_id = sc.student_id
Inner Join dbo.Courses c on sc.course_id = c.course_id;


select * from dbo.StudentEnrollments;

--create view  using update query
create view Stude as 
select student_id,student_name ,email
from Students;

update Stude
SET email='smith@gmail.com'
where student_name ='Jane Smith';

select * from Stude;

--Join and Inner Join they are exactly same ,So inner is used for clarity
--Query and Modify View
Select TOP 100 * FROM dbo.CS_Students;
select top 3 * from dbo.StudentEnrollments;

Select * from dbo.StudentEnrollments where grade = 'A';

--updating data through a view
BEGIN Transaction;
   UPDATE dbo.CS_Students
   SET email='John@Klu.in'
   where student_id = 1;

--verifying the update operation
Select * from dbo.CS_Students where student_id = 1;
ROLLBACK TRANSACTION --UNDOING THE CHANGES
--IRCTC servers,Insteadof doing every small changes in my main system,we have views that works as database
--where we can make local changes and later on when they are permanent they are updated in the main Database.
--Limitation with views:


--Attempting to update accomplex view using error handling
BEGIN TRY
   BEGIN TRANSACTION
    UPDATE dbo.StudentEnrollments
    SET Grade = 'A+'
    WHERE student_name = 'John Doe' AND course_name ='Database Systems';
   COMMIT TRANSACTION;
END TRY
BEGIN CATCH 
    ROLLBACK TRANSACTION;
    PRINT 'ERROR Occured...!!!' + ERROR_MESSAGE();
END CATCH;

--Altering a view (MSSQL uses CREATE OR ALTER in never version)
--for older versions, we need to DROP and CREATE

IF EXISTS (SELECT * FROM sys.views WHERE name = 'CS_Students' AND schema_ID =SCHEMA_ID('dbo'))
   DROP VIEW dbo.CS.Students;

--SAMPLE VIEW
CREATE VIEW dbo.CS_Student AS
SELECT student_id,student_name,email,enrollment_year
from dbo.students
where major = 'Computer Science';

select * from dbo.CS_Student;

--view Metadata in MS SQL
-- Get view Defination
SELECT OBJECT_DEFINITION(OBJECT_ID('dbo.CS_Student')) AS ViewDefinition;

--List all view in the database

SELECT name AS ViewName,create_Date,modify_date
FROM sys.views
WHERE is_ms_shipped = 0
ORDER BY name;