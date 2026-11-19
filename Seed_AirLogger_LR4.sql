IF DB_ID(N'AirLogger') IS NULL
    CREATE DATABASE AirLogger;
GO

USE AirLogger;
GO

IF OBJECT_ID(N'dbo.MetaData', N'U') IS NOT NULL DROP TABLE dbo.MetaData;
IF OBJECT_ID(N'dbo.ArchiveReportLW', N'U') IS NOT NULL DROP TABLE dbo.ArchiveReportLW;
IF OBJECT_ID(N'dbo.ReportLabWork', N'U') IS NOT NULL DROP TABLE dbo.ReportLabWork;
IF OBJECT_ID(N'dbo.Task', N'U') IS NOT NULL
BEGIN
    IF OBJECT_ID(N'FK_Task_AnalisReport', N'F') IS NOT NULL
        ALTER TABLE dbo.Task DROP CONSTRAINT FK_Task_AnalisReport;
    IF OBJECT_ID(N'FK_Task_Materials', N'F') IS NOT NULL
        ALTER TABLE dbo.Task DROP CONSTRAINT FK_Task_Materials;
END
IF OBJECT_ID(N'dbo.AnalisReport', N'U') IS NOT NULL DROP TABLE dbo.AnalisReport;
IF OBJECT_ID(N'dbo.Materials', N'U') IS NOT NULL DROP TABLE dbo.Materials;
IF OBJECT_ID(N'dbo.Task', N'U') IS NOT NULL DROP TABLE dbo.Task;
IF OBJECT_ID(N'dbo.Incident', N'U') IS NOT NULL DROP TABLE dbo.Incident;
IF OBJECT_ID(N'dbo.Standart', N'U') IS NOT NULL DROP TABLE dbo.Standart;
IF OBJECT_ID(N'dbo.UserException', N'U') IS NOT NULL DROP TABLE dbo.UserException;
IF OBJECT_ID(N'dbo.Project', N'U') IS NOT NULL DROP TABLE dbo.Project;
IF OBJECT_ID(N'dbo.Professor', N'U') IS NOT NULL DROP TABLE dbo.Professor;
IF OBJECT_ID(N'dbo.Student', N'U') IS NOT NULL DROP TABLE dbo.Student;
GO

CREATE TABLE Student (
    Id_Student INT IDENTITY(1,1) NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Id_Group INT NOT NULL,
    CONSTRAINT PK_Student PRIMARY KEY (Id_Student)
);

CREATE TABLE Project (
    Id_Project INT NOT NULL,
    Id_Student INT NOT NULL,
    ProjectName NVARCHAR(200) NOT NULL,
    versionProject NVARCHAR(50) NULL,
    CatalogName NVARCHAR(255) NULL,
    CONSTRAINT PK_Project PRIMARY KEY (Id_Project, Id_Student)
);

CREATE TABLE ReportLabWork (
    Id_ReportLW INT IDENTITY(1,1) NOT NULL,
    titleReportLW NVARCHAR(200) NOT NULL,
    dateReportLW DATETIME2(0) NOT NULL,
    versionReportLW NVARCHAR(50) NULL,
    Id_Project INT NOT NULL,
    Id_Student INT NOT NULL,
    CONSTRAINT PK_ReportLabWork PRIMARY KEY (Id_ReportLW)
);

CREATE TABLE ArchiveReportLW (
    Id_ArchiveReportLW INT IDENTITY(1,1) NOT NULL,
    catalogName NVARCHAR(255) NOT NULL,
    dateToSaveReportLW DATETIME2(0) NOT NULL,
    Id_ReportLW INT NOT NULL,
    CONSTRAINT PK_ArchiveReportLW PRIMARY KEY (Id_ArchiveReportLW)
);

CREATE TABLE Professor (
    Id_Professor INT IDENTITY(1,1) NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Id_Department INT NOT NULL,
    CONSTRAINT PK_Professor PRIMARY KEY (Id_Professor)
);

