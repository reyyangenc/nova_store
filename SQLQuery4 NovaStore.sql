USE NovaStoreDB;
GO

CREATE VIEW vw_SiparisOzet AS
SELECT 
    C.FullName AS [Müþteri Adý], 
    O.OrderDate AS [Sipariþ Tarihi], 
    P.ProductName AS [Ürün Adý], 
    OD.Quantity AS [Adet]
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD ON O.OrderID = OD.OrderID
JOIN Products P ON OD.ProductID = P.ProductID;
GO

-- Oluþturduðumuz View'ý test etmek için:
SELECT * FROM vw_SiparisOzet;