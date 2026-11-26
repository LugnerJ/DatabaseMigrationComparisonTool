DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ'
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(100)
);

INSERT INTO departments VALUES (1, 'Engineering', 'NYC');
INSERT INTO departments VALUES (2, 'Marketing', 'SF');
INSERT INTO departments VALUES (3, 'HR', 'NYC');

INSERT INTO employees VALUES (101, 'Alice Smith', 'alice@example.com', 1, '2022-01-10', 85000);
INSERT INTO employees VALUES (102, 'Bob Jones', 'bob@example.com', 2, '2022-02-15', 72000);
INSERT INTO employees VALUES (103, 'Charlie Brown', 'charlie@example.com', 1, '2023-03-20', 95000);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 500000, 'Active');
INSERT INTO projects VALUES (502, 'Brand Overhaul', '2024-05-01', '2024-08-01', 150000, 'Planning');

INSERT INTO project_tasks VALUES (1001, 501, 'Setup Kubernetes Cluster', 1, 160);
INSERT INTO project_tasks VALUES (1002, 501, 'Database Tuning', 2, 80);
INSERT INTO project_tasks VALUES (1003, 502, 'Social Media Campaign', 1, 40);

INSERT INTO project_assignments VALUES (1, 101, 1001, '2024-01-05', 'Lead Engineer');
INSERT INTO project_assignments VALUES (2, 103, 1002, '2024-01-10', 'DBA');
INSERT INTO project_assignments VALUES (3, 102, 1003, '2024-05-05', 'Marketing Specialist');

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON employees TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT ON project_tasks TO worker_role;
GRANT SELECT ON project_assignments TO worker_role;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT manager_role TO app_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;