-- 1. User
CREATE TABLE User (
    UserID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Role VARCHAR(20) NOT NULL CHECK (Role IN ('Student', 'Instructor', 'TA', 'Admin')),
    DateCreated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    LastLogin TIMESTAMP,
    IsActive BOOLEAN NOT NULL DEFAULT 1
);

-- 2. Course
CREATE TABLE Course (
    CourseID INTEGER PRIMARY KEY AUTOINCREMENT,
    CourseCode VARCHAR(20) NOT NULL UNIQUE,
    CourseName VARCHAR(200) NOT NULL,
    Description TEXT,
    CreditHours DECIMAL(3,1) NOT NULL CHECK (CreditHours > 0),
    Department VARCHAR(100) NOT NULL,
    IsActive BOOLEAN NOT NULL DEFAULT 1
);

-- 3. Term
CREATE TABLE Term (
    TermID INTEGER PRIMARY KEY AUTOINCREMENT,
    TermName VARCHAR(50) NOT NULL UNIQUE,
    TermType VARCHAR(20) NOT NULL CHECK (TermType IN ('Fall', 'Spring', 'Summer', 'Winter')),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    IsActive BOOLEAN NOT NULL DEFAULT 1,
    CHECK (EndDate > StartDate)
);

-- 4. CourseOffering
CREATE TABLE CourseOffering (
    OfferingID INTEGER PRIMARY KEY AUTOINCREMENT,
    CourseID INTEGER NOT NULL,
    TermID INTEGER NOT NULL,
    InstructorID INTEGER NOT NULL,
    SectionNumber VARCHAR(10) NOT NULL,
    MaxEnrollment INTEGER NOT NULL CHECK (MaxEnrollment > 0),
    CurrentEnrollment INTEGER NOT NULL DEFAULT 0 CHECK (CurrentEnrollment >= 0),
    Schedule VARCHAR(100),
    Location VARCHAR(100),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    FOREIGN KEY (TermID) REFERENCES Term(TermID),
    FOREIGN KEY (InstructorID) REFERENCES User(UserID),
    UNIQUE (CourseID, TermID, SectionNumber)
);

-- 5. Enrollment
CREATE TABLE Enrollment (
    EnrollmentID INTEGER PRIMARY KEY AUTOINCREMENT,
    StudentID INTEGER NOT NULL,
    OfferingID INTEGER NOT NULL,
    EnrollmentDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(20) NOT NULL DEFAULT 'Enrolled' CHECK (Status IN ('Enrolled', 'Dropped', 'Completed', 'Withdrawn')),
    DropDate TIMESTAMP,
    FOREIGN KEY (StudentID) REFERENCES User(UserID),
    FOREIGN KEY (OfferingID) REFERENCES CourseOffering(OfferingID),
    UNIQUE (StudentID, OfferingID)
);

-- 6. Assignment
CREATE TABLE Assignment (
    AssignmentID INTEGER PRIMARY KEY AUTOINCREMENT,
    OfferingID INTEGER NOT NULL,
    Title VARCHAR(200) NOT NULL,
    Description TEXT,
    MaxPoints DECIMAL(5,2) NOT NULL CHECK (MaxPoints > 0),
    DueDate TIMESTAMP NOT NULL,
    WeightPercentage DECIMAL(5,2) NOT NULL CHECK (WeightPercentage >= 0 AND WeightPercentage <= 100),
    AllowLateSubmission BOOLEAN NOT NULL DEFAULT 1,
    CreatedDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (OfferingID) REFERENCES CourseOffering(OfferingID)
);

-- 7. Submission
CREATE TABLE Submission (
    SubmissionID INTEGER PRIMARY KEY AUTOINCREMENT,
    AssignmentID INTEGER NOT NULL,
    StudentID INTEGER NOT NULL,
    SubmissionDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FileURL VARCHAR(500),
    SubmissionText TEXT,
    Score DECIMAL(5,2) CHECK (Score >= 0),
    Feedback TEXT,
    IsLate BOOLEAN NOT NULL DEFAULT 0,
    VersionNumber INTEGER NOT NULL DEFAULT 1,
    GradedDate TIMESTAMP,
    GradedByID INTEGER,
    FOREIGN KEY (AssignmentID) REFERENCES Assignment(AssignmentID),
    FOREIGN KEY (StudentID) REFERENCES User(UserID),
    FOREIGN KEY (GradedByID) REFERENCES User(UserID)
);

-- 8. Quiz
CREATE TABLE Quiz (
    QuizID INTEGER PRIMARY KEY AUTOINCREMENT,
    OfferingID INTEGER NOT NULL,
    Title VARCHAR(200) NOT NULL,
    Description TEXT,
    MaxPoints DECIMAL(5,2) NOT NULL CHECK (MaxPoints > 0),
    DueDate TIMESTAMP NOT NULL,
    TimeLimit INTEGER CHECK (TimeLimit > 0),
    WeightPercentage DECIMAL(5,2) NOT NULL CHECK (WeightPercentage >= 0 AND WeightPercentage <= 100),
    NumberOfAttempts INTEGER NOT NULL DEFAULT 1 CHECK (NumberOfAttempts > 0),
    CreatedDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (OfferingID) REFERENCES CourseOffering(OfferingID)
);

-- 9. QuizAttempt
CREATE TABLE QuizAttempt (
    AttemptID INTEGER PRIMARY KEY AUTOINCREMENT,
    QuizID INTEGER NOT NULL,
    StudentID INTEGER NOT NULL,
    AttemptNumber INTEGER NOT NULL CHECK (AttemptNumber > 0),
    StartTime TIMESTAMP NOT NULL,
    SubmitTime TIMESTAMP,
    Score DECIMAL(5,2) CHECK (Score >= 0),
    IsCompleted BOOLEAN NOT NULL DEFAULT 0,
    ResponsesJSON TEXT,
    FOREIGN KEY (QuizID) REFERENCES Quiz(QuizID),
    FOREIGN KEY (StudentID) REFERENCES User(UserID),
    UNIQUE (QuizID, StudentID, AttemptNumber)
);

-- 10. Module
CREATE TABLE Module (
    ModuleID INTEGER PRIMARY KEY AUTOINCREMENT,
    OfferingID INTEGER NOT NULL,
    ModuleName VARCHAR(200) NOT NULL,
    Description TEXT,
    SequenceNumber INTEGER NOT NULL CHECK (SequenceNumber > 0),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (OfferingID) REFERENCES CourseOffering(OfferingID),
    UNIQUE (OfferingID, SequenceNumber)
);

-- 11. Material
CREATE TABLE Material (
    MaterialID INTEGER PRIMARY KEY AUTOINCREMENT,
    ModuleID INTEGER NOT NULL,
    Title VARCHAR(200) NOT NULL,
    Description TEXT,
    ContentType VARCHAR(20) NOT NULL CHECK (ContentType IN ('Document', 'Video', 'Link', 'PDF', 'Image')),
    FileURL VARCHAR(500),
    SequenceNumber INTEGER NOT NULL CHECK (SequenceNumber > 0),
    UploadDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID),
    UNIQUE (ModuleID, SequenceNumber)
);

-- 12. Grade
CREATE TABLE Grade (
    GradeID INTEGER PRIMARY KEY AUTOINCREMENT,
    EnrollmentID INTEGER NOT NULL UNIQUE,
    NumericGrade DECIMAL(5,2) CHECK (NumericGrade >= 0 AND NumericGrade <= 100),
    LetterGrade VARCHAR(5),
    GradeDate TIMESTAMP,
    Comments TEXT,
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollment(EnrollmentID)
);
