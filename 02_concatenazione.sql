USE ScuolaDb;


select *
from Studenti;

-- Restituisce uno studente con l'id passata nel parametro
SELECT
	*
FROM Studenti
WHERE StudenteId = 3;




/*
	Gli operatori di confronto in SQL
	Servono per confrontare valori:
	| Operatore		| Significato   |
	|---------------|---------------|
	|		=		| Uguale	    |
	|		!=		| Diverso       |
	|		<>		| Diverso       |
	|		<		| Minore	    |
	|		>		| Maggiore	    |
	|		<=		| Minore uguale |
	|		>=		|Maggiore uguale|

---------------------------------------------------------------------

	Operatori logici (booleano)
	| Operatore     | Significato   		|
	|---------------|-----------------------|
	|		AND		| tutte vere    		|
	|		OR		| almeno un vera        |
	|		NOT		| nega la condizione    |
	|   IS NULL		| Valore nullo  		|
*/

-- L'istruzione Where Filtra i date basati sulle condizione 
/*
Es:
	SELECT 
		colonne
	FROM tabella
	WHERE condizione 
*/

SELECT
	Nome,
	Cognome,
	Telefono
FROM Studenti
WHERE StudenteId = 2;




-- La concatenazione(+) 
SELECT
	Nome + ' ' + Cognome,
	Telefono
FROM Studenti
WHERE StudenteId = 2;

-- Aliass con la concatenazione 
SELECT
	Nome + ' ' + Cognome AS Nome_Completo_dello_studente,
	Telefono
FROM Studenti;

SELECT
	Nome + ' ' + Cognome AS 'Nome Completo dello studente',
	Telefono
FROM Studenti;

SELECT
	Nome + ' ' + Cognome AS [Nome Completo dello studente],
	Telefono
FROM Studenti;

SELECT *
FROM Studenti;

-- Restituisce la lista degli studenti che hanno inserito la data di nascita durante l'iscrizione
SELECT
	Nome + ' ' + Cognome AS [Nome Completo dello studente],
	CodiceFiscale
FROM Studenti
WHERE DataNascita IS NOT NULL;


SELECT
	Nome + ' ' + Cognome AS [Nome Completo dello studente],
	CodiceFiscale,
	DataNascita as [Data Nascita]
FROM Studenti
WHERE DataNascita IS NOT NULL AND DataNascita >= '2000-01-01';


--TOP SELEZIONARE LE PRIME RIGHE DI UNA TABELLA

 / *lista di join in sql
	JOIN / INNER JOIN
	LEFT JOIN ( ANCHE NULL)
	RIGHT JOIN
	FULL JOIN 



SELECT
	TOP 10
	Nome + ' ' + Cognome AS [Nome Completo dello studente],
	CodiceFiscale,
	DataNascita as [Data Nascita]
FROM Studenti
WHERE DataNascita IS NOT NULL AND DataNascita >= '2000-01-01';

-- ORDER BY (Per ordinare colonne) (ASC/DESC)
SELECT
	TOP 10
	Nome + ' ' + Cognome AS [Nome Completo dello studente],
	CodiceFiscale,
	DataNascita as [Data Nascita]
FROM Studenti
WHERE DataNascita IS NOT NULL AND DataNascita >= '2000-01-01'
ORDER BY Email ASC;


-- Restiture la lista dei primi 10 studenti in ordine ascendente
SELECT
	TOP 10
	*
FROM Studenti
ORDER BY Nome ASC;

USE ScuolaDb;



/ *
    Lista di JOIN in sql
        JOIN / INNER JOIN
        LEFT JOIN
        RIGTH JOIN 
* /


-- JOIN / INNER JOIN
/ *

SELECT
	colonne
FROM tabella1
JOIN tabella2
	ON tablella1.colonna_tablella1_Id  = tablella2.colonna_tablella2_Id


	Studenti
		studenteId = 1;

	Iscrizioni
		studenteId = 1;
*/

-- Esempio1: Restituisce la lista degli studenti scritti
SELECT
    *
FROM Studenti AS s
    JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId;


-- Es: Restituire la lista degli studenti scritti senza data di nascita
SELECT
    *
FROM Studenti AS s
    JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
WHERE s.DataNascita is NULL;
-- STUDENTI SENZA DATA DI NASCITA 


-- Es: Restituire la lista degli studenti scritti con la data di nascita
SELECT
    *
FROM Studenti AS s
    JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
WHERE s.DataNascita IS NOT NULL;


-- Restituire la lista degli studenti scritti almeno ad un corso (INNER JOIN)
-- Campi da visualizzare: (Nome completo dello studente, Codice Fiscale, Data di Nascita, Nome del Corso e la descrizione del corso)

SELECT
    s.Nome + ' ' + s.Cognome AS [Nome completo dello studente],
    s.CodiceFiscale AS [Codice Fiscale],
    s.DataNascita AS [Data di Nascita],

    -- CORSI
    c.NomeCorso AS [Nome del Corso],
    c.Descrizione AS [descrizione del corso]
FROM Studenti AS s
    INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
    INNER JOIN Corsi AS c
    ON c.CorsoId = i.CorsoId;


-- Restituire la lista dei docenti con i corsi e l'aula

-- Restituire la lista degli studenti scritti almeno ad un corso (INNER JOIN)
-- Campi da visualizzare: (Nome completo dello studente, Codice Fiscale, Data di Nascita, Nome del Corso e la descrizione del corso)
SELECT
    s.Nome + ' ' + s.Cognome AS [Nome completo dello studente],
    s.CodiceFiscale AS [Codice Fiscale],
    s.DataNascita AS [Data di Nascita],

    -- CORSI
    c.NomeCorso AS [Nome del Corso],
    c.Descrizione AS [descrizione del corso]
FROM Studenti AS s
    INNER JOIN Iscrizioni AS i
    ON s.StudenteId = i.StudenteId
    INNER JOIN Corsi AS c
    ON c.CorsoId = i.CorsoId;


-- Restituire la lista dei docenti con i corsi e l'aula
SELECT
    *
FROM Docenti AS d 




-- Restituire la lista dei docenti con i corsi e l'aula
SELECT
    d.Nome + ' ' + d.Cognome AS [Nome completo del docente],
    d.Specializzazione AS [Materia],
    c.NomeCorso AS [Nome del corso],
    c.Descrizione,
    a.NomeAula,
    c.Durata
FROM Docenti AS d 
INNER JOIN DocentiCorso AS dc
    ON d.DocenteId = dc.DocenteId
INNER JOIN Corsi AS c
    ON c.CorsoId = dc.CorsoId
INNER JOIN Lezioni AS l
    ON l.CorsoId = c.CorsoId
INNER JOIN Aule a
    ON l.AulaId = a.AulaId
ORDER BY [Nome completo del docente] ASC;