CREATE TABLE Task (
    Id_Task INT NOT NULL,
    Id_Professor INT NOT NULL,
    taskName NVARCHAR(200) NOT NULL,
    deadline DATETIME2(0) NULL,
    contextTask NVARCHAR(MAX) NULL,
    Id_AnalisReport INT NULL,
    Id_Material INT NULL,
    CONSTRAINT PK_Task PRIMARY KEY (Id_Task, Id_Professor),
    CONSTRAINT UQ_Task_Id_Task UNIQUE (Id_Task)
);

CREATE TABLE AnalisReport (
    Id_AnReport INT IDENTITY(1,1) NOT NULL,
    titleAnReport NVARCHAR(200) NOT NULL,
    typeAnReport NVARCHAR(100) NULL,
    Id_Student INT NOT NULL,
    Id_Project INT NOT NULL,
    Id_Task INT NOT NULL,
    contextAnReport NVARCHAR(MAX) NULL,
    CONSTRAINT PK_AnalisReport PRIMARY KEY (Id_AnReport)
);

CREATE TABLE Materials (
    Id_Material INT IDENTITY(1,1) NOT NULL,
    Id_Task INT NOT NULL,
    Id_Professor INT NOT NULL,
    catalogName NVARCHAR(255) NOT NULL,
    CONSTRAINT PK_Materials PRIMARY KEY (Id_Material)
);

CREATE TABLE UserException (
    Id INT IDENTITY(1,1) NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    TargetSite NVARCHAR(255) NULL,
    dateTimeExc DATETIME2(0) NOT NULL,
    IndexForm INT NULL,
    CONSTRAINT PK_UserException PRIMARY KEY (Id)
);

CREATE TABLE Standart (
    Id_Standart INT IDENTITY(1,1) NOT NULL,
    type_Standart NVARCHAR(100) NOT NULL,
    ownerStandart NVARCHAR(150) NULL,
    datePublicStandart DATE NULL,
    URL_Standart NVARCHAR(500) NULL,
    CONSTRAINT PK_Standart PRIMARY KEY (Id_Standart)
);

CREATE TABLE Incident (
    Id_Incident INT IDENTITY(1,1) NOT NULL,
    IndexForm INT NULL,
    dateTimeIncident DATETIME2(0) NOT NULL,
    ContextIncident NVARCHAR(MAX) NULL,
    Id_Standart INT NOT NULL,
    CONSTRAINT PK_Incident PRIMARY KEY (Id_Incident)
);

CREATE TABLE MetaData (
    Id_MetaData INT NOT NULL,
    Id_Professor INT NOT NULL,
    Id_Task INT NOT NULL,
    Id_Student INT NOT NULL,
    Id_Project INT NOT NULL,
    Id INT NULL,
    Id_Incident INT NULL,
    indexReplica_1 INT NULL,
    indexReplica_2 INT NULL,
    hasTextLog BIT NOT NULL DEFAULT 0,
    CONSTRAINT PK_MetaData PRIMARY KEY (Id_MetaData, Id_Professor, Id_Task, Id_Student, Id_Project),
    CONSTRAINT UQ_MetaData_Id UNIQUE (Id_MetaData)
);
GO

ALTER TABLE Project
ADD CONSTRAINT FK_Project_Student
FOREIGN KEY (Id_Student) REFERENCES Student (Id_Student);

ALTER TABLE ReportLabWork
ADD CONSTRAINT FK_ReportLabWork_Project
FOREIGN KEY (Id_Project, Id_Student) REFERENCES Project (Id_Project, Id_Student);

ALTER TABLE ArchiveReportLW
ADD CONSTRAINT FK_ArchiveReportLW_ReportLabWork
FOREIGN KEY (Id_ReportLW) REFERENCES ReportLabWork (Id_ReportLW);

ALTER TABLE Task
ADD CONSTRAINT FK_Task_Professor
FOREIGN KEY (Id_Professor) REFERENCES Professor (Id_Professor);

