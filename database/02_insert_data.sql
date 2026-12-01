-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Part 2: Insert Data
-- =====================================================

BEGIN;

-- 1. Өнім категориялары
INSERT INTO product_categories
(category_name, description)
SELECT name, 'Manufacturing category'
FROM unnest(ARRAY[
    'Furniture',
    'Metal Products',
    'Plastic Products',
    'Electronics',
    'Textiles',
    'Construction Materials',
    'Packaging',
    'Automotive Parts',
    'Industrial Equipment',
    'Household Products'
]) AS t(name);

-- 2. Өнімдер
INSERT INTO products
(category_id, product_name, product_code, unit,
 selling_price, is_active, created_at)
SELECT
    ((g - 1) % 10) + 1,
    (ARRAY[
        'Table', 'Metal Frame', 'Plastic Container',
        'Control Panel', 'Fabric', 'Building Panel',
        'Packaging Box', 'Engine Part',
        'Industrial Pump', 'Household Item'
    ])[((g - 1) % 10) + 1] || ' ' || g,
    'PRD-' || LPAD(g::TEXT, 4, '0'),
    'pcs',
    5000 + g * 750,
    g % 15 <> 0,
    CURRENT_DATE - g
FROM generate_series(1, 100) AS g;

-- 3. Жеткізушілер
INSERT INTO suppliers
(supplier_name, country, city, phone, email, rating)
SELECT
    'Supplier ' || g,
    (ARRAY['Kazakhstan', 'China', 'Turkey'])
        [((g - 1) % 3) + 1],
    (ARRAY['Almaty', 'Beijing', 'Istanbul'])
        [((g - 1) % 3) + 1],
    '+7700' || LPAD(g::TEXT, 7, '0'),
    'supplier' || g || '@example.com',
    ROUND((3 + random() * 2)::NUMERIC, 1)
FROM generate_series(1, 30) AS g;

-- 4. Шикізаттар
INSERT INTO materials
(material_name, material_code, supplier_id,
 unit, unit_cost, minimum_stock)
SELECT
    (ARRAY[
        'Steel', 'Wood', 'Plastic', 'Aluminium',
        'Copper', 'Glass', 'Fabric', 'Rubber',
        'Paint', 'Cardboard'
    ])[((g - 1) % 10) + 1] || ' ' || g,
    'MAT-' || LPAD(g::TEXT, 4, '0'),
    ((g - 1) % 30) + 1,
    'kg',
    100 + g * 25,
    100 + g * 5
FROM generate_series(1, 100) AS g;

-- 5. Өндірістік желілер
INSERT INTO production_lines
(line_name, location, daily_capacity, status)
SELECT
    'Production Line ' || g,
    'Workshop ' || (((g - 1) % 5) + 1),
    500 + g * 100,
    CASE
        WHEN g = 10 THEN 'inactive'
        WHEN g = 9 THEN 'maintenance'
        ELSE 'active'
    END
FROM generate_series(1, 10) AS g;

-- 6. Қызметкерлер
INSERT INTO employees
(line_id, first_name, last_name, position,
 salary, hire_date, phone, email, is_active)
SELECT
    ((g - 1) % 10) + 1,
    (ARRAY[
        'Alikhan', 'Nurasyl', 'Aidos',
        'Daniyar', 'Arman', 'Aruzhan',
        'Amina', 'Dana', 'Aigerim', 'Asel'
    ])[((g - 1) % 10) + 1],
    (ARRAY[
        'Rakhimov', 'Saparov', 'Aliyev',
        'Omarov', 'Karimov', 'Nurgaliyev'
    ])[((g - 1) % 6) + 1],
    (ARRAY[
        'Engineer', 'Operator', 'Manager',
        'Inspector', 'Technician'
    ])[((g - 1) % 5) + 1],
    180000 + g * 2500,
    CURRENT_DATE - (g * 7),
    '+7701' || LPAD(g::TEXT, 7, '0'),
    'employee' || g || '@example.com',
    TRUE
