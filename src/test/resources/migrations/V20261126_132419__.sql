DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER DEFAULT 0,
    performance_rating INTEGER DEFAULT 3
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_per_week INTEGER DEFAULT 40
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget, active) VALUES ('Engineering', 'New York', 500000.00, TRUE);
INSERT INTO departments (name, location, budget, active) VALUES ('Human Resources', 'London', 150000.00, TRUE);
INSERT INTO departments (name, location, budget, active) VALUES ('Sales', 'Tokyo', 300000.00, TRUE);
INSERT INTO departments (name, location, budget, active) VALUES ('Marketing', 'Berlin', 200000.00, TRUE);
INSERT INTO departments (name, location, budget, active) VALUES ('Operations', 'Paris', 250000.00, TRUE);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, is_manager) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1, TRUE);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, is_manager) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, 1, FALSE);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, is_manager) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000, 2, TRUE);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, is_manager) VALUES ('David', 'Wilson', 'david@company.com', 80000, 3, FALSE);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, is_manager) VALUES ('Eve', 'Davis', 'eve@company.com', 90000, 4, TRUE);

INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, manager_id) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'active', 1, 100000, 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, manager_id) VALUES ('HR Portal', '2024-02-01', '2024-06-30', 'in_progress', 2, 50000, 3);
INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, manager_id) VALUES ('Market Expansion', '2024-03-01', '2025-03-01', 'planned', 3, 150000, 5);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level, estimated_hours) VALUES (1, 'Architectural Review', 'Review infrastructure', 1, '2024-03-01', TRUE, 5, 20);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level, estimated_hours) VALUES (1, 'Database Refactor', 'Optimize queries', 2, '2024-04-01', FALSE, 4, 40);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level, estimated_hours) VALUES (2, 'UI Design', 'Create wireframes', 3, '2024-03-15', FALSE, 3, 30);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level, estimated_hours) VALUES (3, 'Lead Generation', 'Cold calling', 4, '2024-05-01', FALSE, 2, 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_worked_total INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN performance_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50) DEFAULT 'English';
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_party VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN cache_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN printer_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_card_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN vpn_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE project_members ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN equipment_issued_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_transfer_date DATE;