ALTER TABLE Task
ADD CONSTRAINT FK_Task_AnalisReport
FOREIGN KEY (Id_AnalisReport) REFERENCES AnalisReport (Id_AnReport);

ALTER TABLE Task
ADD CONSTRAINT FK_Task_Materials
FOREIGN KEY (Id_Material) REFERENCES Materials (Id_Material);

ALTER TABLE AnalisReport
ADD CONSTRAINT FK_AnalisReport_Project
FOREIGN KEY (Id_Project, Id_Student) REFERENCES Project (Id_Project, Id_Student);

ALTER TABLE AnalisReport
ADD CONSTRAINT FK_AnalisReport_Task
FOREIGN KEY (Id_Task) REFERENCES Task (Id_Task);

ALTER TABLE Materials
ADD CONSTRAINT FK_Materials_Task
FOREIGN KEY (Id_Task, Id_Professor) REFERENCES Task (Id_Task, Id_Professor);

ALTER TABLE Incident
ADD CONSTRAINT FK_Incident_Standart
FOREIGN KEY (Id_Standart) REFERENCES Standart (Id_Standart);

ALTER TABLE MetaData
ADD CONSTRAINT FK_MetaData_Project
FOREIGN KEY (Id_Project, Id_Student) REFERENCES Project (Id_Project, Id_Student);

ALTER TABLE MetaData
ADD CONSTRAINT FK_MetaData_Task
FOREIGN KEY (Id_Task, Id_Professor) REFERENCES Task (Id_Task, Id_Professor);

ALTER TABLE MetaData
ADD CONSTRAINT FK_MetaData_UserException
FOREIGN KEY (Id) REFERENCES UserException (Id);

ALTER TABLE MetaData
ADD CONSTRAINT FK_MetaData_Incident
FOREIGN KEY (Id_Incident) REFERENCES Incident (Id_Incident);

ALTER TABLE MetaData
ADD CONSTRAINT FK_MetaData_Replicate
FOREIGN KEY (indexReplica_1) REFERENCES MetaData (Id_MetaData);
GO

SET IDENTITY_INSERT Student ON;
INSERT INTO Student (Id_Student, FirstName, LastName, Id_Group)
VALUES
    (1, N'Кирилл', N'Ли', 3433),
    (2, N'Илья', N'Маруллин', 3433),
    (3, N'Алексей', N'Соколов', 3433),
    (4, N'Дмитрий', N'Волков', 3433);
SET IDENTITY_INSERT Student OFF;
GO

INSERT INTO Project (Id_Project, Id_Student, ProjectName, versionProject, CatalogName)
VALUES
    (101, 1, N'Виртуальное пианино - Модуль логирования', N'1.1.0', N'piano_logger'),
    (102, 2, N'Анализатор сетевых пакетов', N'1.6.7', N'net_analyzer'),
    (103, 3, N'Система контроля целостности файлов', N'1.2.0', N'file_guard'),
    (104, 4, N'Модуль мониторинга БД AirLogger', N'2.0.1', N'db_monitor');
GO

SET IDENTITY_INSERT ReportLabWork ON;
INSERT INTO ReportLabWork (Id_ReportLW, titleReportLW, dateReportLW, versionReportLW, Id_Project, Id_Student)
VALUES
    (1, N'Отчет по ЛР1 Инфологическое моделирование РИС', '2026-09-30 14:00:00', N'1.0', 101, 1),
    (2, N'Отчет по ЛР2 Развертывание БД AirLogger', '2026-10-15 12:00:00', N'1.1', 101, 1),
    (3, N'Отчет по ЛР3 Провайдер логирования EF Core', '2026-11-01 16:20:00', N'1.0', 102, 2),
    (4, N'Отчет по ЛР4 Web-клиент мониторинга исключений', '2026-11-13 18:00:00', N'1.0', 104, 4);
SET IDENTITY_INSERT ReportLabWork OFF;
GO

