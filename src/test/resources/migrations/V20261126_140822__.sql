DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    task_id INTEGER REFERENCES tasks(task_id),
    start_date DATE,
    end_date DATE,
    notes TEXT
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);

INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Fix API', 'Resolve memory leak', 1, 1);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('Update UI', 'Improve accessibility', 2, 2);
INSERT INTO tasks (title, description, priority, assigned_to) VALUES ('SEO Audit', 'Check keywords', 3, 3);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_value INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN platform VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN is_full_time BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN conference_room_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_access_level INTEGER;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN blockers_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qc_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN tax_rate NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN delivery_method VARCHAR(100)