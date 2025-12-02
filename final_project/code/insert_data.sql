-- Insert 20 Users (Instructors and Students)
INSERT INTO User (FirstName, LastName, Email, PasswordHash, Role) VALUES
('Alice', 'Johnson', 'alice.johnson@university.edu', 'hash1', 'Instructor'),
('Bob', 'Smith', 'bob.smith@university.edu', 'hash2', 'Instructor'),
('Charlie', 'Brown', 'charlie.brown@university.edu', 'hash3', 'Instructor'),
('David', 'Williams', 'david.williams@university.edu', 'hash4', 'Instructor'),
('Eve', 'Davis', 'eve.davis@university.edu', 'hash5', 'Instructor'),
('Frank', 'Miller', 'frank.miller@student.university.edu', 'hash6', 'Student'),
('Grace', 'Wilson', 'grace.wilson@student.university.edu', 'hash7', 'Student'),
('Henry', 'Moore', 'henry.moore@student.university.edu', 'hash8', 'Student'),
('Ivy', 'Taylor', 'ivy.taylor@student.university.edu', 'hash9', 'Student'),
('Jack', 'Anderson', 'jack.anderson@student.university.edu', 'hash10', 'Student'),
('Kevin', 'Thomas', 'kevin.thomas@student.university.edu', 'hash11', 'Student'),
('Laura', 'Jackson', 'laura.jackson@student.university.edu', 'hash12', 'Student'),
('Mike', 'White', 'mike.white@student.university.edu', 'hash13', 'Student'),
('Nina', 'Harris', 'nina.harris@student.university.edu', 'hash14', 'Student'),
('Oliver', 'Martin', 'oliver.martin@student.university.edu', 'hash15', 'Student'),
('Paul', 'Thompson', 'paul.thompson@student.university.edu', 'hash16', 'Student'),
('Quinn', 'Garcia', 'quinn.garcia@student.university.edu', 'hash17', 'Student'),
('Rachel', 'Martinez', 'rachel.martinez@student.university.edu', 'hash18', 'Student'),
('Sam', 'Robinson', 'sam.robinson@student.university.edu', 'hash19', 'Student'),
('Tina', 'Clark', 'tina.clark@student.university.edu', 'hash20', 'Student'),
('Uma', 'Rodriguez', 'uma.rodriguez@student.university.edu', 'hash21', 'Student'),
('Victor', 'Lewis', 'victor.lewis@student.university.edu', 'hash22', 'Student'),
('Wendy', 'Lee', 'wendy.lee@student.university.edu', 'hash23', 'Student'),
('Xander', 'Walker', 'xander.walker@student.university.edu', 'hash24', 'Student'),
('Yara', 'Hall', 'yara.hall@student.university.edu', 'hash25', 'Student'),
('Zack', 'Allen', 'zack.allen@student.university.edu', 'hash26', 'Student');

-- Insert 20 Courses
INSERT INTO Course (CourseCode, CourseName, CreditHours, Department) VALUES
('CS101', 'Introduction to Computer Science', 3.0, 'Computer Science'),
('CS102', 'Data Structures', 3.0, 'Computer Science'),
('CS103', 'Algorithms', 3.0, 'Computer Science'),
('CS104', 'Database Systems', 3.0, 'Computer Science'),
('CS105', 'Computer Architecture', 3.0, 'Computer Science'),
('CS106', 'Operating Systems', 3.0, 'Computer Science'),
('CS107', 'Computer Networks', 3.0, 'Computer Science'),
('CS108', 'Software Engineering', 3.0, 'Computer Science'),
('CS109', 'Artificial Intelligence', 3.0, 'Computer Science'),
('CS110', 'Machine Learning', 3.0, 'Computer Science'),
('CS111', 'Web Development', 3.0, 'Computer Science'),
('CS112', 'Mobile App Development', 3.0, 'Computer Science'),
('CS113', 'Cybersecurity', 3.0, 'Computer Science'),
('CS114', 'Cloud Computing', 3.0, 'Computer Science'),
('CS115', 'Big Data Analytics', 3.0, 'Computer Science'),
('CS116', 'Human-Computer Interaction', 3.0, 'Computer Science'),
('CS117', 'Computer Graphics', 3.0, 'Computer Science'),
('CS118', 'Game Design', 3.0, 'Computer Science'),
('CS119', 'Robotics', 3.0, 'Computer Science'),
('CS120', 'Ethics in Computing', 3.0, 'Computer Science');