SET IDENTITY_INSERT ArchiveReportLW ON;
INSERT INTO ArchiveReportLW (Id_ArchiveReportLW, catalogName, dateToSaveReportLW, Id_ReportLW)
VALUES
    (1, N'archive_2026/lr1_li', '2026-10-01 10:00:00', 1),
    (2, N'archive_2026/lr2_li', '2026-10-16 11:30:00', 2),
    (3, N'archive_2026/lr3_marullin', '2026-11-02 09:15:00', 3),
    (4, N'archive_2026/lr4_volkov', '2026-11-13 19:00:00', 4);
SET IDENTITY_INSERT ArchiveReportLW OFF;
GO

SET IDENTITY_INSERT Professor ON;
INSERT INTO Professor (Id_Professor, FirstName, LastName, Id_Department)
VALUES
    (1, N'Светлана', N'Фомичева', 33),
    (2, N'Сергей', N'Беззатеев', 33),
    (3, N'Игорь', N'Мцыло', 33),
    (4, N'Андрей', N'Овчинников', 33);
SET IDENTITY_INSERT Professor OFF;
GO

INSERT INTO Task (Id_Task, Id_Professor, taskName, deadline, contextTask, Id_AnalisReport, Id_Material)
VALUES
    (1, 1, N'ЛР1 Системный анализ и моделирование IDEF0/DFD', '2026-10-05 23:59:00', N'Построение моделей AS-IS и оценка актуальности СЗИ', NULL, NULL),
    (2, 1, N'ЛР2 Проектирование реляционной БД AirLogger', '2026-10-20 23:59:00', N'Развертывание схемы БД и проверка ссылочной целостности', NULL, NULL),
    (3, 1, N'ЛР3 Разработка провайдера логирования EF Core', '2026-11-05 23:59:00', N'Реализация ILoggerProvider и запись исключений в БД', NULL, NULL),
    (4, 1, N'ЛР4 Разработка Web-клиента ASP.NET Core MVC', '2026-11-20 23:59:00', N'Удаленный мониторинг UserException и CRUD для Incident', NULL, NULL);
GO

SET IDENTITY_INSERT AnalisReport ON;
INSERT INTO AnalisReport (Id_AnReport, titleAnReport, typeAnReport, Id_Student, Id_Project, Id_Task, contextAnReport)
VALUES
    (1, N'Проверка модели угроз и диаграмм IDEF0', N'Первичный контроль', 1, 101, 1, N'Диаграммы соответствуют нотации IDEF0 и DFD'),
    (2, N'Аудит ссылочной целостности схемы БД', N'Проверка БД', 1, 101, 2, N'Все внешние ключи и ограничения настроены корректно'),
    (3, N'Анализ журнала перехвата SQL-команд', N'Тестирование логгера', 2, 102, 3, N'Провайдер AirLoggerProvider фиксирует команды EF Core'),
    (4, N'Проверка CRUD-операций Web-клиента', N'Приемочный тест', 4, 104, 4, N'Контроллеры UserExceptions и Incidents работают без ошибок');
SET IDENTITY_INSERT AnalisReport OFF;
GO

SET IDENTITY_INSERT Materials ON;
INSERT INTO Materials (Id_Material, Id_Task, Id_Professor, catalogName)
VALUES
    (1, 1, 1, N'materials/timp/lr1_idef0_guide.pdf'),
    (2, 2, 1, N'materials/timp/lr2_sql_schema.pdf'),
    (3, 3, 1, N'materials/timp/lr3_efcore_logger.pdf'),
    (4, 4, 1, N'materials/timp/lr4_aspnet_mvc.pdf');
SET IDENTITY_INSERT Materials OFF;
GO

