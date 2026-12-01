-- =====================================================
-- CASE 23: MANUFACTURING MANAGEMENT SYSTEM
-- Qazaq Manufacturing
-- Student: Rakhim Alikhan
-- Teacher: Zupar
-- Database: manufacturing_management
-- PostgreSQL 17
-- =====================================================

BEGIN;

-- 1. Өнім категориялары
CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- 2. Өнімдер
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES product_categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    product_code VARCHAR(30) NOT NULL UNIQUE,
    unit VARCHAR(20) DEFAULT 'pcs',
    selling_price NUMERIC(12,2) NOT NULL CHECK (selling_price >= 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_at DATE DEFAULT CURRENT_DATE
);

-- 3. Жеткізушілер
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    country VARCHAR(100),
    city VARCHAR(100),
    phone VARCHAR(30),
    email VARCHAR(150) UNIQUE,
    rating NUMERIC(2,1) CHECK (rating BETWEEN 0 AND 5)
);

-- 4. Шикізаттар
CREATE TABLE materials (
    material_id SERIAL PRIMARY KEY,
    material_name VARCHAR(150) NOT NULL,
    material_code VARCHAR(30) NOT NULL UNIQUE,
    supplier_id INT REFERENCES suppliers(supplier_id),
    unit VARCHAR(20) NOT NULL,
    unit_cost NUMERIC(12,2) NOT NULL CHECK (unit_cost >= 0),
    minimum_stock NUMERIC(12,3) DEFAULT 0 CHECK (minimum_stock >= 0)
);

-- 5. Өндірістік желілер
CREATE TABLE production_lines (
    line_id SERIAL PRIMARY KEY,
    line_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    daily_capacity INT CHECK (daily_capacity > 0),
    status VARCHAR(30) DEFAULT 'active'
        CHECK (status IN ('active', 'maintenance', 'inactive'))
);

-- 6. Қызметкерлер
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    line_id INT REFERENCES production_lines(line_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    salary NUMERIC(12,2) CHECK (salary > 0),
    hire_date DATE NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(150) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE
);

-- 7. Өндірістік тапсырыстар
CREATE TABLE production_orders (
    order_id SERIAL PRIMARY KEY,
    order_number VARCHAR(30) NOT NULL UNIQUE,
    product_id INT NOT NULL REFERENCES products(product_id),
    line_id INT NOT NULL REFERENCES production_lines(line_id),
    employee_id INT REFERENCES employees(employee_id),
    planned_quantity INT NOT NULL CHECK (planned_quantity > 0),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    start_date DATE,
    end_date DATE,
    status VARCHAR(30) DEFAULT 'planned'
        CHECK (status IN (
            'planned', 'in_progress',
            'completed', 'cancelled'
        )),
    priority VARCHAR(20) DEFAULT 'normal'
        CHECK (priority IN ('low', 'normal', 'high')),
    CHECK (end_date >= start_date)
);

-- 8. Өнім рецептурасы (BOM)
CREATE TABLE bills_of_materials (
    bom_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id),
    material_id INT NOT NULL REFERENCES materials(material_id),
    quantity_required NUMERIC(12,3) NOT NULL
        CHECK (quantity_required > 0),
    version VARCHAR(20) DEFAULT '1.0',
    is_approved BOOLEAN DEFAULT FALSE,
    approved_date DATE,
    UNIQUE (product_id, material_id, version)
);

-- 9. Қоймалар
CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    address VARCHAR(200),
    capacity NUMERIC(14,3) CHECK (capacity > 0),
    manager_id INT REFERENCES employees(employee_id)
);

-- 10. Шикізат шығыны
CREATE TABLE material_usage (
    usage_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES production_orders(order_id),
    material_id INT NOT NULL REFERENCES materials(material_id),
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    quantity_used NUMERIC(12,3) NOT NULL CHECK (quantity_used > 0),
    unit_cost NUMERIC(12,2) NOT NULL CHECK (unit_cost >= 0),
    usage_date DATE DEFAULT CURRENT_DATE
);

