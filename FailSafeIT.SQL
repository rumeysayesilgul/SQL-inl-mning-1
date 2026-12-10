/* ============================================================================
   FailSafeIT - Det osäkra IT-bolaget "FailSafe IT"
   ============================================================================ */

-- 1. ÅTERSTÄLL OCH SKAPA DATABASEN
PRINT 'Återställer och skapar databasen';
USE master;
GO

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'FailSafeIT')
BEGIN
    ALTER DATABASE FailSafeIT SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FailSafeIT;
END
GO

CREATE DATABASE FailSafeIT;
GO

USE FailSafeIT;
GO

-- SKAPA TABELLER
CREATE TABLE [Kunder] (
  [KundID] INT IDENTITY (1,1), 
  [KundOrgNr] VARCHAR(30) UNIQUE,
  [Företagsnamn] NVARCHAR(40),
  [Epost] NVARCHAR(50),
  [Telefonnummer] VARCHAR(20),
  PRIMARY KEY ([KundID])
);

CREATE TABLE [Konsulter] (
  [KonsultID] INT IDENTITY (1,1), 
  [Personnummer] VARCHAR(15) UNIQUE,
  [Namn] NVARCHAR(40),
  [TimPris] DECIMAL(10,2),
  [Yrkesroll] NVARCHAR(30),
  PRIMARY KEY ([KonsultID]),
  CONSTRAINT [CK_Konsulter_TimPris]
   CHECK ([TimPris] > 0 )
);

CREATE TABLE [Uppdrag] (
  [UppdragsID] INT IDENTITY (1,1), 
  [KonsultID] INT,
  [KundID] INT,
  [Startdatum] DATE,
  [Slutdatum] DATE,
  [Rollbeskrivning] NVARCHAR (100),
  PRIMARY KEY ([UppdragsID]),
CONSTRAINT [FK_Uppdrag_KundID]
  FOREIGN KEY ([KundID])
    REFERENCES [Kunder]([KundID]),
CONSTRAINT [FK_Uppdrag_KonsultID]
  FOREIGN KEY ([KonsultID])
    REFERENCES [Konsulter]([KonsultID]),
CONSTRAINT [CK_Uppdrag_Datum]
  CHECK ([Slutdatum] >= [Startdatum])
);

-- -- 3. POPULERA DATA
PRINT 'Populerar tabellen Kunder...'
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556357-9186', 'Gigazoom', 'gluca0@seesaa.net', '213-503-7727');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556689-1127', 'Eadel', 'cpearch1@hud.gov', '917-701-4460');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556721-9219', 'Zoonoodle', 'pglading2@1und1.de', '242-255-1124');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556281-8347', 'Jabbersphere', 'gmeany3@unblog.fr', '425-806-6104');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556171-2505', 'Buzzster', 'pchowne4@salon.com', '762-431-5641');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556106-2282', 'Jaloo', 'kgristwood5@ucoz.com', '330-139-1434');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556510-3000', 'Yacero', 'jkighly6@jugem.jp', '990-622-9323');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556078-6932', 'Keila', 'pkiernan7@dailymotion.com', '205-170-9873');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556427-4232', 'Devshare', 'msearchfield8@ft.com', '810-625-9793');
insert into Kunder (KundOrgNr, Företagsnamn , Epost , Telefonnummer) values ('556868-6233', 'Jaxspan', 'fbatten9@merriam-webster.com', '495-999-0859');
GO

PRINT 'Populerar tabellen Konsulter...'
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19790728-2370', 'Vanny Silversmidt', 1950, 'Penetration Tester');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19890918-3061', 'Kalinda Curror', 1250, 'Cybersecurity');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19720101-5534', 'Kippy Dmitrievski', 1300, 'Database Administrator');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19950917-8350', 'Fair Alven', 850, 'Penetration Tester');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19720201-5560', 'Frankie Sallan', 1700, 'Penetration Tester');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19680813-6886', 'Ly Mordan', 1950, 'SOC Analyst');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19971004-3371', 'Crysta Skate', 1700, 'Incident Responder');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19661127-4034', 'Mariana Ducker', 1550, 'IT Security Consultant');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19660519-2860', 'Lanny Kingscott', 1150, 'Site Reliability Engineer');
insert into Konsulter (Personnummer, Namn, Timpris, Yrkesroll) values ('19990123-8878', 'Juline Tanslie', 1950, 'Backend Developer');
GO

PRINT 'Populerar tabellen Uppdrag...'
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (8, 2, '2026-06-08', '2026-12-25', 'Migrering av servrar till molnet');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (4, 2, '2026-11-13', '2027-10-25', 'Containerisering med Docker och Kubernetes');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (8, 9, '2026-08-18', '2026-09-30', 'Penetrationstest av webbapplikation');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (8, 6, '2026-03-10', '2027-01-09', 'Uppsättning av CI/CD-pipeline');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (6, 7, '2025-11-21', '2026-02-07', 'Sårbarhetsskanning av nätverk');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (6, 2, '2026-01-01', '2026-09-21', 'Backup- och återställningsplan');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (1, 2, '2026-05-24', '2026-08-12', 'Loggövervakning och SIEM-uppsättning');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (8, 7, '2025-11-24', '2026-09-12', 'Utbildning i säker kodning');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (4, 4, '2025-11-30', '2026-07-20', 'Granskning av brandväggsregler');
insert into Uppdrag (KonsultID, KundID, Startdatum, Slutdatum, Rollbeskrivning) values (5, 3, '2026-09-14', '2027-08-18', 'Säkerhetsgranskning av API-miljö');
GO

-- uppgift A
SELECT Namn, TimPris
FROM Konsulter 
WHERE TimPris > 1200 
ORDER BY TimPris DESC; 

-- uppgift B 
SELECT Företagsnamn, Namn, Startdatum, Slutdatum
FROM Uppdrag
INNER JOIN Kunder ON Uppdrag.KundID = Kunder.KundID
INNER JOIN Konsulter ON Uppdrag.KonsultID = Konsulter.KonsultID

-- uppgift C
SELECT Företagsnamn, COUNT(UppdragsID) AS AntalUppdrag
FROM Uppdrag
RIGHT JOIN Kunder ON Uppdrag.KundID = Kunder.KundID
GROUP BY Företagsnamn; 

-- uppgift D

UPDATE Konsulter
SET TimPris = 1950 
WHERE KonsultID = 2
GO

-- uppgift E

SELECT * FROM Uppdrag
DELETE Kunder 
WHERE KundID = 8
GO

SELECT * FROM Kunder