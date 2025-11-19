USE NorthWind;

--1) Numero totale degli ordini
SELECT COUNT(*)
FROM Orders;

--2) Numero totale di clienti
SELECT COUNT(CustomerID)
FROM Customers;

--3) Numero totale di clienti che abitano a Londra
SELECT COUNT(*)
FROM Customers
WHERE City='London';

--4) La media aritmetica del costo del trasporto di tutti gli ordini effettuati
SELECT AVG(Freight)
FROM Orders;

--5) La media aritmetica del costo del trasporto dei soli ordini effettuati dal cliente "BOTTM"

SELECT AVG(Freight)
FROM Orders
WHERE CustomerID='BOTTM';


--6) Totale delle spese di trasporto effettuate raggruppate per id cliente
SELECT CustomerID, SUM(Freight)AS Somma FROM Orders GROUP BY CustomerID
--7) Numero totale di clienti raggruppati per città di appartenenza
SELECT City, COUNT(*)AS numClienti FROM Customers  GROUP BY City

--8) Totale di UnitPrice * Quantity raggruppato per ogni ordine
SELECT OrderID, 
SUM(UnitPrice * Quantity)AS Totale
FROM [Order Details]
GROUP BY OrderID;

--9) Totale di UnitPrice * Quantity solo dell'ordine con id=10248
SELECT OrderID, 
SUM(UnitPrice * Quantity)AS Totale
FROM [Order Details]
WHERE OrderID=10248
GROUP BY OrderID;
SELECT OrderID, 
SUM(UnitPrice * Quantity)AS Totale
FROM [Order Details]
GROUP BY OrderID
HAVING OrderID=10248


--10) Numero di prodotti censiti per ogni categoria 
SELECT * FROM Categories 
SELECT * FROM Products
SELECT CategoryID, COUNT(*) AS numCensiti FROM Products GROUP BY CategoryID

--11) Numero totale di ordini raggruppati per paese di spedizione (ShipCountry)
SELECT ShipCountry, COUNT(*) AS numTotOrdini FROM Orders GROUP BY ShipCountry

--12) La media del costo del trasporto raggruppati per paese di spedizione (ShipCountry)
SELECT ShipCountry, AVG(Freight) AS mediaTrasp FROM Orders GROUP BY ShipCountry;