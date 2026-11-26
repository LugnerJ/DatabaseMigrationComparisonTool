DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;

GRANT developer_role TO employee_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building A', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building D', 400000);

INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 80000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (4, 'Eve', 'Adams', 'eve@company.com', 70000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (5, 'Frank', 'Castle', 'frank@company.com', 90000);

INSERT INTO projects (name, start_date, end_date, status) VALUES ('Migration Alpha', '2024-01-01', '2024-06-30', 'in-progress');
INSERT INTO projects (name, start_date, end_date, status) VALUES ('Cloud Update', '2024-03-15', '2024-12-31', 'planned');
INSERT INTO projects (name, start_date, end_date, status) VALUES ('Security Audit', '2024-02-01', '2024-04-30', 'completed');

INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Schema Design', 'Create core tables', 1, 20);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Data Import', 'Load initial records', 2, 40);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'Firewall Config', 'Update security rules', 1, 15);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Log Analysis', 'Review system logs', 3, 50);

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 6, 'Architect');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(emp_id);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'active' WHERE status = 'planned';
UPDATE project_tasks SET priority = 5 WHERE estimated_hours > 30;

INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building B', 200000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (6, 'Grace', 'Hopper', 'grace@company.com', 110000);
INSERT INTO projects (name, start_date, end_date, status) VALUES ('New HQ', '2024-07-01', '2025-07-01', 'active');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (4, 'Budget Planning', 'Outline costs', 1, 10);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;
UPDATE employees SET phone_number = '555-0106' WHERE emp_id = 6;
UPDATE employees SET phone_number = '555-0107' WHERE emp_id = 7;

UPDATE projects SET budget_allocated = 50000 WHERE project_id = 1;
UPDATE projects SET budget_allocated = 75000 WHERE project_id = 2;
UPDATE projects SET budget_allocated = 25000 WHERE project_id = 3;
UPDATE projects SET budget_allocated = 100000 WHERE project_id = 4;

UPDATE project_tasks SET assignee_id = 1 WHERE task_id = 1;
UPDATE project_tasks SET assignee_id = 2 WHERE task_id = 2;
UPDATE project_tasks SET assignee_id = 6 WHERE task_id = 3;
UPDATE project_tasks SET assignee_id = 7 WHERE task_id = 5;

ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);

UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE departments SET manager_id = 3 WHERE dept_id = 2;
UPDATE departments SET manager_id = 4 WHERE dept_id = 3;
UPDATE departments SET manager_id = 5 WHERE dept_id = 4;
UPDATE departments SET manager_id = 6 WHERE dept_id = 5;
UPDATE departments SET manager_id = 7 WHERE dept_id = 6;

UPDATE projects SET priority_level = 2 WHERE project_id = 1;
UPDATE projects SET priority_level = 3 WHERE project_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 3;
UPDATE projects SET priority_level = 2 WHERE project_id = 4;

UPDATE employees SET emergency_contact = 'John Doe' WHERE emp_id = 1;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE emp_id = 2;
UPDATE employees SET emergency_contact = 'Jim Doe' WHERE emp_id = 3;
UPDATE employees SET emergency_contact = 'Jill Doe' WHERE emp_id = 4;
UPDATE employees SET emergency_contact = 'Jack Doe' WHERE emp_id = 5;
UPDATE employees SET emergency_contact = 'Joe Doe' WHERE emp_id = 6;
UPDATE employees SET emergency_contact = 'Jade Doe' WHERE emp_id = 7;

UPDATE project_members SET hours_worked = 10 WHERE membership_id = 1;
UPDATE project_members SET hours_worked = 20 WHERE membership_id = 2;
UPDATE project_members SET hours_worked = 5 WHERE membership_id = 3;

UPDATE project_tasks SET dependency_id = 1 WHERE task_id = 2;
UPDATE project_tasks SET dependency_id = 3 WHERE task_id = 5;

ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;

UPDATE projects SET category = 'IT' WHERE project_id IN (1, 2, 3);
UPDATE projects SET category = 'Admin' WHERE project_id = 4;
UPDATE project_tasks SET tags = 'Critical,Database' WHERE task_id = 1;
UPDATE project_tasks SET tags = 'Frontend,UI' WHERE task_id = 2;
UPDATE project_tasks SET tags = 'Network' WHERE task_id = 3;
UPDATE project_tasks SET tags = 'Finance' WHERE task_id = 5;
UPDATE project_members SET hourly_rate = 50.00 WHERE membership_id = 1;
UPDATE project_members SET hourly_rate = 45.00 WHERE membership_id = 2;
UPDATE project_members SET hourly_rate = 60.00 WHERE membership_id = 3;

ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN notes TEXT;

UPDATE projects SET owner_id = 1 WHERE project_id = 1;
UPDATE projects SET owner_id = 6 WHERE project_id = 2;
UPDATE projects SET owner_id = 2 WHERE project_id = 3;
UPDATE projects SET owner_id = 7 WHERE project_id = 4;

UPDATE project_tasks SET due_date = '2024-06-30' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2024-07-15' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2024-04-15' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2024-05-20' WHERE task_id = 4;
UPDATE project_tasks SET due_date = '2024-08-01' WHERE task_id = 5;

ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE departments SET region = 'North' WHERE dept_id IN (1, 2);
UPDATE departments SET region = 'South' WHERE dept_id IN (3, 4);
UPDATE departments SET region = 'West' WHERE dept_id IN (5, 6);
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 3;
UPDATE project_tasks SET complexity_score = 2 WHERE task_id = 4;
UPDATE project_tasks SET complexity_score = 4 WHERE task_id = 5;

ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20) DEFAULT 'read';

UPDATE departments SET fiscal_year_start = '2024-01-01';
UPDATE projects SET parent_project_id = 1 WHERE project_id = 2;
UPDATE project_tasks SET is_flagged = TRUE WHERE task_id = 1;
UPDATE project_members SET access_level = 'admin' WHERE membership_id = 1;
UPDATE project_members SET access_level = 'write' WHERE membership_id = 2;
UPDATE project_members SET access_level = 'read' WHERE membership_id = 3;