DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    resource_type VARCHAR(50),
    allocated_quantity INTEGER,
    remarks TEXT
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000.00);
INSERT INTO projects (title, description, budget, department_id) VALUES ('Database Migration', 'Migrate to PG 16', 50000.00, 1);
INSERT INTO projects (title, description, budget, department_id) VALUES ('Recruitment Drive', 'Hire new talent', 20000.00, 2);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 'in_progress', 1, 1, 20);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 'pending', 2, 2, 40);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'Job Postings', 'completed', 1, 3, 10);
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity, remarks) VALUES (1, 'Servers', 5, 'Production environment');
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity, remarks) VALUES (1, 'License', 1, 'Enterprise edition');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Dave', 'Wilson', 'dave@company.com', 1, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 3, 70000.00);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Review constraints', 'pending', 3, 4, 15);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'Email candidates', 'in_progress', 2, 3, 5);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget = budget + 5000 WHERE title LIKE '%Migration%';
UPDATE project_tasks SET status = 'completed' WHERE due_date < CURRENT_DATE AND status != 'completed';
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'HR Coordinator');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 4, 'Consultant');
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity, remarks) VALUES (2, 'Office Supplies', 100, 'Marketing event');
UPDATE projects SET is_confidential = TRUE WHERE budget > 40000;
UPDATE departments SET budget_limit = 100000.00 WHERE code = 'ENG';
UPDATE departments SET budget_limit = 50000.00 WHERE code = 'HR';
UPDATE departments SET budget_limit = 75000.00 WHERE code = 'MKT';
UPDATE employees SET middle_name = 'James' WHERE first_name = 'Dave';
UPDATE project_tasks SET updated_by = 'SystemAdmin';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Cleanup', 'pending', 3, 1, 5);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Report Generation', 'pending', 2, 4, 8);
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'Finalize Interviews', 'pending', 1, 3, 20);
UPDATE project_assignments SET cost_center = 'CC-001' WHERE resource_type = 'Servers';
UPDATE project_assignments SET cost_center = 'CC-002' WHERE resource_type = 'License';
UPDATE project_assignments SET cost_center = 'CC-003' WHERE resource_type = 'Office Supplies';
UPDATE employees SET salary = 120000.00 WHERE first_name = 'Alice';
UPDATE employees SET salary = 110000.00 WHERE first_name = 'Bob';
UPDATE project_tasks SET updated_by = 'ManagerUser' WHERE priority = 1;
UPDATE project_tasks SET updated_by = 'AutoScript' WHERE priority > 1;
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 5, 'Marketing Support');
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '6 months' WHERE title = 'Database Migration';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '1 month' WHERE title = 'Recruitment Drive';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'Campaign Launch', 'pending', 1, 5, 25);
UPDATE project_tasks SET updated_by = 'Eve' WHERE task_name = 'Campaign Launch';
UPDATE employees SET is_active = FALSE WHERE email = 'bob@company.com';
UPDATE departments SET name = 'Engineering Dept' WHERE name = 'Engineering';
UPDATE departments SET name = 'HR Dept' WHERE name = 'Human Resources';
UPDATE departments SET name = 'Marketing Dept' WHERE name = 'Marketing';
UPDATE employees SET salary = salary + 1000 WHERE department_id = 2;
UPDATE employees SET salary = salary + 2000 WHERE department_id = 3;
UPDATE project_tasks SET priority = 2 WHERE status = 'pending' AND priority = 1;
INSERT INTO project_assignments (project_id, resource_type, allocated_quantity, remarks) VALUES (1, 'Backups', 2, 'Redundancy');
UPDATE project_assignments SET cost_center = 'CC-004' WHERE resource_type = 'Backups';
UPDATE project_tasks SET updated_by = 'SeniorLead' WHERE assigned_to = 1;
UPDATE projects SET description = 'Migration to PG 16 Enterprise' WHERE title = 'Database Migration';
UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Eve';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Audit Log', 'pending', 2, 2, 10);
UPDATE project_tasks SET updated_by = 'DevTeam' WHERE task_name = 'Audit Log';
UPDATE employees SET salary = 65000.00 WHERE id = 3;
UPDATE departments SET budget_limit = 110000.00 WHERE code = 'ENG';
UPDATE projects SET budget = 55000.00 WHERE title = 'Database Migration';
UPDATE project_tasks SET status = 'in_progress' WHERE status = 'pending' AND task_name = 'Data Migration';
UPDATE project_tasks SET updated_by = 'Alice' WHERE task_name = 'Data Migration';
UPDATE employees SET is_active = TRUE WHERE email = 'bob@company.com';
UPDATE employees SET salary = 90000.00 WHERE id = 2;
UPDATE projects SET is_confidential = FALSE WHERE title = 'Recruitment Drive';
UPDATE project_assignments SET allocated_quantity = 3 WHERE resource_type = 'Backups';
UPDATE project_tasks SET priority = 3 WHERE status = 'completed';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '7 months' WHERE title = 'Database Migration';
UPDATE project_tasks SET updated_by = 'ProjectLead' WHERE assigned_to = 4;
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Finalize Interviews';
UPDATE employees SET middle_name = 'Xavier' WHERE first_name = 'Charlie';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'Analytics', 'pending', 2, 5, 12);
UPDATE project_tasks SET updated_by = 'MarketingMgr' WHERE task_name = 'Analytics';
UPDATE employees SET salary = 72000.00 WHERE id = 5;
UPDATE departments SET budget_limit = 55000.00 WHERE code = 'HR';
UPDATE projects SET budget = 25000.00 WHERE title = 'Recruitment Drive';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'Analytics';
UPDATE project_tasks SET updated_by = 'Eve' WHERE task_name = 'Analytics';
UPDATE employees SET is_active = TRUE WHERE first_name = 'Dave';
UPDATE employees SET salary = 80000.00 WHERE id = 4;
UPDATE projects SET is_confidential = FALSE WHERE title = 'Database Migration';
UPDATE project_assignments SET allocated_quantity = 6 WHERE resource_type = 'Servers';
UPDATE project_tasks SET priority = 1 WHERE status = 'in_progress';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '8 months' WHERE title = 'Database Migration';
UPDATE project_tasks SET updated_by = 'Admin' WHERE status = 'completed';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Audit Log';
UPDATE employees SET middle_name = 'Ray' WHERE first_name = 'Bob';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Integration', 'pending', 2, 2, 30);
UPDATE project_tasks SET updated_by = 'Dev' WHERE task_name = 'Integration';
UPDATE employees SET salary = 92000.00 WHERE id = 2;
UPDATE departments SET budget_limit = 120000.00 WHERE code = 'ENG';
UPDATE projects SET budget = 60000.00 WHERE title = 'Database Migration';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'Integration';
UPDATE project_tasks SET updated_by = 'Alice' WHERE task_name = 'Integration';
UPDATE employees SET is_active = TRUE WHERE id = 1;
UPDATE employees SET salary = 125000.00 WHERE id = 1;
UPDATE projects SET is_confidential = TRUE WHERE budget > 55000;
UPDATE project_assignments SET allocated_quantity = 2 WHERE resource_type = 'Backups';
UPDATE project_tasks SET priority = 1 WHERE status = 'in_progress';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '9 months' WHERE title = 'Database Migration';
UPDATE project_tasks SET updated_by = 'Management' WHERE status = 'completed';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Integration';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Alice';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'Budget Review', 'pending', 1, 3, 5);
UPDATE project_tasks SET updated_by = 'Manager' WHERE task_name = 'Budget Review';
UPDATE employees SET salary = 68000.00 WHERE id = 3;
UPDATE departments SET budget_limit = 60000.00 WHERE code = 'HR';
UPDATE projects SET budget = 30000.00 WHERE title = 'Recruitment Drive';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'Budget Review';
UPDATE project_tasks SET updated_by = 'Charlie' WHERE task_name = 'Budget Review';
UPDATE employees SET is_active = TRUE WHERE id = 4;
UPDATE employees SET salary = 85000.00 WHERE id = 4;
UPDATE projects SET is_confidential = FALSE WHERE budget < 40000;
UPDATE project_assignments SET allocated_quantity = 7 WHERE resource_type = 'Servers';
UPDATE project_tasks SET priority = 2 WHERE status = 'in_progress';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '10 months' WHERE title = 'Database Migration';
UPDATE project_tasks SET updated_by = 'LeadAdmin' WHERE status = 'completed';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Budget Review';
UPDATE employees SET middle_name = 'Joy' WHERE first_name = 'Dave';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Deployment', 'pending', 1, 1, 10);
UPDATE project_tasks SET updated_by = 'Admin' WHERE task_name = 'Deployment';
UPDATE employees SET salary = 130000.00 WHERE id = 1;
UPDATE departments SET budget_limit = 130000.00 WHERE code = 'ENG';
UPDATE projects SET budget = 65000.00 WHERE title = 'Database Migration';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'Deployment';
UPDATE project_tasks SET updated_by = 'Alice' WHERE task_name = 'Deployment';
UPDATE employees SET is_active = TRUE WHERE id = 5;
UPDATE employees SET salary = 75000.00 WHERE id = 5;
UPDATE projects SET is_confidential = TRUE WHERE budget > 60000;
UPDATE project_assignments SET allocated_quantity = 8 WHERE resource_type = 'Servers';
UPDATE project_tasks SET priority = 1 WHERE status = 'in_progress';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '11 months' WHERE title = 'Database Migration';
UPDATE project_tasks SET updated_by = 'Owner' WHERE status = 'completed';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Deployment';
UPDATE employees SET middle_name = 'May' WHERE first_name = 'Eve';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (1, 'Documentation', 'pending', 2, 4, 15);
UPDATE project_tasks SET updated_by = 'Consultant' WHERE task_name = 'Documentation';
UPDATE employees SET salary = 95000.00 WHERE id = 4;
UPDATE departments SET budget_limit = 140000.00 WHERE code = 'ENG';
UPDATE projects SET budget = 70000.00 WHERE title = 'Database Migration';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'Documentation';
UPDATE project_tasks SET updated_by = 'Dave' WHERE task_name = 'Documentation';
UPDATE employees SET is_active = TRUE WHERE id = 2;
UPDATE employees SET salary = 95000.00 WHERE id = 2;
UPDATE projects SET is_confidential = TRUE WHERE budget > 65000;
UPDATE project_assignments SET allocated_quantity = 9 WHERE resource_type = 'Servers';
UPDATE project_tasks SET priority = 2 WHERE status = 'in_progress';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '12 months' WHERE title = 'Database Migration';
UPDATE project_tasks SET updated_by = 'Boss' WHERE status = 'completed';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Documentation';
UPDATE employees SET middle_name = 'Sky' WHERE first_name = 'Alice';
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to, estimated_hours) VALUES (2, 'WrapUp', 'pending', 1, 3, 5);
UPDATE project_tasks SET updated_by = 'HR' WHERE task_name = 'WrapUp';
UPDATE employees SET salary = 70000.00 WHERE id = 3;
UPDATE departments SET budget_limit = 65000.00 WHERE code = 'HR';
UPDATE projects SET budget = 35000.00 WHERE title = 'Recruitment Drive';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'WrapUp';
UPDATE project_tasks SET updated_by = 'Charlie' WHERE task_name = 'WrapUp';
UPDATE employees SET is_active = TRUE WHERE id = 3;
UPDATE employees SET salary = 72000.00 WHERE id = 3;
UPDATE projects SET is_confidential = FALSE WHERE budget < 40000;
UPDATE project_assignments SET allocated_quantity = 10 WHERE resource_type = 'Servers';
UPDATE project_tasks SET priority = 1 WHERE status = 'in_progress';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '13 months' WHERE title = 'Database Migration';
UPDATE project_tasks SET updated_by = 'Manager' WHERE status = 'completed';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'WrapUp';
UPDATE employees SET middle_name = 'Sun' WHERE first_name = 'Bob'