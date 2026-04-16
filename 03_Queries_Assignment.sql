SELECT 
    o.order_id AS ma_don_hang,
    c.customer_name AS ten_khach_hang,
    e.employee_name AS ten_nhan_vien,
    o.order_date AS ngay_mua,
    TO_CHAR(o.total_amount, 'FM999,999,999') || ' VND' AS tong_tien
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Employee e ON o.employee_id = e.employee_id
ORDER BY o.order_date DESC
LIMIT 10;

SELECT 
    c.category_name AS ten_danh_muc,
    TO_CHAR(SUM(od.subtotal), 'FM999,999,999') || ' VND' AS tong_doanh_thu
FROM Category c
JOIN Product p ON c.category_id = p.category_id
JOIN OrderDetail od ON p.product_id = od.product_id
GROUP BY c.category_name
HAVING SUM(od.subtotal) > 1000000
ORDER BY SUM(od.subtotal) DESC;

SELECT 
    product_name AS ten_san_pham,
    price AS gia
FROM Product
WHERE supplier_id IN (
    SELECT supplier_id
    FROM Supplier
    WHERE supplier_name = 'Vinamilk'
);

SELECT 
    e.employee_name AS ten_nhan_vien,
    SUM(od.subtotal) AS tong_doanh_thu,
    DENSE_RANK() OVER (
        ORDER BY SUM(od.subtotal) DESC
    ) AS thu_hang
FROM Employee e
JOIN Orders o ON e.employee_id = o.employee_id
JOIN OrderDetail od ON o.order_id = od.order_id
WHERE o.order_date >= '2026-03-01'
	AND o.order_date <  '2026-04-01'
GROUP BY e.employee_name
ORDER BY thu_hang;

SELECT COUNT(*) FROM customer;

EXPLAIN ANALYZE
SELECT *
FROM customer
WHERE email = 'user49864@gmail.com';

CREATE INDEX idx_customer_email
ON customer(email);