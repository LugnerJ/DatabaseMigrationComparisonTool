DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_code VARCHAR(10),
    floor_number INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address VARCHAR(200),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    birth_date DATE,
    is_full_time BOOLEAN DEFAULT TRUE,
    contract_start DATE,
    contract_end DATE,
    emergency_contact VARCHAR(100),
    social_security_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    priority_level INTEGER,
    description TEXT,
    manager_id INTEGER REFERENCES employees(emp_id),
    client_name VARCHAR(100),
    is_internal BOOLEAN,
    region VARCHAR(50),
    project_code VARCHAR(20),
    notes TEXT,
    phase VARCHAR(20),
    compliance_score INTEGER,
    last_audit_date DATE
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    join_date DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(20),
    department_override INTEGER,
    remarks TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(10),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_update TEXT,
    milestone_id INTEGER,
    dependency_id INTEGER,
    category VARCHAR(50),
    created_by VARCHAR(50),
    last_modified_by VARCHAR(50),
    version_number INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON employees TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT developer_role TO guest_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO projects (project_id, project_name, status, dept_id) VALUES (1001, 'Migration V1', 'Active', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (5001, 1001, 'Setup DB', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (5002, 1001, 'Refactor Queries', 102);
INSERT INTO project_members (membership_id, project_id, emp_id, role_assigned) VALUES (1, 1001, 101, 'Lead');
INSERT INTO project_members (membership_id, project_id, emp_id, role_assigned) VALUES (2, 1001, 102, 'Developer');
UPDATE departments SET budget = 600000.00 WHERE dept_id = 1;
UPDATE employees SET salary = 95000.00 WHERE emp_id = 101;
UPDATE projects SET budget_allocated = 100000.00 WHERE project_id = 1001;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 5001;
COMMIT;