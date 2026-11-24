DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(12, 2),
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    position_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(12, 2),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours NUMERIC(5, 1),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    created_by VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE,
    is_primary_role BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', 95000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', 85000.00);
INSERT INTO projects (project_id, department_id, project_name, status, priority) VALUES (1001, 1, 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_id, department_id, project_name, status, priority) VALUES (1002, 1, 'Database Upgrade', 'Planned', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (5001, 1001, 'Review Network Topology', 101, 20.0);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours) VALUES (5002, 1001, 'Install Load Balancers', 102, 40.0);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, weekly_hours_allocated) VALUES (9001, 1001, 101, 'Lead Architect', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, weekly_hours_allocated) VALUES (9002, 1001, 102, 'System Engineer', 40);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0.0;
ALTER TABLE project_assignments ALTER COLUMN weekly_hours_allocated SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET NOT NULL;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE projects SET version_number = 2 WHERE project_id = 1001;
UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE project_tasks SET priority_level = 'High' WHERE task_id = 5001;
UPDATE project_assignments SET skill_required = 'Cloud' WHERE assignment_id = 9001;
COMMIT;