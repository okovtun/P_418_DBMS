--SQLQuery2 - GetNextLearningDate.sql
SET DATEFIRST 1;
USE P_418_Import;
GO

CREATE OR ALTER FUNCTION GetNextLearningDate
(
	@group_name		AS	NVARCHAR(10),
	@date			AS	DATE = N'1900-01-01'
)RETURNS	DATE
AS
BEGIN
	DECLARE @group_id	AS	INT		=	(SELECT group_id FROM Groups WHERE group_name=@group_name);
	IF @date = N'1900-01-01' SET @date = IIF --Тернарный оператор
	(
		(SELECT MAX([date])	FROM Schedule	WHERE [group]=@group_id) IS NOT NULL,
		(SELECT MAX([date])	FROM Schedule	WHERE [group]=@group_id),
		(SELECT [start_date] FROM Groups	WHERE group_id=@group_id)
	);
	DECLARE @day		AS	SMALLINT	=	DATEPART(WEEKDAY, @date);
	DECLARE @next_day	AS	SMALLINT	=	dbo.GetNextLearningDay(@group_name, @date);
	DECLARE @interval	AS	SMALLINT	=	@next_day-@day;
	IF @interval <= 0	SET @interval=7+@interval;
	RETURN DATEADD(DAY, @interval, @date);
END