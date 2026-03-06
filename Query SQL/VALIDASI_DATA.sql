USE olist_db;

-- Cek jumlah baris di setiap tabel
SELECT 'Customers' as Table_Name, COUNT(*) as Total FROM customers
UNION
SELECT 'Orders', COUNT(*) FROM orders
UNION
SELECT 'Products', COUNT(*) FROM products
UNION
SELECT 'Order_Items', COUNT(*) FROM order_items;