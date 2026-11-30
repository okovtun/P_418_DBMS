--SQLQuery3 - CREATE Disciplines.sql
USE P_418_DDL;

CREATE TABLE Disciplines
(
	discipline_id		SMALLINT		PRIMARY KEY,
	discipline_name		NVARCHAR(150)	NOT NULL,
	number_of_lessons	TINYINT			NOT NULL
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
	PRIMARY KEY(discipline,direction),
	CONSTRAINT FK_DDR_Disciplines	FOREIGN KEY(discipline)	REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_DDR_Directions	FOREIGN KEY(direction)	REFERENCES Directions(direction_id)
);

CREATE TABLE RequiredDisciplines
(
	discipline				SMALLINT,
	required_discipline		SMALLINT,
	PRIMARY KEY(discipline, required_discipline),
	CONSTRAINT FK_RD_Discipline				FOREIGN KEY(discipline)				REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_RD_RequiredDiscipline		FOREIGN KEY(required_discipline)	REFERENCES Disciplines(discipline_id)
);

CREATE TABLE DependentDisciplines
(
	discipline				SMALLINT,
	dependent_discipline	SMALLINT,
	PRIMARY KEY(discipline,dependent_discipline),
	CONSTRAINT FK_DD_Discipline				FOREIGN KEY(discipline)				REFERENCES Disciplines(discipline_id),
	CONSTRAINT FK_DD_DependentDiscipline	FOREIGN KEY(dependent_discipline)	REFERENCES Disciplines(discipline_id)
);