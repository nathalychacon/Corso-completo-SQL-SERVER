USE ScuolaDb;
--restituisce

/*
    BETWEEN
    Serve per filtrare tra valori 
    Compresi in un intervallo

    Es;
        SELECT 
            colonne
        FROM tabella
        where colonna BETWEEN valore1 AND valore2
*/

SELECT
    *
FROM Corsi 
WHERE Crediti = 7 or crediti = 10 or Crediti = 30;

SELECT
    *
FROM Corsi 
WHERE Crediti Between 7 and 30;