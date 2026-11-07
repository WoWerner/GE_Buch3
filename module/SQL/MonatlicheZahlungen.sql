WITH Monatswerte AS (
    SELECT ifnull(Vorname, '') || ' ' || ifnull(Nachname, '') ||
               ' (' || Journal.PersonenID || ')' AS Name,
           SUM(CASE WHEN strftime('%m', datum) = '01' THEN Betrag ELSE 0 END) AS Januar,
           SUM(CASE WHEN strftime('%m', datum) = '02' THEN Betrag ELSE 0 END) AS Februar,
           SUM(CASE WHEN strftime('%m', datum) = '03' THEN Betrag ELSE 0 END) AS Maerz,
           SUM(CASE WHEN strftime('%m', datum) = '04' THEN Betrag ELSE 0 END) AS April,
           SUM(CASE WHEN strftime('%m', datum) = '05' THEN Betrag ELSE 0 END) AS Mai,
           SUM(CASE WHEN strftime('%m', datum) = '06' THEN Betrag ELSE 0 END) AS Juni,
           SUM(CASE WHEN strftime('%m', datum) = '07' THEN Betrag ELSE 0 END) AS Juli,
           SUM(CASE WHEN strftime('%m', datum) = '08' THEN Betrag ELSE 0 END) AS August,
           SUM(CASE WHEN strftime('%m', datum) = '09' THEN Betrag ELSE 0 END) AS September,
           SUM(CASE WHEN strftime('%m', datum) = '10' THEN Betrag ELSE 0 END) AS Oktober,
           SUM(CASE WHEN strftime('%m', datum) = '11' THEN Betrag ELSE 0 END) AS November,
           SUM(CASE WHEN strftime('%m', datum) = '12' THEN Betrag ELSE 0 END) AS Dezember,
           SUM(Betrag) AS Summe,
           Nachname AS SortNachname,
           Vorname AS SortVorname
    FROM Journal
    LEFT JOIN personen ON personen.PersonenID = Journal.PersonenID
    WHERE Journal.PersonenID <> 0
      AND BuchungsJahr = :BJAHR
    GROUP BY Name
),
Ergebnis AS (
    SELECT Name, Januar, Februar, Maerz, April, Mai, Juni, Juli,
           August, September, Oktober, November, Dezember, Summe,
           SortNachname, SortVorname, 0 AS Sortierung
    FROM Monatswerte

    UNION ALL

    SELECT 'Gesamt',
           SUM(Januar), SUM(Februar), SUM(Maerz), SUM(April),
           SUM(Mai), SUM(Juni), SUM(Juli), SUM(August),
           SUM(September), SUM(Oktober), SUM(November), SUM(Dezember),
           SUM(Summe), NULL, NULL, 1
    FROM Monatswerte
)
SELECT Name,
       replace(printf('%.2f €', Januar / 100.0), '.', ',') AS Januar,
       replace(printf('%.2f €', Februar / 100.0), '.', ',') AS Februar,
       replace(printf('%.2f €', Maerz / 100.0), '.', ',') AS Maerz,
       replace(printf('%.2f €', April / 100.0), '.', ',') AS April,
       replace(printf('%.2f €', Mai / 100.0), '.', ',') AS Mai,
       replace(printf('%.2f €', Juni / 100.0), '.', ',') AS Juni,
       replace(printf('%.2f €', Juli / 100.0), '.', ',') AS Juli,
       replace(printf('%.2f €', August / 100.0), '.', ',') AS August,
       replace(printf('%.2f €', September / 100.0), '.', ',') AS September,
       replace(printf('%.2f €', Oktober / 100.0), '.', ',') AS Oktober,
       replace(printf('%.2f €', November / 100.0), '.', ',') AS November,
       replace(printf('%.2f €', Dezember / 100.0), '.', ',') AS Dezember,
       replace(printf('%.2f €', Summe / 100.0), '.', ',') AS Summe
FROM Ergebnis
ORDER BY Sortierung, SortNachname, SortVorname;