-- Insert 20 Terms
INSERT INTO Term (TermName, TermType, StartDate, EndDate) VALUES
('Fall 2023', 'Fall', '2023-08-20', '2023-12-15'),
('Spring 2024', 'Spring', '2024-01-15', '2024-05-10'),
('Summer 2024', 'Summer', '2024-06-01', '2024-08-10'),
('Fall 2024', 'Fall', '2024-08-20', '2024-12-15'),
('Spring 2025', 'Spring', '2025-01-15', '2025-05-10'),
('Summer 2025', 'Summer', '2025-06-01', '2025-08-10'),
('Fall 2025', 'Fall', '2025-08-20', '2025-12-15'),
('Spring 2026', 'Spring', '2026-01-15', '2026-05-10'),
('Summer 2026', 'Summer', '2026-06-01', '2026-08-10'),
('Fall 2026', 'Fall', '2026-08-20', '2026-12-15'),
('Spring 2027', 'Spring', '2027-01-15', '2027-05-10'),
('Summer 2027', 'Summer', '2027-06-01', '2027-08-10'),
('Fall 2027', 'Fall', '2027-08-20', '2027-12-15'),
('Spring 2028', 'Spring', '2028-01-15', '2028-05-10'),
('Summer 2028', 'Summer', '2028-06-01', '2028-08-10'),
('Fall 2028', 'Fall', '2028-08-20', '2028-12-15'),
('Spring 2029', 'Spring', '2029-01-15', '2029-05-10'),
('Summer 2029', 'Summer', '2029-06-01', '2029-08-10'),
('Fall 2029', 'Fall', '2029-08-20', '2029-12-15'),
('Spring 2030', 'Spring', '2030-01-15', '2030-05-10');

-- Insert 20 CourseOfferings
INSERT INTO CourseOffering (CourseID, TermID, InstructorID, SectionNumber, MaxEnrollment, Schedule, Location) VALUES
(1, 1, 1, '001', 50, 'MWF 9:00-10:00', 'Room 101'),
(1, 1, 2, '002', 50, 'TR 11:00-12:30', 'Room 102'),
(2, 1, 3, '001', 40, 'MWF 10:00-11:00', 'Room 103'),
(3, 1, 4, '001', 40, 'TR 13:00-14:30', 'Room 104'),
(4, 1, 5, '001', 35, 'MWF 14:00-15:00', 'Room 105'),
(5, 2, 1, '001', 45, 'MWF 9:00-10:00', 'Room 101'),
(6, 2, 2, '001', 45, 'TR 11:00-12:30', 'Room 102'),
(7, 2, 3, '001', 40, 'MWF 11:00-12:00', 'Room 103'),
(8, 2, 4, '001', 35, 'TR 14:00-15:30', 'Room 104'),
(9, 2, 5, '001', 30, 'MWF 13:00-14:00', 'Room 105'),
(10, 3, 1, '001', 25, 'Online', 'Virtual'),
(11, 3, 2, '001', 30, 'Online', 'Virtual'),
(12, 4, 3, '001', 40, 'MWF 10:00-11:00', 'Room 201'),
(13, 4, 4, '001', 40, 'TR 10:00-11:30', 'Room 202'),
(14, 4, 5, '001', 40, 'MWF 11:00-12:00', 'Room 203'),
(15, 5, 1, '001', 25, 'TR 13:00-14:30', 'Room 204'),
(16, 5, 2, '001', 30, 'MWF 14:00-15:00', 'Room 205'),
(17, 5, 3, '001', 25, 'TR 15:00-16:30', 'Room 206'),
(18, 6, 4, '001', 30, 'Online', 'Virtual'),
(19, 6, 5, '001', 30, 'Online', 'Virtual');

