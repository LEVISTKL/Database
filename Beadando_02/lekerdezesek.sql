-- Az Unreal Engine-nel készült játékok azonosítója és címe.
SELECT GameID, Title
FROM Game
WHERE Engine = 'Unreal Engine';

-- A 2020. január 1. óta felvett dolgozók, akiknek a fizetése 500 000 felett van.
SELECT EmployeeID, Name, Salary
FROM Employee
WHERE HireDate >= DATE '2020-01-01'
  AND Salary > 500000;

-- A PC-n megjelent játékok.
SELECT g.GameID, g.Title
FROM Game g
JOIN GamePlatform gp ON gp.GameID = g.GameID
JOIN Platform p ON p.PlatformID = gp.PlatformID
WHERE p.PlatformName = 'PC';

-- Minden játék a kiadója nevével és annak a projektnek a nevével, amelyből készült.
SELECT g.GameID, g.Title, pub.Name AS PublisherName, pr.Name AS ProjectName
FROM Game g
JOIN Publisher pub ON pub.PublisherID = g.PublisherID
JOIN Project pr ON pr.ProjectID = g.ProjectID;

-- Azok a dolgozók, akik olyan projekten dolgoztak, amelyből RPG műfajú játék lett.
SELECT DISTINCT e.EmployeeID, e.Name
FROM Employee e
JOIN WorksOn w ON w.EmployeeID = e.EmployeeID
JOIN Game g ON g.ProjectID = w.ProjectID
JOIN GameGenre gg ON gg.GameID = g.GameID
WHERE gg.Genre = 'RPG';

-- Platformonként hány játék jelent meg; a játék nélküli platformok is (0-val).
SELECT p.PlatformID, p.PlatformName, COUNT(gp.GameID) AS GameCount
FROM Platform p
LEFT JOIN GamePlatform gp ON gp.PlatformID = p.PlatformID
GROUP BY p.PlatformID, p.PlatformName;

-- A legalább 3 játékot kiadó kiadók, a kiadott játékok száma szerint csökkenő sorrendben.
SELECT pub.PublisherID, pub.Name, COUNT(g.GameID) AS GameCount
FROM Publisher pub
JOIN Game g ON g.PublisherID = pub.PublisherID
GROUP BY pub.PublisherID, pub.Name
HAVING COUNT(g.GameID) >= 3
ORDER BY GameCount DESC;

-- Azok a dolgozók, akik egyetlen projekten sem dolgoznak.
SELECT e.EmployeeID, e.Name
FROM Employee e
WHERE NOT EXISTS (
  SELECT 1
  FROM WorksOn w
  WHERE w.EmployeeID = e.EmployeeID
);

-- A legmagasabb fizetésű dolgozó(k). Holtverseny esetén mindegyik.
SELECT EmployeeID, Name, Salary
FROM Employee
WHERE Salary = (SELECT MAX(Salary) FROM Employee);

-- Azok a játékok, amelyek az összes platformon megjelentek. (nincs olyan platform, amelyen ne jelent volna meg.)
SELECT g.GameID, g.Title
FROM Game g
WHERE NOT EXISTS (
  SELECT 1
  FROM Platform p
  WHERE NOT EXISTS (
    SELECT 1
    FROM GamePlatform gp
    WHERE gp.GameID = g.GameID
      AND gp.PlatformID = p.PlatformID
  )
);
