-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Part 6: Business Analysis (46-50)
-- =====================================================

-- 46. Өндірілген өнімнің өзіндік құнын есептеу

WITH material_costs AS (
    SELECT
        order_id,
        SUM(quantity_used * unit_cost) AS material_cost
    FROM material_usage
    GROUP BY order_id
),
result_costs AS (
    SELECT
        order_id,
        SUM(produced_quantity) AS total_produced,
        SUM(labor_cost) AS labor_cost,
        SUM(overhead_cost) AS overhead_cost
    FROM production_results
    GROUP BY order_id
)
SELECT
    po.order_number,
    p.product_name,
    rc.total_produced,
    mc.material_cost,
    rc.labor_cost,
    rc.overhead_cost,
    ROUND(
        COALESCE(mc.material_cost, 0)
        + rc.labor_cost + rc.overhead_cost, 2
    ) AS total_cost,
    ROUND(
        (COALESCE(mc.material_cost, 0)
        + rc.labor_cost + rc.overhead_cost)
        / NULLIF(rc.total_produced, 0), 2
    ) AS cost_per_unit
FROM production_orders po
JOIN products p
    ON po.product_id = p.product_id
JOIN result_costs rc
    ON po.order_id = rc.order_id
LEFT JOIN material_costs mc
    ON po.order_id = mc.order_id
ORDER BY cost_per_unit DESC;


-- 47. Әр өнім бойынша ақау пайызын анықтау

SELECT
    p.product_name,
    SUM(pr.produced_quantity) AS total_produced,
    SUM(pr.good_quantity) AS good_products,
    SUM(pr.defective_quantity) AS defective_products,
    ROUND(
        SUM(pr.defective_quantity) * 100.0 /
        NULLIF(SUM(pr.produced_quantity), 0), 2
    ) AS defect_percentage
FROM production_results pr
JOIN production_orders po
    ON pr.order_id = po.order_id
JOIN products p
    ON po.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY defect_percentage DESC;


-- 48. Шикізат қорының жеткіліктілігін талдау

SELECT
    w.warehouse_name,
    m.material_name,
    i.quantity AS current_stock,
    i.reserved_quantity,
    i.quantity - i.reserved_quantity
        AS available_stock,
    m.minimum_stock,
    GREATEST(
        m.minimum_stock -
        (i.quantity - i.reserved_quantity), 0
    ) AS shortage,
    CASE
        WHEN i.quantity - i.reserved_quantity
             < m.minimum_stock THEN 'Purchase Required'
        ELSE 'Sufficient'
    END AS stock_status
FROM inventory i
JOIN materials m
    ON i.material_id = m.material_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
ORDER BY shortage DESC;


-- 49. Өндірістік желілердің тиімділігін анықтау

SELECT
    pl.line_name,
    COUNT(DISTINCT po.order_id) AS completed_orders,
    SUM(pr.produced_quantity) AS total_produced,
    SUM(pr.good_quantity) AS good_products,
    SUM(pr.production_hours) AS total_hours,
    ROUND(
        SUM(pr.good_quantity) /
        NULLIF(SUM(pr.production_hours), 0), 2
    ) AS good_products_per_hour,
    ROUND(
        SUM(pr.good_quantity) * 100.0 /
        NULLIF(SUM(pr.produced_quantity), 0), 2
    ) AS quality_percentage
FROM production_lines pl
JOIN production_orders po
    ON pl.line_id = po.line_id
JOIN production_results pr
    ON po.order_id = pr.order_id
WHERE po.status = 'completed'
GROUP BY pl.line_id, pl.line_name
ORDER BY good_products_per_hour DESC;


-- 50. Жеткізушілер бойынша сатып алу шығындары

SELECT
    s.supplier_name,
    s.country,
    COUNT(DISTINCT po.purchase_order_id)
        AS received_orders,
    SUM(pi.quantity) AS total_materials,
    ROUND(SUM(pi.total_price), 2)
        AS total_purchase_cost
FROM suppliers s
JOIN purchase_orders po
    ON s.supplier_id = po.supplier_id
JOIN purchase_order_items pi
    ON po.purchase_order_id = pi.purchase_order_id
WHERE po.status = 'received'
GROUP BY s.supplier_id, s.supplier_name, s.country
ORDER BY total_purchase_cost DESC;