-- Insert 20 Enrollments
INSERT INTO Enrollment (StudentID, OfferingID, EnrollmentDate, Status) VALUES
(6, 1, '2023-08-15', 'Completed'),
(7, 1, '2023-08-15', 'Completed'),
(8, 1, '2023-08-16', 'Completed'),
(9, 2, '2023-08-16', 'Completed'),
(10, 2, '2023-08-16', 'Completed'),
(11, 3, '2023-08-15', 'Completed'),
(12, 3, '2023-08-15', 'Dropped'),
(13, 4, '2023-08-17', 'Completed'),
(14, 4, '2023-08-17', 'Completed'),
(15, 5, '2023-08-18', 'Completed'),
(16, 5, '2023-08-18', 'Withdrawn'),
(17, 6, '2024-01-10', 'Completed'),
(18, 6, '2024-01-11', 'Completed'),
(19, 7, '2024-01-10', 'Completed'),
(20, 8, '2024-01-12', 'Completed'),
(21, 9, '2024-01-13', 'Enrolled'),
(22, 10, '2024-05-25', 'Enrolled'),
(23, 11, '2024-05-25', 'Enrolled'),
(24, 12, '2024-08-15', 'Enrolled'),
(25, 12, '2024-08-15', 'Enrolled');

-- Insert 20 Assignments
INSERT INTO Assignment (OfferingID, Title, MaxPoints, DueDate, WeightPercentage) VALUES
(1, 'Assignment 1', 100, '2023-09-15', 10.0),
(1, 'Assignment 2', 100, '2023-10-15', 10.0),
(1, 'Final Project', 200, '2023-12-01', 30.0),
(2, 'Essay 1', 50, '2023-09-20', 15.0),
(2, 'Essay 2', 50, '2023-11-20', 15.0),
(3, 'Lab 1', 20, '2023-09-01', 5.0),
(3, 'Lab 2', 20, '2023-09-15', 5.0),
(3, 'Lab 3', 20, '2023-10-01', 5.0),
(3, 'Lab 4', 20, '2023-10-15', 5.0),
(4, 'Database Design', 100, '2023-10-10', 20.0),
(4, 'SQL Queries', 100, '2023-11-10', 20.0),
(5, 'Architecture Diagram', 50, '2023-09-30', 10.0),
(6, 'Process Scheduling', 100, '2024-02-15', 20.0),
(7, 'Packet Tracer', 100, '2024-03-01', 20.0),
(8, 'Requirements Doc', 100, '2024-02-20', 20.0),
(9, 'Neural Net Impl', 100, '2024-04-01', 25.0),
(10, 'Model Training', 100, '2024-07-01', 30.0),
(12, 'Web App Phase 1', 100, '2024-09-15', 15.0),
(12, 'Web App Phase 2', 100, '2024-10-15', 15.0),
(12, 'Web App Final', 200, '2024-12-01', 30.0);

-- Insert 20 Quizzes
INSERT INTO Quiz (OfferingID, Title, MaxPoints, DueDate, WeightPercentage) VALUES
(1, 'Quiz 1', 20, '2023-09-30', 5.0),
(1, 'Quiz 2', 20, '2023-10-30', 5.0),
(1, 'Midterm', 100, '2023-10-20', 20.0),
(1, 'Final Exam', 100, '2023-12-10', 20.0),
(2, 'Quiz 1', 10, '2023-09-10', 5.0),
(2, 'Midterm', 50, '2023-10-15', 25.0),
(3, 'Quiz 1', 20, '2023-09-25', 10.0),
(3, 'Final Exam', 100, '2023-12-05', 30.0),
(4, 'Quiz 1', 25, '2023-09-25', 5.0),
(4, 'Midterm', 100, '2023-10-25', 25.0),
(5, 'Quiz 1', 30, '2023-10-05', 10.0),
(6, 'OS Quiz 1', 50, '2024-02-10', 10.0),
(6, 'OS Midterm', 100, '2024-03-10', 30.0),
(7, 'Network Quiz', 50, '2024-02-25', 15.0),
(8, 'SE Quiz 1', 30, '2024-02-15', 10.0),
(9, 'AI Quiz 1', 50, '2024-03-15', 10.0),
(10, 'ML Quiz', 50, '2024-06-15', 15.0),
(12, 'HTML/CSS Quiz', 50, '2024-09-10', 5.0),
(12, 'JS Quiz', 50, '2024-10-01', 5.0),
(12, 'Backend Quiz', 50, '2024-11-01', 5.0);

