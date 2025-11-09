-- 1. ALIAS: Hiển thị danh sách tất cả các đơn hàng
SELECT
    c.customer_name AS "Tên khách",
    o.order_date AS "Ngày đặt hàng",
    o.total_amount AS "Tổng tiền"
FROM
    customers c
INNER JOIN
    orders o ON c.customer_id = o.customer_id;

-- 2. Aggregate Functions: Tính các thông tin tổng hợp
SELECT
    SUM(total_amount) AS "Tổng doanh thu",
    AVG(total_amount) AS "Trung bình giá trị đơn hàng",
    MAX(total_amount) AS "Đơn hàng lớn nhất",
    MIN(total_amount) AS "Đơn hàng nhỏ nhất",
    COUNT(order_id) AS "Số lượng đơn hàng"
FROM
    orders;

-- 3. GROUP BY / HAVING: Tổng doanh thu theo thành phố > 10.000
SELECT
    c.city,
    SUM(o.total_amount) AS total_revenue
FROM
    customers c
INNER JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY
    c.city
HAVING
    SUM(o.total_amount) > 10000;

-- 4. JOIN: Chi tiết sản phẩm đã bán (JOIN 3 bảng)
SELECT
    c.customer_name AS "Tên khách hàng",
    o.order_date AS "Ngày đặt hàng",
    oi.product_name AS "Tên sản phẩm",
    oi.quantity AS "Số lượng",
    oi.price AS "Giá mỗi sản phẩm",
    (oi.quantity * oi.price) AS "Tổng tiền mục hàng"
FROM
    customers c
INNER JOIN
    orders o ON c.customer_id = o.customer_id
INNER JOIN
    order_items oi ON o.order_id = oi.order_id
ORDER BY
    c.customer_name, o.order_date;

-- 5. Subquery: Tìm tên khách hàng có tổng doanh thu cao nhất
SELECT
    c.customer_name
FROM
    customers c
INNER JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY
    c.customer_name
HAVING
    SUM(o.total_amount) = (
        SELECT
            MAX(total_customer_revenue)
        FROM
            (
                SELECT
                    SUM(total_amount) AS total_customer_revenue
                FROM
                    orders
                GROUP BY
                    customer_id
            ) AS CustomerRevenue
    );

-- 6. UNION: Danh sách tất cả thành phố có khách hàng hoặc có đơn hàng
SELECT city FROM customers
UNION
SELECT c.city FROM customers c INNER JOIN orders o ON c.customer_id = o.customer_id;

-- 7. INTERSECT: Hiển thị các thành phố vừa có khách hàng vừa có đơn hàng
SELECT
    city
FROM
    customers
INTERSECT
SELECT
    c.city
FROM
    customers c
INNER JOIN
    orders o ON c.customer_id = o.customer_id;