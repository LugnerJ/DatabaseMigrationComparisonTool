DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    headcount INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code VARCHAR(50)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_street VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    project_code VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT,
    is_urgent BOOLEAN DEFAULT FALSE,
    milestone_id INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(100),
    billing_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    start_date DATE,
    end_date DATE,
    internal_ref_id VARCHAR(100)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_metadata TEXT;
ALTER TABLE departments ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_log_ref VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE tasks ADD COLUMN testing_coverage_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE project_assignments ADD COLUMN compliance_clearance_date DATE;

INSERT INTO departments (name, budget, location, cost_center_code) VALUES ('Engineering', 5000000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, location, cost_center_code) VALUES ('Human Resources', 1200000.00, 'San Francisco', 'HR-002');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 120000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', 95000, 1, 'Junior Engineer');
INSERT INTO tasks (title, description, priority, status) VALUES ('Database Migration', 'Migrate production database', 1, 'In Progress');
INSERT INTO tasks (title, description, priority, status) VALUES ('Security Audit', 'Review system security', 2, 'Pending');
INSERT INTO project_assignments (employee_id, task_id, role_name, billing_rate) VALUES (1, 1, 'Lead Developer', 150.00);
INSERT INTO project_assignments (employee_id, task_id, role_name, billing_rate) VALUES (2, 2, 'Assistant', 80.00);

ALTER TABLE departments ADD COLUMN performance_metric_a INTEGER;
ALTER TABLE departments ADD COLUMN performance_metric_b INTEGER;
ALTER TABLE departments ADD COLUMN performance_metric_c INTEGER;
ALTER TABLE departments ADD COLUMN performance_metric_d INTEGER;
ALTER TABLE departments ADD COLUMN performance_metric_e INTEGER;
ALTER TABLE employees ADD COLUMN performance_metric_a INTEGER;
ALTER TABLE employees ADD COLUMN performance_metric_b INTEGER;
ALTER TABLE employees ADD COLUMN performance_metric_c INTEGER;
ALTER TABLE employees ADD COLUMN performance_metric_d INTEGER;
ALTER TABLE employees ADD COLUMN performance_metric_e INTEGER;
ALTER TABLE tasks ADD COLUMN performance_metric_a INTEGER;
ALTER TABLE tasks ADD COLUMN performance_metric_b INTEGER;
ALTER TABLE tasks ADD COLUMN performance_metric_c INTEGER;
ALTER TABLE tasks ADD COLUMN performance_metric_d INTEGER;
ALTER TABLE tasks ADD COLUMN performance_metric_e INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_a INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_b INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_c INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_d INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_e INTEGER;