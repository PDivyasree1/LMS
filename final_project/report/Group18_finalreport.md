# Group 18 Final Project Report

## Database Design

### 1. Database Overview
**Objectives:**
The primary objective of this database is to support the operations of a Learning Management System (LMS). It aims to manage users (students, instructors, administrators), courses, academic terms, course offerings, enrollments, assessments (assignments, quizzes), submissions, and grades. The system ensures data integrity, facilitates efficient data retrieval for reporting, and enforces business rules related to academic processes.

**Scope:**
The database covers the core functionalities of an LMS:
-   **User Management:** Storing user profiles and roles.
-   **Course Management:** Cataloging courses and their details.
-   **Academic Calendar:** Managing terms and semesters.
-   **Course Scheduling:** linking courses to terms and instructors (Course Offerings).
-   **Enrollment:** Tracking student registrations in course sections.
-   **Content Management:** Organizing course modules and materials.
-   **Assessment & Grading:** Managing assignments, quizzes, student submissions, and recording grades.

### 2. User Requirements
-   **UR-1:** Manage student enrollments, including status (active, dropped, completed) and capacity validation.
-   **UR-2:** Store course details (codes, titles, descriptions, credits, departments).
-   **UR-3:** Support multiple academic terms with unique start/end dates.
-   **UR-4:** Manage assignment lifecycle (creation, submission, grading).
-   **UR-5:** Administer quizzes with various question types and automated scoring.
-   **UR-6:** Compute and store grades for assessments and final course grades.
-   **UR-7:** Implement role-based access control (Student, Instructor, Admin).
-   **UR-8:** Organize course materials into modules with sequencing.
-   **UR-9:** Track instructor assignments to courses.
-   **UR-10:** Preserve historical academic performance (transcripts).
-   **UR-11:** Track deadlines and identify late submissions.
-   **UR-12:** Facilitate grade distribution analysis and reporting.

### 3. Business Rules
-   **BR-1:** Enrollment Capacity: Courses have a maximum enrollment limit.
-   **BR-2:** Prerequisites: Students must meet prerequisites (enforced via application logic, supported by schema).
-   **BR-3:** Unique Enrollment: A student can enroll in a specific course offering only once.
-   **BR-4:** Instructor Assignment: Every course offering must have an instructor.
-   **BR-5:** Deadlines: Assignments and quizzes must have due dates.
-   **BR-6:** Grade Constraints: Numeric grades must be within valid ranges (e.g., 0-100).
-   **BR-7:** Submission Versioning: The system tracks multiple submissions; the last one is official unless specified.
-   **BR-8:** Grading Schemes: Final grades are calculated based on weighted assessments.
-   **BR-9:** Roles: Users must have at least one role.
-   **BR-10:** Term Association: A course offering belongs to exactly one term.
-   **BR-11:** Assessment Ownership: Assessments belong to a specific course offering.
-   **BR-12:** Enrollment Status: Valid status transitions (Pending -> Enrolled -> Completed/Dropped/Withdrawn).

### 4. Entity-Relationship Diagram (ERD)
*Note: Please refer to the ERD diagram in the Design Phase documentation for the visual representation.*

The ERD consists of 12 core entities:
-   **User**: Central entity for all persons.
-   **Course**: Catalog of courses.
-   **Term**: Academic periods.
-   **CourseOffering**: Intersection of Course, Term, and Instructor.
-   **Enrollment**: Intersection of User (Student) and CourseOffering.
-   **Assignment** & **Quiz**: Assessments linked to CourseOffering.
-   **Submission**: Student work for Assignments.
-   **QuizAttempt**: Student attempts for Quizzes.
-   **Module**: Content units within a CourseOffering.
-   **Material**: Resources within a Module.
-   **Grade**: Final outcome for an Enrollment.

### 5. Data Dictionary
(See `create_tables.sql` for precise definitions)

