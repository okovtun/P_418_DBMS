--SQLQuery5 - ALL IN ONE.sql


CREATE DATABASE P_418_DDL_ALL_IN_ONE
ON
(
	NAME		=	P_418_DDL_ALL_IN_ONE,
	FILENAME	=	'D:\Microsoft SQL Server\MSSQL14.SQLEXPRESS\MSSQL\DATA\P_418_DDL_ALL_IN_ONE.mdf',
	SIZE		=	8MB,
	MAXSIZE		=	512MB,
	FILEGROWTH	=	8MB
)
LOG ON
(
	NAME		=	P_418_DDL_ALL_IN_ONE_log,
	FILENAME	=	'D:\Microsoft SQL Server\MSSQL14.SQLEXPRESS\MSSQL\DATA\P_418_DDL_ALL_IN_ONE_log.ldf',
	SIZE		=	8MB,
	MAXSIZE		=	512MB,
	FILEGROWTH	=	8MB
);
GO	--Применить

USE P_418_DDL_ALL_IN_ONE;

CREATE TABLE Directions
(
	direction_id	TINYINT			PRIMARY KEY,
	direction_name	NVARCHAR(150)	NOT NULL
);

CREATE TABLE Groups
(
	group_id		INT				PRIMARY KEY		IDENTITY(1,1),
	group_name		NVARCHAR(10)	NOT NULL,
	start_date		DATE			NOT NULL,
	start_time		TIME(0)			NOT NULL,
	learning_days	TINYINT			NOT NULL,
	direction		TINYINT			NOT NULL
	CONSTRAINT	FK_Groups_Direction	FOREIGN KEY REFERENCES	Directions(direction_id)
);

CREATE TABLE Students
(
	student_id		INT				PRIMARY KEY		IDENTITY(1,1),
	last_name		NVARCHAR(50)	NOT NULL,
	first_name		NVARCHAR(50)	NOT NULL,
	middle_name		NVARCHAR(50)		NULL,
	birth_date		DATE			NOT NULL,
	[group]			INT				NOT NULL
	CONSTRAINT	FK_Students_Group	FOREIGN KEY  REFERENCES	Groups(group_id)
);

-----------------------------------------------------------------------------------

CREATE TABLE Teachers
(
	teacher_id		INT				PRIMARY KEY		IDENTITY(1,1),
	last_name		NVARCHAR(50)	NOT NULL,
	first_name		NVARCHAR(50)	NOT NULL,
	middle_name		NVARCHAR(50)	NULL,
	birth_name		DATE			NOT NULL,
	work_since		DATE			NOT NULL,
	rate			INT				NOT NULL
);
CREATE TABLE Disciplines
(
	discipline_id		SMALLINT				PRIMARY KEY,
	discipline_name		NVARCHAR(150)			NOT NULL,
	number_of_lessons	TINYINT					NOT NULL
);

CREATE TABLE TeachersDisciplinesRelation
(
	teacher		INT			CONSTRAINT FK_TDR_Teachers		FOREIGN KEY REFERENCES Teachers(teacher_id),
	discipline	SMALLINT	CONSTRAINT FK_TDR_Disciplines	FOREIGN KEY REFERENCES Disciplines(discipline_id),
	PRIMARY KEY(teacher, discipline)
);

CREATE TABLE DisciplinesDirectionsRelation
(
	discipline	SMALLINT,
	direction	TINYINT,
	PRIMARY KEY(discipline, direction),
	CONSTRAINT FK_DDR_Disciplines	FOREIGN KEY (discipline) REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_DDR_Directions	FOREIGN KEY (direction)  REFERENCES Directions(direction_id)
);

CREATE TABLE RequiredDisciplines
(
	discipline				SMALLINT,
	required_discipline		SMALLINT,
	PRIMARY KEY(discipline, required_discipline),
	CONSTRAINT FK_RD_Discipline				FOREIGN KEY (discipline)				REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_RD_RequiredDiscipline		FOREIGN KEY (required_discipline)		REFERENCES Disciplines(discipline_id)
);

CREATE TABLE DependentDisciplines
(
	discipline				SMALLINT,
	dependent_discipline	SMALLINT,
	PRIMARY KEY(discipline,dependent_discipline),
	CONSTRAINT FK_DD_Discipline				FOREIGN KEY (discipline)				REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_DD_DependentDiscipline	FOREIGN KEY	(dependent_discipline)		REFERENCES Disciplines(discipline_id)
);
-----------------------------------------------------------------------------------

CREATE TABLE Schedule
(
	lesson_id		INT			PRIMARY KEY,
	[group]			INT			NOT NULL	CONSTRAINT FK_Schedule_Groups		FOREIGN KEY		REFERENCES Groups(group_id),
	discipline		SMALLINT	NOT NULL	CONSTRAINT FK_Schedule_Disicpline	FOREIGN KEY		REFERENCES Disciplines(discipline_id),
	teacher			INT			NOT NULL	CONSTRAINT FK_Schedule_Teachers		FOREIGN KEY		REFERENCES Teachers(teacher_id),
	[date]			DATE		NOT NULL,
	[time]			TIME		NOT NULL,
	spent			BIT			NOT NULL,
);

CREATE TABLE Attendance
(
	PRIMARY KEY(student, lesson),
	student			INT			CONSTRAINT FK_Attendance_Students FOREIGN KEY REFERENCES Students(student_id),
	lesson			INT			CONSTRAINT FK_Attendance_Schedule FOREIGN KEY REFERENCES Schedule(lesson_id),
	grade_1			TINYINT		CONSTRAINT CK_Grade_1 CHECK		(grade_1 > 0 AND grade_1 <= 12),
	grade_2			TINYINT		CONSTRAINT CK_Grade_2 CHECK		(grade_2 > 0 AND grade_2 <= 12)
);

CREATE TABLE HomeWorks
(
	lesson				INT		PRIMARY KEY
	CONSTRAINT FK_HomeWorks_Lessons		FOREIGN KEY REFERENCES Schedule(lesson_id),
	[data]				VARBINARY(8000),
	[URL]				NVARCHAR(512),
	days_to_complete	TINYINT		DEFAULT 10,
	CONSTRAINT CK_HW_DATA_URL CHECK ([data] != NULL OR [URL] != NULL)
);

CREATE TABLE HWresults
(
PRIMARY KEY(student,home_work),
	student		INT		CONSTRAINT FK_HWR_Students FOREIGN KEY REFERENCES Students(student_id),
	home_work	INT		CONSTRAINT FK_HWR_HomeWorks FOREIGN KEY REFERENCES HomeWorks(lesson),
	[data]		VARBINARY(MAX),
	[URL]		NVARCHAR(512),
	upload_time	DATETIME2(0)	NOT NULL,
	grade		TINYINT	
	CONSTRAINT CK_HWR_Grade		CHECK (grade > 0 AND grade <= 12),
	CONSTRAINT HWR_data_URL		CHECK ([data] != NULL OR [URL] != NULL)
);

CREATE TABLE Exams
(
PRIMARY KEY(student, teacher, discipline),
	student		INT			CONSTRAINT FK_Exams_Students		FOREIGN KEY REFERENCES Students(student_id),
	teacher		INT			CONSTRAINT FK_Exams_Teachers		FOREIGN KEY REFERENCES Teachers(teacher_id),
	discipline	SMALLINT	CONSTRAINT FK_Exams_Disciplines		FOREIGN KEY REFERENCES Disciplines(discipline_id),
	grade		TINYINT		CONSTRAINT CK_Exmas_Grade			CHECK (grade > 0 AND grade <= 12),
	[date]		DATE		
	
);