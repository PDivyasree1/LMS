-- Query 1: Calculate the average grade for each course offering
-- "Calculate and list the average numeric grade for each course offering, ordered by the average grade in descending order."
SELECT
    c.CourseName,
    t.TermName,
    co.SectionNumber,
    AVG(g.NumericGrade) AS AverageGrade
FROM Grade g
JOIN Enrollment e ON g.EnrollmentID = e.EnrollmentID
JOIN CourseOffering co ON e.OfferingID = co.OfferingID
JOIN Course c ON co.CourseID = c.CourseID
JOIN Term t ON co.TermID = t.TermID
GROUP BY co.OfferingID
ORDER BY AverageGrade DESC;

-- Query 2: Find students who have not submitted a specific assignment
-- "List the names of students enrolled in 'Introduction to Computer Science' (OfferingID 1) who have not submitted 'Assignment 1'."
SELECT
    u.FirstName,
    u.LastName,
    u.Email
FROM User u
JOIN Enrollment e ON u.UserID = e.StudentID
WHERE e.OfferingID = 1
AND u.UserID NOT IN (
    SELECT s.StudentID
    FROM Submission s
    JOIN Assignment a ON s.AssignmentID = a.AssignmentID
    WHERE a.Title = 'Assignment 1' AND a.OfferingID = 1
);

-- Query 3: Count the number of students enrolled in each department's courses for a specific term
-- "Count how many students are enrolled in courses offered by the 'Computer Science' department in the 'Fall 2023' term."
SELECT
    c.Department,
    COUNT(e.StudentID) AS TotalEnrollment
FROM Enrollment e
JOIN CourseOffering co ON e.OfferingID = co.OfferingID
JOIN Course c ON co.CourseID = c.CourseID
JOIN Term t ON co.TermID = t.TermID
WHERE c.Department = 'Computer Science' AND t.TermName = 'Fall 2023'
GROUP BY c.Department;

-- Query 4: Identify students with a failing grade (assuming < 60) in any course
-- "List the students and the course names where the student received a numeric grade less than 60."
SELECT
    u.FirstName,
    u.LastName,
    c.CourseName,
    g.NumericGrade
FROM Grade g
JOIN Enrollment e ON g.EnrollmentID = e.EnrollmentID
JOIN User u ON e.StudentID = u.UserID
JOIN CourseOffering co ON e.OfferingID = co.OfferingID
JOIN Course c ON co.CourseID = c.CourseID
WHERE g.NumericGrade < 60;

-- Query 5: Instructor Workload Report (Number of students taught per term)
-- "Report the total number of students each instructor is teaching in the 'Fall 2023' term."
SELECT
    u.FirstName,
    u.LastName,
    COUNT(e.EnrollmentID) as TotalStudents
FROM User u
JOIN CourseOffering co ON u.UserID = co.InstructorID
JOIN Term t ON co.TermID = t.TermID
LEFT JOIN Enrollment e ON co.OfferingID = e.OfferingID
WHERE t.TermName = 'Fall 2023'
GROUP BY u.UserID;
