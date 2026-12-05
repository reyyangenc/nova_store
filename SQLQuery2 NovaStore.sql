USE NovaStoreDB;
GO

-- 1. Kategorileri Ekle
INSERT INTO Categories (CategoryName) VALUES ('Elektronik'), ('Giyim'), ('Kitap'), ('Kozmetik'), ('Ev ve Yaþam');

-- 2. Müþterileri Ekle
INSERT INTO Customers (FullName, City, Email) VALUES 
('Ahmet Yýlmaz', 'Ýstanbul', 'ahmet@mail.com'),
('Ayþe Demir', 'Ankara', 'ayse@mail.com'),
('Mehmet Kaya', 'Ýzmir', 'mehmet@mail.com');

-- 3. Ürünleri Ekle
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES 
('Laptop', 25000, 15, 1), 
('Mouse', 500, 50, 1),
('T-Shirt', 300, 100, 2), 
('Nutuk', 150, 200, 3);

-- 4. Sipariþleri Ekle
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES (1, GETDATE(), 25500);

-- 5. Sipariþ Detayýný Ekle
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (1, 1, 1), (1, 2, 1);