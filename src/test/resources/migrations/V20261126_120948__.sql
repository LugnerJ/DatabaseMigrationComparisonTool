DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_rating INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER,
    FOREIGN KEY (owner_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    description TEXT,
    assigned_to INTEGER,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    assignment_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'Building B', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'Building C', CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000.00, 5);
INSERT INTO employees VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 85000.00, 4);
INSERT INTO employees VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-20', 70000.00, 4);
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 101);
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-02-01', '2023-08-01', 'Planning', 2, 103);
INSERT INTO project_tasks VALUES (5001, 1001, 'Setup Database', 102, '2023-03-01', 40, 35);
INSERT INTO project_tasks VALUES (5002, 1001, 'API Development', 101, '2023-04-01', 100, 90);
INSERT INTO project_tasks VALUES (5003, 1002, 'Logo Design', 103, '2023-03-15', 20, 15);
INSERT INTO project_assignments VALUES (9001, 1001, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments VALUES (9002, 1001, 102, 'Backend Developer', '2023-01-05');
INSERT INTO project_assignments VALUES (9003, 1002, 103, 'Creative Director', '2023-02-01');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT '000-000-0000';
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50) DEFAULT 'Main';
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100) DEFAULT 'General';
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN region VARCHAR(50) DEFAULT 'Global';
ALTER TABLE employees ADD COLUMN termination_date DATE DEFAULT NULL;
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50) DEFAULT 'GENERIC';
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20) DEFAULT 'CC000';
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50) DEFAULT 'Discovery';
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER DEFAULT NULL;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255) DEFAULT 'none@company.com';
ALTER TABLE employees ADD COLUMN skills_summary TEXT DEFAULT '';
ALTER TABLE projects ADD COLUMN stakeholders TEXT DEFAULT '';
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT DEFAULT '';
ALTER TABLE project_assignments ADD COLUMN comments TEXT DEFAULT '';