-- Insert 10 Submissions
INSERT INTO Submission (AssignmentID, StudentID, SubmissionText, Score, IsLate) VALUES
(1, 6, 'My submission text', 95.0, 0),
(1, 7, 'My submission text', 88.0, 0),
(1, 8, 'My submission text', 92.0, 1),
(2, 6, 'My submission text', 90.0, 0),
(3, 6, 'Project link...', 190.0, 0),
(4, 9, 'Essay content...', 45.0, 0),
(4, 10, 'Essay content...', 48.0, 0),
(10, 13, 'ERD attached', 95.0, 0),
(10, 14, 'ERD attached', 85.0, 0),
(18, 24, 'Phase 1 code', 98.0, 0);

-- Insert 10 QuizAttempts
INSERT INTO QuizAttempt (QuizID, StudentID, AttemptNumber, StartTime, SubmitTime, Score, IsCompleted) VALUES
(1, 6, 1, '2023-09-30 10:00:00', '2023-09-30 10:45:00', 18.0, 1),
(1, 7, 1, '2023-09-30 10:00:00', '2023-09-30 10:40:00', 19.0, 1),
(3, 6, 1, '2023-10-20 09:00:00', '2023-10-20 10:30:00', 88.0, 1),
(3, 7, 1, '2023-10-20 09:00:00', '2023-10-20 10:25:00', 92.0, 1),
(3, 8, 1, '2023-10-20 09:00:00', '2023-10-20 10:30:00', 75.0, 1),
(5, 9, 1, '2023-09-10 14:00:00', '2023-09-10 14:15:00', 9.0, 1),
(9, 13, 1, '2023-09-25 11:00:00', '2023-09-25 11:30:00', 22.0, 1),
(12, 17, 1, '2024-02-10 10:00:00', '2024-02-10 10:50:00', 45.0, 1),
(18, 24, 1, '2024-09-10 09:00:00', '2024-09-10 09:30:00', 48.0, 1),
(18, 25, 1, '2024-09-10 09:00:00', '2024-09-10 09:35:00', 42.0, 1);

-- Insert 10 Modules
INSERT INTO Module (OfferingID, ModuleName, SequenceNumber) VALUES
(1, 'Week 1: Introduction', 1),
(1, 'Week 2: Basics', 2),
(1, 'Week 3: Advanced Topics', 3),
(2, 'Week 1: Linked Lists', 1),
(2, 'Week 2: Stacks and Queues', 2),
(3, 'Week 1: Sorting', 1),
(4, 'Week 1: ER Models', 1),
(4, 'Week 2: Normalization', 2),
(12, 'Week 1: HTML5', 1),
(12, 'Week 2: CSS3', 2);

-- Insert 10 Materials
INSERT INTO Material (ModuleID, Title, ContentType, SequenceNumber) VALUES
(1, 'Syllabus', 'PDF', 1),
(1, 'Lecture 1 Slides', 'PDF', 2),
(2, 'Lecture 2 Slides', 'PDF', 1),
(3, 'Reading Material', 'Link', 1),
(4, 'Code Example 1', 'Document', 1),
(7, 'Sorting Visualization', 'Video', 1),
(8, 'ERD Guide', 'PDF', 1),
(9, 'Normalization Rules', 'Document', 1),
(10, 'HTML Cheat Sheet', 'Image', 1),
(11, 'CSS Selectors', 'Link', 1);

-- Insert 10 Grades
INSERT INTO Grade (EnrollmentID, NumericGrade, LetterGrade, GradeDate) VALUES
(1, 95.0, 'A', '2023-12-20'),
(2, 88.0, 'B+', '2023-12-20'),
(3, 75.0, 'C+', '2023-12-20'),
(4, 92.0, 'A-', '2023-12-20'),
(5, 85.0, 'B', '2023-12-20'),
(6, 90.0, 'A-', '2023-12-20'),
(8, 89.0, 'B+', '2023-12-20'),
(9, 94.0, 'A', '2023-12-20'),
(10, 82.0, 'B-', '2023-12-20'),
(15, 91.0, 'A-', '2023-12-22');
