--SQLQuery4 - SELECT Teachers and Disciplines.sql
USE P_418_Import;

SELECT
		[Преподаватель]		=	FORMATMESSAGE(N'%s %s %s', last_name, first_name,middle_name),

FROM	Teachers,Disciplines,TeachersDisciplinesRelation