UPDATE Task SET Id_AnalisReport = 1, Id_Material = 1 WHERE Id_Task = 1 AND Id_Professor = 1;
UPDATE Task SET Id_AnalisReport = 2, Id_Material = 2 WHERE Id_Task = 2 AND Id_Professor = 1;
UPDATE Task SET Id_AnalisReport = 3, Id_Material = 3 WHERE Id_Task = 3 AND Id_Professor = 1;
UPDATE Task SET Id_AnalisReport = 4, Id_Material = 4 WHERE Id_Task = 4 AND Id_Professor = 1;
GO

SET IDENTITY_INSERT UserException ON;
INSERT INTO UserException (Id, Message, TargetSite, dateTimeExc, IndexForm)
VALUES
    (1, N'Входная строка имела неверный формат.', N'System.Number.ThrowOverflowOrFormatException', '2026-11-10 14:22:10', 1),
    (2, N'Файл записи композиции поврежден или не найден.', N'WinFormsApp1.PianoPlayer.LoadTrack', '2026-11-11 16:05:43', 2),
    (3, N'Попытка деления на ноль при расчете частоты сигнала.', N'WinFormsApp1.SoundSynthesizer.CalcFreq', '2026-11-12 11:40:19', 3),
    (4, N'Индекс находился вне границ массива при чтении буфера.', N'WinFormsApp1.Lab2.ProcessArray', '2026-11-13 13:59:24', 2);
SET IDENTITY_INSERT UserException OFF;
GO

SET IDENTITY_INSERT Standart ON;
INSERT INTO Standart (Id_Standart, type_Standart, ownerStandart, datePublicStandart, URL_Standart)
VALUES
    (1, N'ГОСТ 34.003-90 Автоматизированные системы', N'Госстандарт СССР', '1991-01-01', N'https://docs.cntd.ru/document/1200006979'),
    (2, N'ГОСТ Р ИСО 7498-2-99 Архитектура защиты информации', N'Госстандарт России', '2000-01-01', N'https://docs.cntd.ru/document/1200028656'),
    (3, N'ГОСТ Р ИСО/МЭК ТО 18044-2007 Менеджмент инцидентов ИБ', N'Ростехрегулирование', '2009-07-01', N'https://docs.cntd.ru/document/1200068756'),
    (4, N'ГОСТ 7.32-2017 Отчет о научно-исследовательской работе', N'Росстандарт', '2018-07-01', N'https://docs.cntd.ru/document/1200157208');
SET IDENTITY_INSERT Standart OFF;
GO

SET IDENTITY_INSERT Incident ON;
INSERT INTO Incident (Id_Incident, IndexForm, dateTimeIncident, ContextIncident, Id_Standart)
VALUES
    (1, 1, '2026-11-10 14:25:00', N'Некорректный ввод параметров в форме авторизации', 1),
    (2, 2, '2026-11-11 16:10:00', N'Нарушение контрольной суммы файла записи мелодии', 2),
    (3, 3, '2026-11-12 11:45:00', N'Сбой обработчика событий клавиатуры при синтезе ноты', 3),
    (4, 4, '2026-11-13 14:05:00', N'Несанкционированная попытка модификации архива отчетов', 3);
SET IDENTITY_INSERT Incident OFF;
GO

INSERT INTO MetaData (Id_MetaData, Id_Professor, Id_Task, Id_Student, Id_Project, Id, Id_Incident, indexReplica_1, indexReplica_2, hasTextLog)
VALUES
    (1, 1, 1, 1, 101, 1, 1, NULL, NULL, 1),
    (2, 1, 2, 1, 101, 2, 2, 1, NULL, 1),
    (3, 1, 3, 2, 102, 3, 3, 1, 2, 1),
    (4, 1, 4, 4, 104, 4, 4, 2, 3, 1);
GO

SELECT * FROM Student;
SELECT * FROM Project;
SELECT * FROM ReportLabWork;
SELECT * FROM ArchiveReportLW;
SELECT * FROM Professor;
SELECT * FROM Task;
SELECT * FROM AnalisReport;
SELECT * FROM Materials;
SELECT * FROM UserException;
SELECT * FROM Standart;
SELECT * FROM Incident;
SELECT * FROM MetaData;
GO
