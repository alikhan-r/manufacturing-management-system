-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Part 1: Basic Queries (1-5)
-- =====================================================

-- 1. Барлық өнімдерді шығару

SELECT *
FROM products;


-- 2. Өнімдердің атауы, коды және бағасы

SELECT
    product_name,
    product_code,
    selling_price
FROM products;


-- 3. Барлық жеткізушілерді шығару

SELECT
    supplier_name,
    country,
    city,
    rating
FROM suppliers;


-- 4. Қызметкерлердің аты-жөні және жалақысы

SELECT
    first_name,
    last_name,
    position,
    salary
FROM employees;


-- 5. Өндірістік тапсырыстар туралы ақпарат

SELECT
    order_number,
    planned_quantity,
    order_date,
    status
FROM production_orders;