USE MyFirstDB;

SELECT StudentName, Age FROM Students
WHERE Age > (SELECT AVG(Age) FROM Students);

SELECT CourseName, 
(SELECT COUNT(*) FROM Students
WHERE Students.CourseId = Courses.CourseId) AS TotalEarned
FROM Courses;

SELECT CourseName, COUNT(StudentName)
FROM Courses
LEFT JOIN Students
ON Courses.CourseId = Students.Courseid
GROUP BY CourseName;

SELECT StudentName, Age FROM Students
WHERE Age = (SELECT MIN(Age) FROM Students);

SELECT S.StudentName, S.Age
FROM Students S
LEFT JOIN Courses C
ON S.CourseId = C.CourseId
WHERE C.CourseId IS NULL;

SELECT StudentName, Age
FROM Students S
WHERE NOT EXISTS (SELECT * FROM Courses C WHERE S.CourseId = C.CourseId);

SELECT CourseName, CourseId FROM Courses C
WHERE NOT EXISTS (SELECT * FROM Students S WHERE S.CourseId = C.CourseId);

SELECT CourseName, TotalStudents
FROM 
(SELECT C.CourseName, COUNT(S.StudentId) AS TotalStudents
FROM Courses C
JOIN Students S ON C.CourseId = S.CourseId
GROUP BY C.CourseName) AS SUB
WHERE TotalStudents > 2;
