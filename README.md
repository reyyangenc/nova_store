# 🛒 NovaStore Veritabanı

Bir e-ticaret mağazası için **Microsoft SQL Server (T-SQL)** ile tasarlanmış ilişkisel veritabanı projesi. Proje; tablo tasarımını, birincil ve yabancı anahtarlarla kurulan ilişkileri, örnek veri girişini, çok tablolu `JOIN` sorgularını, gruplama ve toplama işlemlerini ve bir `VIEW` oluşturmayı kapsar.

## 🗺️ Veritabanı Şeması (ER Diyagramı)

```mermaid
erDiagram
    Categories ||--o{ Products : "içerir"
    Customers ||--o{ Orders : "verir"
    Orders ||--|{ OrderDetails : "içerir"
    Products ||--o{ OrderDetails : "yer alır"

    Categories {
        INT CategoryID PK
        VARCHAR CategoryName
    }
    Customers {
        INT CustomerID PK
        VARCHAR FullName
        VARCHAR City
        VARCHAR Email "UNIQUE"
    }
    Products {
        INT ProductID PK
        VARCHAR ProductName
        DECIMAL Price
        INT Stock "DEFAULT 0"
        INT CategoryID FK
    }
    Orders {
        INT OrderID PK
        INT CustomerID FK
        DATETIME OrderDate "DEFAULT GETDATE()"
        DECIMAL TotalAmount
    }
    OrderDetails {
        INT DetailID PK
        INT OrderID FK
        INT ProductID FK
        INT Quantity
    }
```

### İlişkiler

| İlişki | Tür | Açıklama |
|---|---|---|
| Categories → Products | 1-N | Bir kategoride birden fazla ürün bulunabilir |
| Customers → Orders | 1-N | Bir müşteri birden fazla sipariş verebilir |
| Orders ↔ Products | N-N | Bir siparişte birden fazla ürün, bir üründe birden fazla sipariş olabilir. Bu çoka çok ilişki **OrderDetails** ara tablosuyla çözüldü |

### Tasarım kararları

- Tüm birincil anahtarlar `IDENTITY(1,1)` ile otomatik artan sayılar olarak tanımlandı.
- Aynı e-posta ile iki müşteri kaydı açılmaması için `Email` alanına `UNIQUE` kısıtı eklendi.
- `OrderDate` alanı `DEFAULT GETDATE()` ile sipariş anındaki tarihi kendiliğinden alıyor.
- `Stock` alanı varsayılan olarak `0` değerini alıyor.
- Para tutarları yuvarlama hatası olmaması için `DECIMAL(10,2)` türünde tutuluyor.

## 📂 Dosyalar

| Dosya | İçerik |
|---|---|
| `SQLQuery1_NovaStore.sql` | Veritabanının ve 5 tablonun oluşturulması (DDL) |
| `SQLQuery2_NovaStore.sql` | Örnek veri girişi: kategoriler, müşteriler, ürünler ve siparişler (DML) |
| `SQLQuery3_NovaStore.sql` | Raporlama sorguları |
| `SQLQuery4_NovaStore.sql` | `vw_SiparisOzet` görünümünün (VIEW) oluşturulması |

## 🔍 Sorgu Örnekleri

| # | Soru | Kullanılan yapılar |
|---|---|---|
| 1 | Stoğu 20'nin altına düşen ürünler | `WHERE`, `ORDER BY` |
| 2 | Hangi müşteri hangi tarihte, ne tutarda sipariş verdi? | `INNER JOIN` |
| 3 | Belirli bir müşterinin aldığı ürünler ve kategorileri | 5 tabloyu birleştiren `JOIN` zinciri |
| 4 | Kategori başına ürün sayısı (ürünü olmayan kategoriler dahil) | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| 5 | Müşterilerin toplam harcaması, en yüksekten en düşüğe | `SUM`, `GROUP BY`, `ORDER BY` |
| 6 | Siparişlerin üzerinden geçen gün sayısı | `DATEDIFF`, `GETDATE` |

Örnek olarak, beş tabloyu birleştiren 3 numaralı sorgu:

```sql
SELECT C.FullName, P.ProductName, P.Price, Cat.CategoryName
FROM Customers C
JOIN Orders O         ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD  ON O.OrderID    = OD.OrderID
JOIN Products P       ON OD.ProductID = P.ProductID
JOIN Categories Cat   ON P.CategoryID = Cat.CategoryID
WHERE C.FullName = 'Ahmet Yılmaz';
```

## 👁️ View: `vw_SiparisOzet`

Müşteri adı, sipariş tarihi, ürün adı ve adet bilgisini tek bir sanal tabloda toplar. Böylece her seferinde dört tabloyu birleştirmek yerine sipariş özeti tek satırla alınabilir:

```sql
SELECT * FROM vw_SiparisOzet;
```

| Müşteri Adı | Sipariş Tarihi | Ürün Adı | Adet |
|---|---|---|---|
| Ahmet Yılmaz | (sipariş tarihi) | Laptop | 1 |
| Ahmet Yılmaz | (sipariş tarihi) | Mouse | 1 |

## 🚀 Çalıştırma

1. **SQL Server** ve **SQL Server Management Studio (SSMS)** kurulu olmalı.
2. Dosyaları sırayla çalıştırın: `SQLQuery1` → `SQLQuery2` → `SQLQuery3` → `SQLQuery4`.

## 🔧 Geliştirme Fikirleri

- `OrderDetails` tablosuna `UnitPrice` alanı eklemek: Ürün fiyatı ileride değişse bile siparişin verildiği andaki fiyat korunur.
- `TotalAmount` değerini elle girmek yerine `OrderDetails` üzerinden hesaplayan bir trigger ya da stored procedure yazmak.
- Sipariş verildiğinde stoğu kendiliğinden düşüren bir trigger eklemek.
- `Price` ve `Quantity` alanlarına negatif değeri engelleyen `CHECK` kısıtları eklemek.

## 🛠️ Teknolojiler

Microsoft SQL Server · T-SQL · SSMS
