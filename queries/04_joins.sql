-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Part 4: JOIN Queries (26-35)
-- =====================================================

-- 26. Өнімдер және олардың категориялары

SELECT
    p.product_name,
    c.category_name,
    p.selling_price
FROM products p
INNER JOIN product_categories c
    ON p.category_id = c.category_id;


-- 27. Шикізаттар және жеткізушілер

SELECT
    m.material_name,
    m.unit_cost,
    s.supplier_name,
    s.country
FROM materials m
INNER JOIN suppliers s
    ON m.supplier_id = s.supplier_id;


-- 28. Қызметкерлер және өндірістік желілер

SELECT
    e.first_name,
    e.last_name,
    e.position,
    pl.line_name,
    e.salary
FROM employees e
LEFT JOIN production_lines pl
    ON e.line_id = pl.line_id;


-- 29. Өндірістік тапсырыстар және өнімдер

SELECT
    po.order_number,
    p.product_name,
    po.planned_quantity,
    po.status
FROM production_orders po
INNER JOIN products p
    ON po.product_id = p.product_id;


-- 30. Өнім өндіруге қажетті шикізаттар (BOM)

SELECT
    p.product_name,
    m.material_name,
    b.quantity_required,
    m.unit,
    b.is_approved
FROM bills_of_materials b
INNER JOIN products p
    ON b.product_id = p.product_id
INNER JOIN materials m
    ON b.material_id = m.material_id;


-- 31. Қоймалардағы шикізат қалдықтары

SELECT
    w.warehouse_name,
    m.material_name,
    i.quantity,
    i.reserved_quantity,
    i.quantity - i.reserved_quantity
        AS available_quantity
FROM inventory i
INNER JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
INNER JOIN materials m
    ON i.material_id = m.material_id;


-- 32. Барлық тапсырыстар және өндіріс нәтижелері

SELECT
    po.order_number,
    po.status,
    po.planned_quantity,
    pr.produced_quantity,
    pr.good_quantity,
    pr.defective_quantity
FROM production_orders po
LEFT JOIN production_results pr
    ON po.order_id = pr.order_id;


-- 33. Барлық жеткізушілер және сатып алу тапсырыстары

SELECT
    s.supplier_name,
    po.purchase_number,
    po.order_date,
    po.status
FROM purchase_orders po
RIGHT JOIN suppliers s
    ON po.supplier_id = s.supplier_id;


-- 34. Сапаны тексеру және анықталған ақаулар

SELECT
    qc.check_id,
    qc.checked_quantity,
    qc.passed_quantity,
    qc.failed_quantity,
    d.defect_type,
    d.severity,
    d.estimated_loss
FROM quality_checks qc
FULL OUTER JOIN defects d
    ON qc.check_id = d.check_id;


-- 35. Сатып алу тапсырыстарының толық ақпараты

SELECT
    po.purchase_number,
    s.supplier_name,
    w.warehouse_name,
    m.material_name,
    pi.quantity,
    pi.unit_price,
    pi.total_price,
    po.status
FROM purchase_order_items pi
INNER JOIN purchase_orders po
    ON pi.purchase_order_id = po.purchase_order_id
INNER JOIN suppliers s
    ON po.supplier_id = s.supplier_id
INNER JOIN warehouses w
    ON po.warehouse_id = w.warehouse_id
INNER JOIN materials m
    ON pi.material_id = m.material_id
ORDER BY po.purchase_number;