-   **User**: `UserID` (PK), `FirstName`, `LastName`, `Email`, `PasswordHash`, `Role`, `DateCreated`, `LastLogin`, `IsActive`.
-   **Course**: `CourseID` (PK), `CourseCode`, `CourseName`, `Description`, `CreditHours`, `Department`, `IsActive`.
-   **Term**: `TermID` (PK), `TermName`, `TermType`, `StartDate`, `EndDate`, `IsActive`.
-   **CourseOffering**: `OfferingID` (PK), `CourseID` (FK), `TermID` (FK), `InstructorID` (FK), `SectionNumber`, `MaxEnrollment`, `CurrentEnrollment`, `Schedule`, `Location`.
-   **Enrollment**: `EnrollmentID` (PK), `StudentID` (FK), `OfferingID` (FK), `EnrollmentDate`, `Status`, `DropDate`.
-   **Assignment**: `AssignmentID` (PK), `OfferingID` (FK), `Title`, `Description`, `MaxPoints`, `DueDate`, `WeightPercentage`, `AllowLateSubmission`, `CreatedDate`.
-   **Submission**: `SubmissionID` (PK), `AssignmentID` (FK), `StudentID` (FK), `SubmissionDate`, `FileURL`, `SubmissionText`, `Score`, `Feedback`, `IsLate`, `VersionNumber`, `GradedDate`, `GradedByID` (FK).
-   **Quiz**: `QuizID` (PK), `OfferingID` (FK), `Title`, `Description`, `MaxPoints`, `DueDate`, `TimeLimit`, `WeightPercentage`, `NumberOfAttempts`, `CreatedDate`.
-   **QuizAttempt**: `AttemptID` (PK), `QuizID` (FK), `StudentID` (FK), `AttemptNumber`, `StartTime`, `SubmitTime`, `Score`, `IsCompleted`, `ResponsesJSON`.
-   **Module**: `ModuleID` (PK), `OfferingID` (FK), `ModuleName`, `Description`, `SequenceNumber`, `StartDate`, `EndDate`.
-   **Material**: `MaterialID` (PK), `ModuleID` (FK), `Title`, `Description`, `ContentType`, `FileURL`, `SequenceNumber`, `UploadDate`.
-   **Grade**: `GradeID` (PK), `EnrollmentID` (FK), `NumericGrade`, `LetterGrade`, `GradeDate`, `Comments`.

## Database Implementation

### Entity Generation and Data Entry

The database was implemented using SQLite (compatible with standard SQL).

**Create Table Statements:**
Please see `final_project/code/create_tables.sql`.

**Insert Data Statements:**
Please see `final_project/code/insert_data.sql`.
-   Inserted 20+ records for main entities (User, Course, Term, CourseOffering, Enrollment, Assignment, Quiz).
-   Inserted 5+ records for other entities (Submission, QuizAttempt, Module, Material, Grade).

### Data Retrieval and Simple Reports

**Query 1: Average Grade per Course Offering**
*Statement:* Calculate and list the average numeric grade for each course offering, ordered by the average grade in descending order.
*SQL:*
```sql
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
```
*Result:*
See output in `final_project/code/run_db.py` execution results.

**Query 2: Students with Missing Assignments**
*Statement:* List the names of students enrolled in 'Introduction to Computer Science' (OfferingID 1) who have not submitted 'Assignment 1'.
*SQL:*
```sql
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
```
*Result:*
(Empty if all students submitted, or list of students).

**Query 3: Enrollment Count by Department and Term**
*Statement:* Count how many students are enrolled in courses offered by the 'Computer Science' department in the 'Fall 2023' term.
*SQL:*
```sql
SELECT
    c.Department,
    COUNT(e.StudentID) AS TotalEnrollment
FROM Enrollment e
JOIN CourseOffering co ON e.OfferingID = co.OfferingID
JOIN Course c ON co.CourseID = c.CourseID
JOIN Term t ON co.TermID = t.TermID
WHERE c.Department = 'Computer Science' AND t.TermName = 'Fall 2023'
GROUP BY c.Department;
```
*Result:*
Shows the total count.

**Query 4: Failing Students Report**
*Statement:* List the students and the course names where the student received a numeric grade less than 60.
*SQL:*
```sql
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
```
*Result:*
List of students with low grades.

**Query 5: Instructor Workload**
*Statement:* Report the total number of students each instructor is teaching in the 'Fall 2023' term.
*SQL:*
```sql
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
```
*Result:*
Table of instructors and their student counts.
