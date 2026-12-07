USE StudentManagementSystem;

INSERT INTO Student
(StudentID, FirstName, LastName, DateOfBirth, Gender, Email, Phone)
VALUES
(1, 'Amit', 'Kumar', '2003-05-15', 'Male', 'amit@gmail.com', '9876543210'),
(2, 'Priya', 'Sharma', '2002-08-20', 'Female', 'priya@gmail.com', '9876543211'),
(3, 'Rahul', 'Das', '2003-01-10', 'Male', 'rahul@gmail.com', '9876543212'),
(4, 'Sneha', 'Roy', '2002-11-25', 'Female', 'sneha@gmail.com', '9876543213'),
(5, 'Arjun', 'Singh', '2003-07-05', 'Male', 'arjun@gmail.com', '9876543214');

INSERT INTO Course
(CourseID, CourseTitle, Credits)
VALUES
(101, 'Database Management System', 4),
(102, 'Computer Networks', 3),
(103, 'Operating Systems', 4),
(104, 'Software Engineering', 3),
(105, 'Web Technology', 3);

INSERT INTO Instructor
(InstructorID, FirstName, LastName, Email)
VALUES
(201, 'Ramesh', 'Sharma', 'ramesh@gmail.com'),
(202, 'Anita', 'Das', 'anita@gmail.com'),
(203, 'Sanjay', 'Roy', 'sanjay@gmail.com'),
(204, 'Neha', 'Singh', 'neha@gmail.com'),
(205, 'Amit', 'Paul', 'amit.paul@gmail.com');

INSERT INTO Enrollment
(EnrollmentID, EnrollmentDate, StudentID, CourseID, InstructorID)
VALUES
(301, '2026-01-10', 1, 101, 201),
(302, '2026-01-11', 2, 102, 202),
(303, '2026-01-12', 3, 103, 203),
(304, '2026-01-13', 4, 104, 204),
(305, '2026-01-14', 5, 105, 205);

INSERT INTO Score
(ScoreID, CourseID, StudentID, DateOfExam, CreditObtained)
VALUES
(401, 101, 1, '2026-03-10', 85),
(402, 102, 2, '2026-03-11', 78),
(403, 103, 3, '2026-03-12', 90),
(404, 104, 4, '2026-03-13', 82),
(405, 105, 5, '2026-03-14', 88);
CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY,
    StudentID INT,
    FeedbackDate DATE,
    InstructorName VARCHAR(100),
    Feedback TEXT,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
);

INSERT INTO Feedback
(FeedbackID, StudentID, FeedbackDate, InstructorName, Feedback)
VALUES
(501, 1, '2026-03-20', 'Ramesh Sharma', 'Excellent performance'),
(502, 2, '2026-03-20', 'Anita Das', 'Very good performance'),
(503, 3, '2026-03-21', 'Sanjay Roy', 'Good understanding of the subject'),
(504, 4, '2026-03-21', 'Neha Singh', 'Good performance'),
(505, 5, '2026-03-22', 'Amit Paul', 'Excellent work');

SELECT * FROM Feedback;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Instructor;
SELECT * FROM Enrollment;
SELECT * FROM Score;
