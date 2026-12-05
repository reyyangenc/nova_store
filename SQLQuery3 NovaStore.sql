USE NovaStoreDB;
GO

-- 1. Stok miktarý 20'den az olan ürünleri azalan sýrada listele
SELECT ProductName, Stock 
FROM Products 
WHERE Stock < 20 
ORDER BY Stock DESC;

-- 2. Hangi müþteri, hangi tarihte sipariþ vermiþ? (Müþteri Adý, Þehir, Tarih, Tutar)
SELECT C.FullName, C.City, O.OrderDate, O.TotalAmount 
FROM Customers C 
INNER JOIN Orders O ON C.CustomerID = O.CustomerID;

-- 3. Ahmet Yýlmaz isimli müþterinin aldýðý ürünler ve kategorileri
SELECT C.FullName, P.ProductName, P.Price, Cat.CategoryName
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD ON O.OrderID = OD.OrderID
JOIN Products P ON OD.ProductID = P.ProductID
JOIN Categories Cat ON P.CategoryID = Cat.CategoryID
WHERE C.FullName = 'Ahmet Yýlmaz';

-- 4. Kategori bazýnda toplam ürün sayýsý
SELECT Cat.CategoryName, COUNT(P.ProductID) AS ToplamUrunSayisi
FROM Categories Cat
LEFT JOIN Products P ON Cat.CategoryID = P.CategoryID
GROUP BY Cat.CategoryName;

-- 5. Müþteri bazlý toplam ciro (En çok harcayandan en aza)
SELECT C.FullName, SUM(O.TotalAmount) AS ToplamCiro
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.FullName
ORDER BY ToplamCiro DESC;

-- 6. Sipariþlerin üzerinden kaç gün geçtiðini hesapla
SELECT OrderID, OrderDate, DATEDIFF(DAY, OrderDate, GETDATE()) AS GecenGunSayisi 
FROM Orders;