DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Denver', 200000.00);

INSERT INTO employees (emp_id, dept_id, full_name, email, salary) VALUES (101, 1, 'Alice Smith', 'alice@company.com', 95000.00);
INSERT INTO employees (emp_id, dept_id, full_name, email, salary) VALUES (102, 1, 'Bob Johnson', 'bob@company.com', 88000.00);
INSERT INTO employees (emp_id, dept_id, full_name, email, salary) VALUES (103, 2, 'Charlie Brown', 'charlie@company.com', 75000.00);
INSERT INTO employees (emp_id, dept_id, full_name, email, salary) VALUES (104, 3, 'Diana Prince', 'diana@company.com', 82000.00);
INSERT INTO employees (emp_id, dept_id, full_name, email, salary) VALUES (105, 4, 'Evan Wright', 'evan@company.com', 92000.00);

INSERT INTO projects (project_id, name, budget_allocated, status) VALUES (10, 'Alpha Platform', 100000.00, 'active');
INSERT INTO projects (project_id, name, budget_allocated, status) VALUES (11, 'Beta Refactor', 50000.00, 'active');
INSERT INTO projects (project_id, name, budget_allocated, status) VALUES (12, 'Gamma Migration', 75000.00, 'planned');
INSERT INTO projects (project_id, name, budget_allocated, status) VALUES (13, 'Delta Campaign', 40000.00, 'active');
INSERT INTO projects (project_id, name, budget_allocated, status) VALUES (14, 'Epsilon Research', 60000.00, 'planned');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, deadline) VALUES (1, 10, 'Setup DB', 1, 10, '2024-12-01');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, deadline) VALUES (2, 10, 'Build API', 2, 40, '2024-12-15');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, deadline) VALUES (3, 11, 'Code Review', 1, 5, '2024-11-20');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, deadline) VALUES (4, 13, 'Content Creation', 2, 20, '2024-12-20');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, deadline) VALUES (5, 14, 'Market Study', 3, 30, '2025-01-10');

INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (1, 10, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (2, 10, 102, 'Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (3, 11, 101, 'Manager');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (4, 13, 103, 'Specialist');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (5, 14, 105, 'Lead');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 10 AND end_date IS NOT NULL;
UPDATE project_tasks SET completed = TRUE WHERE priority = 1;
UPDATE departments SET budget = budget + 10000 WHERE location = 'New York';
UPDATE project_members SET role_assigned = 'Senior Developer' WHERE emp_id = 102;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (6, 'R&D', 'Austin', 500000.00, 'RD01');
INSERT INTO employees (emp_id, dept_id, full_name, email, salary, phone_number) VALUES (106, 6, 'Frank Castle', 'frank@company.com', 120000.00, '555-0101');
INSERT INTO projects (project_id, name, budget_allocated, status, manager_id) VALUES (15, 'Omega Logic', 200000.00, 'planned', 106);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, notes) VALUES (6, 15, 'Logic Draft', 1, 100, 'Needs review');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (6, 15, 106, 'Principal');

UPDATE employees SET phone_number = '555-1234' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-5678' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-9012' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-3456' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-7890' WHERE emp_id = 105;

UPDATE projects SET manager_id = 101 WHERE project_id = 10;
UPDATE projects SET manager_id = 101 WHERE project_id = 11;
UPDATE projects SET manager_id = 103 WHERE project_id = 13;
UPDATE projects SET manager_id = 105 WHERE project_id = 14;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR001' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SUP01' WHERE dept_id = 5;

UPDATE project_tasks SET notes = 'URGENT' WHERE priority = 1;
UPDATE project_tasks SET notes = 'STANDARD' WHERE priority = 2;
UPDATE project_tasks SET notes = 'LOW PRIO' WHERE priority = 3;

ALTER TABLE employees ADD COLUMN skill_level VARCHAR(20) DEFAULT 'junior';
ALTER TABLE departments ADD COLUMN department_head VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN created_by_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assigned_hours INTEGER;

UPDATE employees SET skill_level = 'senior' WHERE salary > 90000;
UPDATE departments SET department_head = 'John Doe' WHERE dept_id = 1;
UPDATE project_tasks SET created_by_emp_id = 101 WHERE task_id < 5;
UPDATE projects SET category = 'IT' WHERE project_id < 12;
UPDATE project_members SET assigned_hours = 40 WHERE member_id < 5;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, department_head) VALUES (7, 'Security', 'Remote', 50000.00, 'SEC01', 'Jane Doe');
INSERT INTO employees (emp_id, dept_id, full_name, email, salary, phone_number, skill_level) VALUES (107, 7, 'Nick Fury', 'nick@company.com', 150000.00, '555-9999', 'expert');
INSERT INTO projects (project_id, name, budget_allocated, status, manager_id, category) VALUES (16, 'Shadow Ops', 1000000.00, 'active', 107, 'Security');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, notes, created_by_emp_id) VALUES (7, 16, 'Deep Scan', 1, 500, 'Top Secret', 107);
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, assigned_hours) VALUES (7, 16, 107, 'Chief', 160);

UPDATE project_tasks SET completed = TRUE WHERE estimated_hours < 10;
UPDATE projects SET status = 'active' WHERE budget_allocated > 500000;
UPDATE employees SET salary = salary * 1.1 WHERE skill_level = 'expert';
UPDATE departments SET budget = budget * 1.2 WHERE dept_name = 'Engineering';
UPDATE project_members SET assigned_hours = assigned_hours + 10 WHERE role_assigned = 'Lead';