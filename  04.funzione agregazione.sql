USE ScuolaDb
--FUNZIONI DI AGGREGAZIONE
-------------------------------------------------------------------
--Le funzioni di aggregazione servono per :
-- contare i dati
	--calcolare la media
	--contare i dati
	--trovare min e max
	*/
--numero totale degli studenti
SELECT 
	count (*) as [totale studenti]
	from Studenti;

--media dei crediti	

	select
	avg(crediti) As media
	
	from Corsi;

--somma totale dei crediti DELLA TABELLA DEI CORSI
select
	--count(*) no
		sum(crediti) as [Totale dei crediti]
	SELECT SUM(crediti) AS Totale_crediti
	FROM Corsi;

SELECT 
    SUM(ore) AS durata_totale,
    MIN(ore) AS minimo_ore
FROM CORSI;

--- la durata minima dei corsi

SELECT
	MIN(DURATA) AS [DURATA MINIMA DEI CORSI]
	FROM CORSI;

--- la durata mASSIMA dei corsi
SELECT
	MAX(DURATA) AS [DURATA MASSIMA DEI CORSI]
	FROM CORSI;

-- Report del corso
SELECT 
    COUNT(*) AS [Totale corsi],
    SUM(Crediti) AS [Totale Crediti],
    AVG(Crediti) AS [Media dei Crediti],
    MIN(Crediti) AS [Credito minimo],
    MAX(Crediti) AS [Credito massimo],
    AVG(Durata) AS [Durata media],
    SUM(Durata) AS [Totale Durata]
FROM Corsi;
