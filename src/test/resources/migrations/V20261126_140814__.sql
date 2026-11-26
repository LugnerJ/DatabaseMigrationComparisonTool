DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS system_audit_trails;
DROP TABLE IF EXISTS hardware_assets;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS app_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    floor_count INTEGER DEFAULT 1
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    location_id INTEGER REFERENCES office_locations(location_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    target_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE hardware_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_type VARCHAR(50),
    serial_number VARCHAR(100) UNIQUE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    purchase_price NUMERIC(12, 2)
);

CREATE TABLE system_audit_trails (
    trail_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(100),
    phone_number VARCHAR(20),
    notes TEXT
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100),
    quantity_delta INTEGER,
    processed_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE office_locations ADD COLUMN street_address VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN building_name VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN capacity_limit INTEGER;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE hardware_assets ADD COLUMN model_name VARCHAR(100);
ALTER TABLE hardware_assets ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE hardware_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE hardware_assets ADD COLUMN is_depreciated BOOLEAN DEFAULT FALSE;
ALTER TABLE hardware_assets ADD COLUMN last_maintenance_date DATE;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hardware_assets TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON client_contacts TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_logs TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO app_user;
GRANT SELECT ON system_audit_trails TO audit_user;
GRANT INSERT ON system_audit_trails TO app_user;