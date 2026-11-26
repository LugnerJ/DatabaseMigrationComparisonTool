DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    budget_allocated NUMERIC(15, 2),
    internal_code VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building E');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 5, 88000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Migration Alpha', 'Database upgrade', 'Active', 1, 1, 50000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Market Research', 'Global trends', 'Pending', 2, 3, 20000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Revenue Report', 'End of year', 'Active', 1, 5, 10000.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (1, 'Schema Design', 1, 20, 'High');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (1, 'Data Scrubbing', 2, 40, 'Medium');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (2, 'Survey Distribution', 3, 15, 'Low');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (3, 'Audit Calculations', 5, 30, 'High');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Starting schema phase.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Wait for validation.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (4, 5, 'Audit needs to be accurate.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Financial Controller');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE employees RENAME COLUMN notes TO internal_notes;
ALTER TABLE projects RENAME COLUMN internal_code TO tracking_ref;
INSERT INTO departments (name, budget, location) VALUES ('Legal', 50000.00, 'Building F');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana.p@corp.com', 6, 95000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Compliance Review', 'Legal check', 'Active', 1, 6, 5000.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (4, 'Verify contracts', 6, 10, 'High');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 6, 'Reviewing documents now.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 6, 'Legal Advisor');
UPDATE projects SET status = 'Completed' WHERE id = 3;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
DELETE FROM task_comments WHERE id = 2;
DELETE FROM project_assignments WHERE project_id = 2 AND employee_id = 3;
UPDATE employees SET is_active = FALSE WHERE id = 4;
UPDATE tasks SET completed = TRUE WHERE id = 3;
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Building G');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Evan', 'Wright', 'evan.w@corp.com', 7, 70000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Inventory Audit', 'Stock count', 'Active', 2, 7, 5000.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (5, 'Count items', 7, 5, 'Low');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (6, 7, 'Audit in progress.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 7, 'Inventory Manager');
UPDATE projects SET status = 'Archived' WHERE id = 1;
UPDATE departments SET budget = budget + 5000.00 WHERE name = 'Operations';
UPDATE employees SET salary = salary + 2000.00 WHERE email = 'evan.w@corp.com';
DELETE FROM task_comments WHERE id = 6;
UPDATE tasks SET estimated_hours = 8 WHERE id = 6;
INSERT INTO departments (name, budget, location) VALUES ('Security', 150000.00, 'Building H');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Castle', 'frank.c@corp.com', 8, 80000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Perimeter Check', 'Security scan', 'Active', 1, 8, 12000.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (6, 'Camera check', 8, 4, 'High');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (7, 8, 'Security protocols verified.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (6, 8, 'Security Lead');
UPDATE employees SET is_active = TRUE WHERE id = 4;
UPDATE tasks SET severity_level = 'Critical' WHERE id = 7;
UPDATE projects SET budget_allocated = budget_allocated + 1000.00 WHERE id = 6;
DELETE FROM project_assignments WHERE project_id = 4 AND employee_id = 6;
UPDATE departments SET manager_email = 'legal@corp.com' WHERE name = 'Legal';
UPDATE departments SET manager_email = 'ops@corp.com' WHERE name = 'Operations';
UPDATE departments SET manager_email = 'sec@corp.com' WHERE name = 'Security';
INSERT INTO departments (name, budget, location) VALUES ('Support', 90000.00, 'Building I');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Hopper', 'grace.h@corp.com', 9, 72000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Ticket Resolution', 'User support', 'Active', 3, 9, 3000.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (7, 'Clear queue', 9, 2, 'Medium');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (8, 9, 'Support tickets clearing.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (7, 9, 'Support Specialist');
UPDATE employees SET salary = salary * 1.02 WHERE id = 1;
UPDATE projects SET status = 'Closed' WHERE id = 6;
UPDATE tasks SET completed = TRUE WHERE id = 7;
DELETE FROM task_comments WHERE id = 7;
UPDATE departments SET location = 'Building J' WHERE name = 'Support';
UPDATE employees SET internal_notes = 'High performer' WHERE email = 'grace.h@corp.com';
UPDATE projects SET tracking_ref = 'T-001' WHERE id = 1;
UPDATE projects SET tracking_ref = 'T-002' WHERE id = 2;
UPDATE projects SET tracking_ref = 'T-003' WHERE id = 3;
UPDATE projects SET tracking_ref = 'T-004' WHERE id = 4;
UPDATE projects SET tracking_ref = 'T-005' WHERE id = 5;
UPDATE projects SET tracking_ref = 'T-006' WHERE id = 6;
UPDATE projects SET tracking_ref = 'T-007' WHERE id = 7;
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000.00, 'Lab A');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Henry', 'Pym', 'henry.p@corp.com', 10, 99000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Quantum Leap', 'R&D', 'Active', 1, 10, 100000.00);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, severity_level) VALUES (8, 'Simulate', 10, 100, 'High');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (9, 10, 'Quantum simulation running.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (8, 10, 'Principal Researcher');
UPDATE departments SET manager_email = 'research@corp.com' WHERE name = 'Research';
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE employees SET phone_number = '555-0106' WHERE id = 6;
UPDATE employees SET phone_number = '555-0107' WHERE id = 7;
UPDATE employees SET phone_number = '555-0108' WHERE id = 8;
UPDATE employees SET phone_number = '555-0109' WHERE id = 9;
UPDATE employees SET phone_number = '555-0110' WHERE id = 10;
UPDATE projects SET version_number = 2 WHERE id = 1;
UPDATE projects SET version_number = 2 WHERE id = 2;
UPDATE projects SET version_number = 2 WHERE id = 3;
UPDATE projects SET version_number = 2 WHERE id = 4;
UPDATE projects SET version_number = 2 WHERE id = 5;
UPDATE projects SET version_number = 2 WHERE id = 6;
UPDATE projects SET version_number = 2 WHERE id = 7;
UPDATE projects SET version_number = 2 WHERE id = 8;
UPDATE employees SET address = '123 Main St' WHERE id = 1;
UPDATE employees SET address = '456 Oak St' WHERE id = 2;
UPDATE employees SET address = '789 Pine St' WHERE id = 3;
UPDATE employees SET address = '101 Maple St' WHERE id = 4;
UPDATE employees SET address = '202 Birch St' WHERE id = 5;
UPDATE employees SET address = '303 Cedar St' WHERE id = 6;
UPDATE employees SET address = '404 Elm St' WHERE id = 7;
UPDATE employees SET address = '505 Spruce St' WHERE id = 8;
UPDATE employees SET address = '606 Aspen St' WHERE id = 9;
UPDATE employees SET address = '707 Willow St' WHERE id = 10;
UPDATE departments SET budget = budget - 1000.00 WHERE name = 'Finance';
UPDATE departments SET budget = budget + 1000.00 WHERE name = 'Research';
UPDATE tasks SET severity_level = 'Low' WHERE severity_level = 'Medium';
UPDATE projects SET status = 'Ongoing' WHERE status = 'Active';
UPDATE employees SET salary = salary + 500 WHERE salary < 70000;
UPDATE employees SET salary = salary + 1000 WHERE salary >= 70000;
DELETE FROM task_comments WHERE posted_at < '2023-01-01';
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE completed = FALSE;
UPDATE projects SET end_date = CURRENT_TIMESTAMP + INTERVAL '90 days' WHERE status = 'Ongoing';
UPDATE departments SET name = 'Corporate Finance' WHERE name = 'Finance'