-- 11. Өндіріс нәтижелері
CREATE TABLE production_results (
    result_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES production_orders(order_id),
    production_date DATE NOT NULL,
    produced_quantity INT NOT NULL CHECK (produced_quantity > 0),
    good_quantity INT NOT NULL CHECK (good_quantity >= 0),
    defective_quantity INT NOT NULL DEFAULT 0
        CHECK (defective_quantity >= 0),
    labor_cost NUMERIC(12,2) DEFAULT 0 CHECK (labor_cost >= 0),
    overhead_cost NUMERIC(12,2) DEFAULT 0 CHECK (overhead_cost >= 0),
    production_hours NUMERIC(8,2) CHECK (production_hours > 0),
    CHECK (
        produced_quantity = good_quantity + defective_quantity
    )
);

-- 12. Сапаны тексеру
CREATE TABLE quality_checks (
    check_id SERIAL PRIMARY KEY,
    result_id INT NOT NULL REFERENCES production_results(result_id),
    inspector_id INT REFERENCES employees(employee_id),
    check_date DATE DEFAULT CURRENT_DATE,
    checked_quantity INT NOT NULL CHECK (checked_quantity > 0),
    passed_quantity INT NOT NULL CHECK (passed_quantity >= 0),
    failed_quantity INT NOT NULL CHECK (failed_quantity >= 0),
    status VARCHAR(20) NOT NULL
        CHECK (status IN ('passed', 'failed', 'partial')),
    notes TEXT,
    CHECK (
        checked_quantity = passed_quantity + failed_quantity
    )
);

-- 13. Өнім ақаулары
CREATE TABLE defects (
    defect_id SERIAL PRIMARY KEY,
    check_id INT NOT NULL REFERENCES quality_checks(check_id),
    defect_type VARCHAR(100) NOT NULL,
    defect_quantity INT NOT NULL CHECK (defect_quantity > 0),
    severity VARCHAR(20)
        CHECK (severity IN ('minor', 'major', 'critical')),
    description TEXT,
    estimated_loss NUMERIC(12,2) DEFAULT 0
        CHECK (estimated_loss >= 0),
    detected_date DATE DEFAULT CURRENT_DATE
);

-- 14. Қойма қалдықтары
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    material_id INT NOT NULL REFERENCES materials(material_id),
    quantity NUMERIC(12,3) NOT NULL DEFAULT 0
        CHECK (quantity >= 0),
    reserved_quantity NUMERIC(12,3) DEFAULT 0
        CHECK (reserved_quantity >= 0),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (warehouse_id, material_id),
    CHECK (reserved_quantity <= quantity)
);

-- 15. Шикізат қозғалысы
CREATE TABLE stock_movements (
    movement_id SERIAL PRIMARY KEY,
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    material_id INT NOT NULL REFERENCES materials(material_id),
    employee_id INT REFERENCES employees(employee_id),
    movement_type VARCHAR(20) NOT NULL
        CHECK (movement_type IN ('IN', 'OUT')),
    quantity NUMERIC(12,3) NOT NULL CHECK (quantity > 0),
    movement_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reference_number VARCHAR(50),
    notes TEXT
);

-- 16. Сатып алу тапсырыстары
CREATE TABLE purchase_orders (
    purchase_order_id SERIAL PRIMARY KEY,
    purchase_number VARCHAR(30) NOT NULL UNIQUE,
    supplier_id INT NOT NULL REFERENCES suppliers(supplier_id),
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE DEFAULT CURRENT_DATE,
    expected_date DATE,
    received_date DATE,
    status VARCHAR(30) DEFAULT 'pending'
        CHECK (status IN (
            'pending', 'approved',
            'received', 'cancelled'
        )),
    CHECK (expected_date >= order_date),
    CHECK (received_date >= order_date)
);

-- 17. Сатып алу тапсырыстарының құрамы
CREATE TABLE purchase_order_items (
    item_id SERIAL PRIMARY KEY,
    purchase_order_id INT NOT NULL
        REFERENCES purchase_orders(purchase_order_id),
    material_id INT NOT NULL REFERENCES materials(material_id),
    quantity NUMERIC(12,3) NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    total_price NUMERIC(16,2)
        GENERATED ALWAYS AS (quantity * unit_price) STORED,
    UNIQUE (purchase_order_id, material_id)
);

COMMIT;

-- =====================================================
-- Кестелерді тексеру
-- =====================================================

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE';