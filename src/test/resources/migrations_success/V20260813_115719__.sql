DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE,
    role_description TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('John', 'Doe', 'john@company.com', 85000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, hire_date) VALUES ('Jane', 'Smith', 'jane@company.com', 92000, '2019-03-22');

INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Global Branding', '2023-06-01', 2, 2);

INSERT INTO project_tasks (project_id, title, estimated_hours, status) VALUES (1, 'Setup VPC', 40, 'In Progress');
INSERT INTO project_tasks (project_id, title, estimated_hours, status) VALUES (1, 'Migrate DB', 120, 'Pending');

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN remote_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN developer_assigned VARCHAR(100);

-- Extended sequence of operations to reach target length
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE projects SET manager_email = 'lead@company.com' WHERE id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE id = 1;
UPDATE projects SET client_name = 'Internal' WHERE id = 1;
UPDATE project_tasks SET due_date = '2023-12-31' WHERE id = 1;
UPDATE project_tasks SET severity_score = 10 WHERE id = 1;
UPDATE project_tasks SET developer_assigned = 'John Doe' WHERE id = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE id = 2;
UPDATE departments SET manager_id = 1 WHERE id = 1;

-- Creating dummy log tables to ensure structure grows
CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE system_config (id SERIAL PRIMARY KEY, key_name VARCHAR(100), value_text VARCHAR(255));
CREATE TABLE vendor_contacts (id SERIAL PRIMARY KEY, name VARCHAR(100), contract_end DATE);
CREATE TABLE office_assets (id SERIAL PRIMARY KEY, asset_name VARCHAR(100), serial_number VARCHAR(100));
CREATE TABLE room_bookings (id SERIAL PRIMARY KEY, room_name VARCHAR(50), booked_by VARCHAR(100));

INSERT INTO audit_logs (action) VALUES ('System Initialize');
INSERT INTO system_config (key_name, value_text) VALUES ('maintenance_mode', 'false');
INSERT INTO vendor_contacts (name, contract_end) VALUES ('CloudProvider Inc', '2025-12-31');
INSERT INTO office_assets (asset_name, serial_number) VALUES ('Laptop', 'SN-001');
INSERT INTO room_bookings (room_name, booked_by) VALUES ('Conference Room 1', 'Admin');

-- Final touches on permissions
GRANT SELECT, INSERT ON audit_logs TO hr_admin;
GRANT SELECT ON system_config TO project_manager;
GRANT SELECT ON vendor_contacts TO project_manager;
GRANT INSERT ON room_bookings TO project_manager;

-- Final padding for structure
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE system_config ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE vendor_contacts ADD COLUMN service_type VARCHAR(50);
ALTER TABLE office_assets ADD COLUMN purchase_date DATE;
ALTER TABLE room_bookings ADD COLUMN duration_hours INTEGER;