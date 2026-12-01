-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Constraints and Indexes

BEGIN;

-- Constraints

ALTER TABLE products
ADD CONSTRAINT chk_product_price
CHECK (selling_price > 0);

ALTER TABLE materials
ADD CONSTRAINT chk_material_cost
CHECK (unit_cost > 0);

ALTER TABLE employees
ADD CONSTRAINT chk_employee_salary
CHECK (salary > 0);

ALTER TABLE production_orders
ADD CONSTRAINT chk_planned_quantity
CHECK (planned_quantity > 0);

ALTER TABLE inventory
ADD CONSTRAINT chk_inventory_quantity
CHECK (quantity >= 0);

ALTER TABLE inventory
ADD CONSTRAINT chk_reserved_quantity
CHECK (reserved_quantity >= 0
AND reserved_quantity <= quantity);

ALTER TABLE suppliers
ADD CONSTRAINT chk_supplier_rating
CHECK (rating BETWEEN 0 AND 5);

ALTER TABLE production_results
ADD CONSTRAINT chk_production_quantity
CHECK (produced_quantity =
good_quantity + defective_quantity);

ALTER TABLE quality_checks
ADD CONSTRAINT chk_quality_quantity
CHECK (checked_quantity =
passed_quantity + failed_quantity);

ALTER TABLE purchase_order_items
ADD CONSTRAINT chk_purchase_quantity
CHECK (quantity > 0 AND unit_price > 0);

-- Indexes

CREATE INDEX IF NOT EXISTS idx_products_category
ON products(category_id);

CREATE INDEX IF NOT EXISTS idx_materials_supplier
ON materials(supplier_id);

CREATE INDEX IF NOT EXISTS idx_employees_line
ON employees(line_id);

CREATE INDEX IF NOT EXISTS idx_orders_product
ON production_orders(product_id);

CREATE INDEX IF NOT EXISTS idx_orders_status
ON production_orders(status);

CREATE INDEX IF NOT EXISTS idx_orders_date
ON production_orders(order_date);

CREATE INDEX IF NOT EXISTS idx_bom_product
ON bills_of_materials(product_id);

CREATE INDEX IF NOT EXISTS idx_usage_order
ON material_usage(order_id);

CREATE INDEX IF NOT EXISTS idx_results_order
ON production_results(order_id);

CREATE INDEX IF NOT EXISTS idx_quality_result
ON quality_checks(result_id);

CREATE INDEX IF NOT EXISTS idx_inventory_material
ON inventory(material_id);

CREATE INDEX IF NOT EXISTS idx_movements_date
ON stock_movements(movement_date);

CREATE INDEX IF NOT EXISTS idx_purchase_supplier
ON purchase_orders(supplier_id);

COMMIT;

-- Индекстерді тексеру

SELECT tablename, indexname
FROM pg_indexes
WHERE schemaname = 'public'
AND indexname LIKE 'idx_%'
ORDER BY tablename;