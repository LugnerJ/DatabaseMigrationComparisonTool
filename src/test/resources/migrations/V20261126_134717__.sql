DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_team_lead;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO dev_team_lead;
GRANT SELECT ON employees TO dev_team_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_team_lead;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO dev_team_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_team_lead;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Legal', 'Building E', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'asmith@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bjones@corp.com', '2021-03-22', 1, 92000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'cbrown@corp.com', '2019-11-10', 2, 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (104, 'Diana', 'Prince', 'dprince@corp.com', '2022-07-01', 3, 65000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (105, 'Edward', 'Norton', 'enorton@corp.com', '2023-01-10', 4, 70000);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (5001, 'Cloud Migration', '2023-09-01', 101, 'active');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (5002, 'Brand Refresh', '2023-10-01', 103, 'planned');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (5003, 'Global Sales Expansion', '2023-11-01', 105, 'active');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (9001, 5001, 'Setup AWS environment', 1, '2023-12-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (9002, 5001, 'Migrate database', 1, '2024-01-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (9003, 5002, 'Design new logo', 2, '2023-12-20');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (9004, 5003, 'Draft sales pitch', 1, '2023-11-30');

INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (1, 101, 9001);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (2, 102, 9002);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (3, 103, 9003);
INSERT INTO project_assignments (assignment_id, emp_id, task_id) VALUES (4, 105, 9004);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_description TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;