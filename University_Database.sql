-- University.dbo.Professor definition

-- Drop table

-- DROP TABLE University.dbo.Professor;

CREATE TABLE University.dbo.Professor (
	Professor_ID int NOT NULL,
	ProfessorName nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	CONSTRAINT Professor_PK PRIMARY KEY (Professor_ID)
);


-- University.dbo.Student definition

-- Drop table

-- DROP TABLE University.dbo.Student;

CREATE TABLE University.dbo.Student (
	Student_ID int NOT NULL,
	StudentName nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	StudentBirth date NULL,
	IsMale bit NULL,
	CONSTRAINT Student_PK PRIMARY KEY (Student_ID)
);


-- University.dbo.Course definition

-- Drop table

-- DROP TABLE University.dbo.Course;

CREATE TABLE University.dbo.Course (
	Course_ID int NOT NULL,
	CourseName nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	Professor_ID int NULL,
	CONSTRAINT Course_PK PRIMARY KEY (Course_ID),
	CONSTRAINT Course_Professor_FK FOREIGN KEY (Professor_ID) REFERENCES University.dbo.Professor(Professor_ID)
);


-- University.dbo.Assigned definition

-- Drop table

-- DROP TABLE University.dbo.Assigned;

CREATE TABLE University.dbo.Assigned (
	Student_ID int NOT NULL,
	Course_ID int NOT NULL,
	Note nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	CONSTRAINT Assigned_PK PRIMARY KEY (Student_ID,Course_ID),
	CONSTRAINT Assigned_Course_FK FOREIGN KEY (Course_ID) REFERENCES University.dbo.Course(Course_ID),
	CONSTRAINT Assigned_Student_FK FOREIGN KEY (Student_ID) REFERENCES University.dbo.Student(Student_ID)
);