FROM generate_series(1, 150) AS g;

-- 7. Өндірістік тапсырыстар
INSERT INTO production_orders
(order_number, product_id, line_id, employee_id,
 planned_quantity, order_date, start_date,
 end_date, status, priority)
SELECT
    'PO-' || LPAD(g::TEXT, 5, '0'),
    ((g - 1) % 100) + 1,
    ((g - 1) % 8) + 1,
    ((g - 1) % 150) + 1,
    100 + (g % 20) * 25,
    CURRENT_DATE - 600 + g,
    CASE WHEN g <= 450
         THEN CURRENT_DATE - 599 + g END,
    CASE WHEN g <= 400
         THEN CURRENT_DATE - 595 + g END,
    CASE
        WHEN g <= 400 THEN 'completed'
        WHEN g <= 450 THEN 'in_progress'
        WHEN g <= 480 THEN 'planned'
        ELSE 'cancelled'
    END,
    (ARRAY['low', 'normal', 'high'])
        [((g - 1) % 3) + 1]
FROM generate_series(1, 500) AS g;

-- 8. Өнім рецептурасы (BOM)
INSERT INTO bills_of_materials
(product_id, material_id, quantity_required,
 version, is_approved, approved_date)
SELECT
    p,
    ((p + k - 2) % 100) + 1,
    1 + k * 0.5,
    '1.0',
    TRUE,
    CURRENT_DATE - 700
FROM generate_series(1, 100) AS p
CROSS JOIN generate_series(1, 3) AS k;

-- 9. Қоймалар
INSERT INTO warehouses
(warehouse_name, city, address, capacity, manager_id)
SELECT
    'Warehouse ' || g,
    (ARRAY[
        'Almaty', 'Astana', 'Shymkent',
        'Karaganda', 'Aktobe'
    ])[((g - 1) % 5) + 1],
    'Industrial Zone, Building ' || g,
    1500000 + g * 100000,
    g
FROM generate_series(1, 10) AS g;

-- 10. Шикізат шығыны
INSERT INTO material_usage
(order_id, material_id, warehouse_id,
 quantity_used, unit_cost, usage_date)
SELECT
    po.order_id,
    bom.material_id,
    ((po.order_id - 1) % 10) + 1,
    bom.quantity_required * po.planned_quantity,
    m.unit_cost,
    po.start_date
FROM production_orders po
JOIN bills_of_materials bom
    ON po.product_id = bom.product_id
JOIN materials m
    ON bom.material_id = m.material_id
WHERE po.status = 'completed';

-- 11. Өндіріс нәтижелері
INSERT INTO production_results
(order_id, production_date, produced_quantity,
 good_quantity, defective_quantity,
 labor_cost, overhead_cost, production_hours)
SELECT
    order_id,
    end_date,
    planned_quantity,
    planned_quantity -
        CASE WHEN order_id <= 300
             THEN 1 + order_id % 10 ELSE 0 END,
    CASE WHEN order_id <= 300
         THEN 1 + order_id % 10 ELSE 0 END,
    20000 + order_id * 100,
    10000 + order_id * 50,
    4 + order_id % 12
FROM production_orders
WHERE status = 'completed';

-- 12. Сапаны тексеру
INSERT INTO quality_checks
(result_id, inspector_id, check_date,
 checked_quantity, passed_quantity,
 failed_quantity, status, notes)
SELECT
    result_id,
    4 + ((result_id - 1) % 30) * 5,
    production_date,
    produced_quantity,
    good_quantity,
    defective_quantity,
    CASE
        WHEN defective_quantity = 0 THEN 'passed'
        ELSE 'partial'
    END,
    'Standard quality inspection'
FROM production_results;

-- 13. Өнім ақаулары
INSERT INTO defects
(check_id, defect_type, defect_quantity,
 severity, description, estimated_loss, detected_date)
