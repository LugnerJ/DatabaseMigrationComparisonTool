DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    base_salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Design', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'Management', 'Building C');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, base_salary) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, base_salary) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, 90000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, base_salary) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, 75000.00);

INSERT INTO projects (project_id, project_name, start_date, budget, status) VALUES (501, 'Alpha', '2023-01-01', 500000.00, 'active');
INSERT INTO projects (project_id, project_name, start_date, budget, status) VALUES (502, 'Beta', '2023-06-01', 250000.00, 'planned');

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, priority, estimated_hours) VALUES (1001, 501, 'Database Schema Design', 101, 1, 40);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, priority, estimated_hours) VALUES (1002, 501, 'API Development', 102, 2, 80);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, priority, estimated_hours) VALUES (1003, 502, 'UI Prototyping', 103, 1, 60);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, allocation_percentage) VALUES (1, 501, 101, 'Lead Dev', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, allocation_percentage) VALUES (2, 501, 102, 'Backend Dev', 50);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, allocation_percentage) VALUES (3, 502, 103, 'Lead Designer', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN deadline_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE tasks ADD COLUMN is_blocking BOOLEAN DEFAULT false;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT true;
ALTER TABLE projects ADD COLUMN estimated_completion DATE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN report_to_manager BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level_required INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE tasks ADD COLUMN sub_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE tasks ADD COLUMN review_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_rate NUMERIC(5, 2)