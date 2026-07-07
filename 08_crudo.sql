USE ScuolaDb;

select * from corsi;
select * from Iscrizioni;
select * from Studenti where Nome = 'Nathaly'; -- 42

insert into Studenti
	(Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
values
	('Nathaly', 'Ornella', 'n.ornella@gmail.com', 'NTOL136569OPE0P', '1988/05/05', '+39325698741')

-- Iscrizione di uno studente ad un corso (1 SQL Base, 2 SQL Avanzato)

USE ScuolaDb;

select * from corsi;
select * from Iscrizioni;
select * from Studenti where Nome = 'Nathaly'; -- 42

insert into Studenti
	(Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
values
	('Nathaly', 'Ornella', 'n.ornella@gmail.com', 'NTOL136569OPE0P', '1988/05/05', '+39325698741')

-- Iscrizione di uno studente ad un corso (1 SQL Base, 2 SQL Avanzato)
INSERT INTO Iscrizioni
	(StudenteId, CorsoId, DataIscrizione)
Values
	(42, 1, GETDATE()),	
	(42, 2, GETDATE());

SELECT 
	s.StudenteId,
	s.Nome,
	s.Cognome,
	s.CodiceFiscale,
	ISNULL(convert(nvarchar, s.DataNascita, 103),'n/d' as datanascita,
	c.NomeCorso, 'N/S') AS NomeCorso,
	c.Descrizione
FROM Studenti as s
INNER JOIN Iscrizioni as i
	ON s.StudenteId = i.StudenteId
INNER JOIN Corsi as c
	ON i.CorsoId = c.CorsoId
where s.StudenteId = 42




select
s.StudenteId,
s.Nome,
s.Cognome,
s.CodiceFiscale,
ISNULL(CONVERT(NVARCHAR, s.DataNascita,109), 'N/D') AS Data.Nascita,
ISNULL(CONVERT(NVARCHAR, YEAR (s.DataNascita,100), 'N/D') AS Anno,
ISNULL(CONVERT(NVARCHAR, month( s.DataNascita,100), 'N/D') AS mese,
ISNULL(CONVERT(NVARCHAR, day (s.DataNascita,100), 'N/D') AS Data.Nascita,



--distinc serve per rimuovere duplicati

SELECT DISTINCT
s.StudenteId,
s.CorsoId,
s.Nome,
s.Cognome
from Studenti as s
LEFT JOIN Iscrizioni as i
on s.StudenteId = i.StudenteId
Left JOIN Corsi as c
on i.CorsoId = c.CorsoId
order by s.Nome asc;
------
USE ScuolaDb;

select * from corsi;
select * from Iscrizioni;

insert into Studenti
	(Nome, Cognome, Email, CodiceFiscale, DataNascita, Telefono)
values
	('Nathaly', 'Ornella', 'n.ornella@gmail.com', 'NTOL136569OPE0P', '1988/05/05', '+39325698741')

select * from Studenti where Nome = 'Nathaly'; --> 42


-- Iscrizione di uno studente ad un corso (1 SQL Base, 2 SQL Avanzato)
INSERT INTO Iscrizioni
	(StudenteId, CorsoId, DataIscrizione)
Values
	(42, 1, GETDATE()),	
	(42, 2, GETDATE());

SELECT 
	s.StudenteId,
	s.Nome,
	s.Cognome,
	s.CodiceFiscale,
	c.NomeCorso,
	c.Descrizione
FROM Studenti as s
INNER JOIN Iscrizioni as i
	ON s.StudenteId = i.StudenteId
INNER JOIN Corsi as c
	ON i.CorsoId = c.CorsoId
-- where s.StudenteId = 42;

SELECT 
	s.StudenteId,
	s.Nome,
	s.Cognome,
	s.CodiceFiscale,
	ISNULL(CONVERT(NVARCHAR, s.DataNascita, 103), 'N/D') AS DataNascita,
	ISNULL(c.NomeCorso, 'N/S') AS NomeCorso,
	ISNULL(c.Descrizione, 'N/S') AS Descrizione
FROM Studenti as s
LEFT JOIN Iscrizioni as i
	ON s.StudenteId = i.StudenteId
LEFT JOIN Corsi as c
	ON i.CorsoId = c.CorsoId
WHERE c.NomeCorso is null; 



SELECT 
	s.StudenteId,
	s.Nome,
	s.Cognome,
	s.CodiceFiscale,
	ISNULL(CONVERT(NVARCHAR, s.DataNascita, 109), 'N/D') AS DataNascita,
	ISNULL(CONVERT(NVARCHAR, YEAR(s.DataNascita), 100), 'N/D') AS Anno,
	ISNULL(CONVERT(NVARCHAR, MONTH(s.DataNascita), 100), 'N/D') AS Mese,
	ISNULL(CONVERT(NVARCHAR, DAY(s.DataNascita), 100), 'N/D') AS Giorno,
	ISNULL(c.NomeCorso, 'N/S') AS NomeCorso,
	ISNULL(c.Descrizione, 'N/S') AS Descrizione
FROM Studenti as s
LEFT JOIN Iscrizioni as i
	ON s.StudenteId = i.StudenteId
LEFT JOIN Corsi as c
	ON i.CorsoId = c.CorsoId
ORDER BY s.Nome ASC;


-- DISTINCT serve per rimuovere dupplicati


---UPDATE per modificare
/*
	update tabella 
	set colonna = nuovo valore
	where colonna = nuovo valore
	*/

select *
from Corsi
where CorsoId IN(32,60,61);

update Corsi
set NomeCorso = 'Corso Base R',
	Descrizione = 'Corso programmazione in ML'
where CorsoId In (60,61);

update Corsi
set NomeCorso = 'Corso informatico base',
	Descrizione = 'Istallazione e configurazione del sistema operativo'
where CorsoId >= 34;


UPDATE Corsi
SET NomeCorso = 'Corso informatico base',
    Descrizione = 'Installazione e configurazione del sistema operativo'
WHERE CorsoId >= 34;
SELECT * FROM Corsi 
WHERE CorsoId >= 1;

('SQL Base', 'Introduzione ai database e SQL'


--esercizio

--modificare la durata del corso "corso informatico base" dove l'id = 47
update Iscrizione
set CorsoId = 1
where StudenteId <= 1

select *
from Student s
inner join Iscrizioni i
on i.StudenteId = s.StudenteId
inner join Corsi c
on c:Corsi


UPDATE Corsi
SET Durata = 120 
WHERE CorsoId = 47;
SELECT * FROM Corsi 
WHERE CorsoId = 47;

UPDATE Corsi
SET Durata = 60
WHERE CorsoId = 47;
SELECT * FROM Corsi 
WHERE CorsoId = 47;

UPDATE Corsi 
SET Durata = 150  
WHERE CorsoId = 47

SELECT * FROM Corsi 
WHERE CorsoId = 47;

-- esercizio 2 : modoficar eun corso in base all'Id es: 50

UPDATE Corsi
SET NomeCorso = 'Corso di Programmazione 1' 
WHERE CorsoId = 50;

SELECT * FROM Corsi 
WHERE CorsoId = 50;

------- esercizio 3 
d----delete

delete from Corsi
where CorsoId = 61;