SELECT
    check_id,
    (ARRAY[
        'Surface damage',
        'Incorrect size',
        'Assembly error',
        'Material defect',
        'Color mismatch'
    ])[((check_id - 1) % 5) + 1],
    failed_quantity,
    (ARRAY['minor', 'major', 'critical'])
        [((check_id - 1) % 3) + 1],
    'Detected during quality inspection',
    failed_quantity * 1500,
    check_date
FROM quality_checks
WHERE failed_quantity > 0;

-- 14. Қойма қалдықтары
INSERT INTO inventory
(warehouse_id, material_id, quantity,
 reserved_quantity, last_updated)
SELECT
    w,
    m,
    CASE
        WHEN m % 10 = 0 THEN 50
        ELSE 1000 + m * 15 + w * 10
    END,
    CASE
        WHEN m % 10 = 0 THEN 10
        ELSE 100
    END,
    CURRENT_TIMESTAMP
FROM generate_series(1, 10) AS w
CROSS JOIN generate_series(1, 100) AS m;

-- 15. Шикізат қозғалысы
INSERT INTO stock_movements
(warehouse_id, material_id, employee_id,
 movement_type, quantity, movement_date,
 reference_number, notes)
SELECT
    ((g - 1) % 10) + 1,
    ((g - 1) % 100) + 1,
    ((g - 1) % 150) + 1,
    CASE WHEN g <= 1000 THEN 'IN' ELSE 'OUT' END,
    10 + g % 500,
    CURRENT_TIMESTAMP - g * INTERVAL '2 hours',
    'MOV-' || LPAD(g::TEXT, 5, '0'),
    'Warehouse operation'
FROM generate_series(1, 2000) AS g;

-- 16. Сатып алу тапсырыстары
INSERT INTO purchase_orders
(purchase_number, supplier_id, warehouse_id,
 employee_id, order_date, expected_date,
 received_date, status)
SELECT
    'PUR-' || LPAD(g::TEXT, 5, '0'),
    ((g - 1) % 30) + 1,
    ((g - 1) % 10) + 1,
    ((g - 1) % 150) + 1,
    CURRENT_DATE - 400 + g,
    CURRENT_DATE - 390 + g,
    CASE WHEN g <= 200
         THEN CURRENT_DATE - 392 + g END,
    CASE
        WHEN g <= 200 THEN 'received'
        WHEN g <= 250 THEN 'approved'
        WHEN g <= 280 THEN 'pending'
        ELSE 'cancelled'
    END
FROM generate_series(1, 300) AS g;

-- 17. Сатып алу тапсырыстарының құрамы
INSERT INTO purchase_order_items
(purchase_order_id, material_id, quantity, unit_price)
SELECT
    po.purchase_order_id,
    m.material_id,
    100 + k * 50,
    m.unit_cost
FROM purchase_orders po
CROSS JOIN generate_series(0, 2) AS k
JOIN materials m
    ON m.material_id = po.supplier_id + k * 30;

COMMIT;

-- =====================================================
-- Мәліметтер санын тексеру
-- =====================================================

SELECT 'product_categories' AS table_name,
       COUNT(*) AS total FROM product_categories
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'materials', COUNT(*) FROM materials
UNION ALL
SELECT 'production_lines', COUNT(*) FROM production_lines
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'production_orders', COUNT(*) FROM production_orders
UNION ALL
SELECT 'bills_of_materials', COUNT(*) FROM bills_of_materials
UNION ALL
SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL
SELECT 'material_usage', COUNT(*) FROM material_usage
UNION ALL
SELECT 'production_results', COUNT(*) FROM production_results
UNION ALL
SELECT 'quality_checks', COUNT(*) FROM quality_checks
UNION ALL
SELECT 'defects', COUNT(*) FROM defects
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory
UNION ALL
SELECT 'stock_movements', COUNT(*) FROM stock_movements
UNION ALL
SELECT 'purchase_orders', COUNT(*) FROM purchase_orders
UNION ALL
SELECT 'purchase_order_items', COUNT(*) FROM purchase_order_items;