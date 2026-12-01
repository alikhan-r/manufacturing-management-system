-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Part 3: Aggregation Queries (16-25)
-- =====================================================

-- 16. Өнімдердің жалпы саны

SELECT COUNT(*) AS total_products
FROM products;


-- 17. Өнімдердің орташа бағасы

SELECT ROUND(AVG(selling_price), 2) AS average_price
FROM products;


-- 18. Ең арзан және ең қымбат өнім бағасы

SELECT
    MIN(selling_price) AS minimum_price,
    MAX(selling_price) AS maximum_price
FROM products;


-- 19. Қызметкерлердің жалпы жалақысы

SELECT SUM(salary) AS total_salary
FROM employees;


-- 20. Әр категориядағы өнімдер саны

SELECT
    category_id,
    COUNT(*) AS product_count
FROM products
GROUP BY category_id
ORDER BY product_count DESC;


-- 21. Әр лауазым бойынша орташа жалақы

SELECT
    position,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY position
ORDER BY average_salary DESC;


-- 22. Әр елдегі жеткізушілер саны

SELECT
    country,
    COUNT(*) AS supplier_count
FROM suppliers
GROUP BY country
ORDER BY supplier_count DESC;


-- 23. Әр статус бойынша өндірістік тапсырыстар саны

SELECT
    status,
    COUNT(*) AS order_count,
    SUM(planned_quantity) AS total_quantity
FROM production_orders
GROUP BY status
ORDER BY order_count DESC;


-- 24. Орташа бағасы 40000 теңгеден жоғары категориялар

SELECT
    category_id,
    COUNT(*) AS product_count,
    ROUND(AVG(selling_price), 2) AS average_price
FROM products
GROUP BY category_id
HAVING AVG(selling_price) > 40000
ORDER BY average_price DESC;


-- 25. Өндірілген өнімдердің жалпы саны және ақау пайызы

SELECT
    SUM(produced_quantity) AS total_produced,
    SUM(good_quantity) AS total_good,
    SUM(defective_quantity) AS total_defective,
    ROUND(
        SUM(defective_quantity) * 100.0 /
        NULLIF(SUM(produced_quantity), 0),
        2
    ) AS defect_percentage
FROM production_results;