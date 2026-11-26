DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Austin', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 3000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 95000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 1, 105000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2019-11-10', 2, 85000, 'Full-time');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Bob', 'Brown', 'bob.b@example.com', '2022-07-01', 3, 75000, 'Part-time');

INSERT INTO projects (project_name, description, start_date, end_date, priority, manager_id) VALUES ('Alpha', 'Core infrastructure migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, description, start_date, end_date, priority, manager_id) VALUES ('Beta', 'Customer portal redesign', '2023-02-15', '2023-08-30', 2, 2);
INSERT INTO projects (project_name, description, start_date, end_date, priority, manager_id) VALUES ('Gamma', 'Internal HR tools', '2023-04-01', '2024-01-15', 3, 3);

INSERT INTO project_tasks (project_id, title, details, assigned_to, status, due_date, estimated_hours) VALUES (1, 'Database schema update', 'Update main production tables', 1, 'In Progress', '2023-10-01', 40);
INSERT INTO project_tasks (project_id, title, details, assigned_to, status, due_date, estimated_hours) VALUES (1, 'Optimize queries', 'Performance tuning on complex joins', 2, 'Pending', '2023-10-15', 20);
INSERT INTO project_tasks (project_id, title, details, assigned_to, status, due_date, estimated_hours) VALUES (2, 'Frontend framework upgrade', 'Switch to latest React version', 1, 'Completed', '2023-09-01', 80);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'HR Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE departments SET description = 'Main engineering office' WHERE department_id = 1;
UPDATE departments SET description = 'Global sales division' WHERE department_id = 2;
UPDATE projects SET status = 'Active' WHERE project_id IN (1, 2, 3);

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_project_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_proj ON project_assignments(project_id);

ALTER TABLE employees ADD COLUMN internal_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);

UPDATE employees SET internal_id = 'E' || CAST(employee_id AS VARCHAR), access_level = 1;
UPDATE departments SET region = 'North America';
UPDATE project_tasks SET priority_level = 1 WHERE estimated_hours > 30;
UPDATE project_tasks SET priority_level = 2 WHERE estimated_hours <= 30;
UPDATE projects SET budget_total = 100000.00;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET floor_number = 1;
UPDATE projects SET category = 'Internal Development';
UPDATE project_tasks SET labels = 'Urgent';
UPDATE project_assignments SET is_active = TRUE;

ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

UPDATE projects SET security_level = 'Public';
UPDATE project_assignments SET notes = 'Assigned upon project kick-off';

ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE employees SET work_from_home_eligible = TRUE WHERE department_id = 1;
UPDATE departments SET office_code = 'HQ-01';
UPDATE projects SET methodology = 'Agile';
UPDATE project_tasks SET complexity_score = 5;
UPDATE project_assignments SET start_date = CURRENT_DATE;

ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE departments ADD COLUMN revenue_contribution NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);

UPDATE departments SET revenue_contribution = 0.00;
UPDATE projects SET client_name = 'Internal';
UPDATE project_assignments SET shift_pattern = 'Standard';

ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT TRUE;

UPDATE departments SET meeting_room_capacity = 10;
UPDATE projects SET total_milestones = 5;