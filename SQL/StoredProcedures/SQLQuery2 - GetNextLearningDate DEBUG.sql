--SQLQuery2 - GetNextLearningDate	DEBUG
SET DATEFIRST 1;
USE P_418_Import;
GO

CREATE OR ALTER PROCEDURE sp_GetNextLearningDate

	@group_name		AS	NVARCHAR(10),
	@date			AS	DATE = N'1900-01-01'

AS
BEGIN
	DECLARE @group_id	AS	INT		=	(SELECT group_id FROM Groups WHERE group_name=@group_name);
	IF @date = N'1900-01-01'
	--BEGIN
		--PRINT @date;
		SET @date = IIF --Тернарный оператор
		(
			(SELECT MAX([date])	FROM Schedule	WHERE [group]=@group_id) IS NOT NULL,
			(SELECT MAX([date])	FROM Schedule	WHERE [group]=@group_id),
			(SELECT [start_date] FROM Groups	WHERE group_id=@group_id)
		);
	--END
	(SELECT [start_date] FROM Groups	WHERE group_id=@group_id);
	PRINT @date;
	DECLARE @day		AS	SMALLINT	=	DATEPART(WEEKDAY, @date);
	DECLARE @next_day	AS	SMALLINT	=	dbo.GetNextLearningDay(@group_name, @date);
	PRINT FORMATMESSAGE(N'%s:%i',N'day',@day);
	PRINT FORMATMESSAGE(N'%s:%i',N'next_day',@next_day);
	DECLARE @interval	AS	SMALLINT	=	@next_day-@day;
	PRINT FORMATMESSAGE(N'%s:%i',N'interval',@interval);
	IF @interval <= 0	SET @interval=7+@interval;
	PRINT @interval;
	PRINT DATEADD(DAY, @interval, @date);
END
GO

EXEC sp_GetNextLearningDate N'PV_211',DEFAULT--, N'2026-12-18';
