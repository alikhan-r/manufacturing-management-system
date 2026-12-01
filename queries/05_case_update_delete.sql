-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Part 5: CASE, UPDATE, DELETE (36-45)
-- =====================================================

-- 36. Өнімдерді бағасына қарай жіктеу

SELECT
    product_name,
    selling_price,
    CASE
        WHEN selling_price < 20000 THEN 'Budget'
        WHEN selling_price <= 50000 THEN 'Standard'
        ELSE 'Premium'
    END AS price_category
FROM products;


-- 37. Қоймадағы шикізаттың жеткіліктілігін анықтау

SELECT
    m.material_name,
    i.quantity,
    i.reserved_quantity,
    m.minimum_stock,
    CASE
        WHEN i.quantity - i.reserved_quantity
             < m.minimum_stock THEN 'Low Stock'
        ELSE 'Enough Stock'
    END AS stock_status
FROM inventory i
JOIN materials m
    ON i.material_id = m.material_id;


-- 38. Қызметкерлерді жалақы бойынша жіктеу

SELECT
    first_name,
    last_name,
    salary,
    CASE
        WHEN salary < 250000 THEN 'Junior'
        WHEN salary <= 400000 THEN 'Middle'
        ELSE 'Senior'
    END AS salary_category
FROM employees;


-- 39. Өндіріс сапасын бағалау

SELECT
    result_id,
    produced_quantity,
    defective_quantity,
    ROUND(
        defective_quantity * 100.0 /
        NULLIF(produced_quantity, 0), 2
    ) AS defect_rate,
    CASE
        WHEN defective_quantity = 0 THEN 'Excellent'
        WHEN defective_quantity * 100.0 /
             produced_quantity <= 3 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS quality_level
FROM production_results;


-- 40. Орташа бағадан қымбат өнімдер

SELECT product_name, selling_price
FROM products
WHERE selling_price > (
    SELECT AVG(selling_price)
    FROM products
);


-- 41. Орташа жалақыдан жоғары алатын қызметкерлер

SELECT first_name, last_name, position, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- 42. Өнім бағасын 10 пайызға көтеру

BEGIN;

UPDATE products
SET selling_price = selling_price * 1.10
WHERE product_id = 1
RETURNING product_id, product_name, selling_price;

ROLLBACK;


-- 43. Өнім рецептурасын (BOM) бекіту

BEGIN;

UPDATE bills_of_materials
SET is_approved = TRUE,
    approved_date = CURRENT_DATE
WHERE product_id = 1
AND version = '1.0'
RETURNING *;

ROLLBACK;


-- 44. Жоспарланған өндірістік тапсырысты іске қосу

BEGIN;

UPDATE production_orders
SET status = 'in_progress',
    start_date = CURRENT_DATE
WHERE order_id = 451
AND status = 'planned'
RETURNING *;

ROLLBACK;


-- 45. Болдырылмаған өндірістік тапсырысты жою

BEGIN;

DELETE FROM production_orders
WHERE order_id = 500
AND status = 'cancelled'
RETURNING *;

ROLLBACK;