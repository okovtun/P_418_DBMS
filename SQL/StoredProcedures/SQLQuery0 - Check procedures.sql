--SQLQuery0 - Check procedures.sql
USE P_418_Import;

EXEC sp_InsertSchedule N'P_418', N'Объектно%C++', N'Олег', N'2025-05-23'
EXEC sp_SelectSchedule