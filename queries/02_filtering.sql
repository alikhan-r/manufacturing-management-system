-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Part 2: Filtering Queries (6-15)
-- =====================================================

-- 6. Бағасы 30000 теңгеден жоғары өнімдер

SELECT *
FROM products
WHERE selling_price > 30000;


-- 7. Белсенді өнімдерді шығару

SELECT *
FROM products
WHERE is_active = TRUE;


-- 8. Қазақстандық жеткізушілер

SELECT *
FROM suppliers
WHERE country = 'Kazakhstan';


-- 9. Жалақысы 300000 теңгеден жоғары қызметкерлер

SELECT first_name, last_name, position, salary
FROM employees
WHERE salary > 300000
ORDER BY salary DESC;


-- 10. Бағасы 10000 мен 40000 аралығындағы өнімдер

SELECT product_name, selling_price
FROM products
WHERE selling_price BETWEEN 10000 AND 40000;


-- 11. Аяқталған өндірістік тапсырыстар

SELECT *
FROM production_orders
WHERE status = 'completed';


-- 12. Басымдылығы жоғары тапсырыстар

SELECT order_number, planned_quantity, priority
FROM production_orders
WHERE priority = 'high';


-- 13. Атауында Steel сөзі кездесетін шикізаттар

SELECT *
FROM materials
WHERE material_name ILIKE '%Steel%';


-- 14. Қоймадағы қалдығы 100-ден аз шикізаттар

SELECT *
FROM inventory
WHERE quantity < 100;


-- 15. Ең қымбат 10 өнім

SELECT product_name, product_code, selling_price
FROM products
ORDER BY selling_price DESC
LIMIT 10;