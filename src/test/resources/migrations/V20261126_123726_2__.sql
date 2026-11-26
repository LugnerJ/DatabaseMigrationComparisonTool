DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    position_title VARCHAR(150),
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocated_hours INTEGER DEFAULT 0
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2019-05-15', 75000.00, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2021-03-20', 65000.00, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title) VALUES ('Diana', 'Prince', 'diana@company.com', 1, '2018-07-01', 105000.00, 'Tech Lead');
INSERT INTO projects (name, budget, status, priority) VALUES ('Migration Alpha', 50000.00, 'active', 1);
INSERT INTO projects (name, budget, status, priority) VALUES ('Campaign Beta', 25000.00, 'active', 2);
INSERT INTO projects (name, budget, status, priority) VALUES ('Infrastructure Update', 75000.00, 'planned', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Schema Design', 'Define initial DB structure', 1, '2024-12-01 17:00:00');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Data Import', 'Load legacy datasets', 4, '2024-12-05 17:00:00');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Social Media Blast', 'Coordinate with influencer', 3, '2024-12-10 12:00:00');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 1, 'Architect', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (1, 4, 'Lead Developer', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (2, 3, 'Campaign Manager', 20);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started draft schema', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Looks good, proceed to implementation', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Waiting for budget approval', 3);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN position_title TYPE VARCHAR(200);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(60);
ALTER TABLE project_tasks ALTER COLUMN description TYPE VARCHAR(1000);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(2000);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(300);
UPDATE departments SET internal_notes = 'Main HQ' WHERE code = 'ENG';
UPDATE departments SET internal_notes = 'Satellite Office' WHERE code = 'HR';
UPDATE departments SET internal_notes = 'Central Region' WHERE code = 'MKT';
UPDATE departments SET internal_notes = 'Regional Sales' WHERE code = 'SLS';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'bob@company.com';
UPDATE employees SET phone_number = '555-0103' WHERE email = 'charlie@company.com';
UPDATE employees SET phone_number = '555-0104' WHERE email = 'diana@company.com';
UPDATE projects SET manager_id = 1 WHERE name = 'Migration Alpha';
UPDATE projects SET manager_id = 3 WHERE name = 'Campaign Beta';
UPDATE projects SET manager_id = 4 WHERE name = 'Infrastructure Update';
UPDATE project_tasks SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE project_id = 2;
UPDATE task_comments SET is_flagged = FALSE WHERE author_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE author_id = 3;
UPDATE task_comments SET is_flagged = FALSE WHERE author_id = 4;
INSERT INTO departments (name, code, internal_notes) VALUES ('IT Support', 'ITS', 'Technical support department');
INSERT INTO departments (name, code, internal_notes) VALUES ('Legal', 'LGL', 'Internal legal counsel');
INSERT INTO departments (name, code, internal_notes) VALUES ('Accounting', 'ACC', 'Financial operations');
INSERT INTO departments (name, code, internal_notes) VALUES ('Operations', 'OPS', 'Day to day business flow');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, phone_number) VALUES ('Eve', 'Adams', 'eve@company.com', 5, '2022-01-01', 55000.00, 'Support Tech', '555-0901');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, phone_number) VALUES ('Frank', 'Castle', 'frank@company.com', 6, '2021-11-15', 120000.00, 'General Counsel', '555-0902');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, phone_number) VALUES ('Grace', 'Hopper', 'grace@company.com', 7, '2020-09-01', 85000.00, 'Accountant', '555-0903');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, phone_number) VALUES ('Hank', 'Pym', 'hank@company.com', 8, '2023-02-10', 95000.00, 'Ops Manager', '555-0904');
INSERT INTO projects (name, budget, status, priority, manager_id) VALUES ('Legacy Cleanup', 15000.00, 'on-hold', 3, 2);
INSERT INTO projects (name, budget, status, priority, manager_id) VALUES ('New Office Setup', 200000.00, 'planned', 1, 8);
INSERT INTO projects (name, budget, status, priority, manager_id) VALUES ('Q4 Financial Report', 5000.00, 'active', 2, 7);
INSERT INTO projects (name, budget, status, priority, manager_id) VALUES ('Policy Review', 10000.00, 'active', 2, 6);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, priority_level) VALUES (4, 'Cleanup old servers', 'Decommission rack 1', 5, '2024-12-20 17:00:00', 3);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, priority_level) VALUES (5, 'Find new space', 'Search downtown area', 8, '2025-01-15 17:00:00', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, priority_level) VALUES (6, 'Gather invoices', 'Collect all Q4 data', 7, '2024-12-31 17:00:00', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date, priority_level) VALUES (7, 'Draft new NDA', 'Update legal templates', 6, '2024-12-15 17:00:00', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (4, 5, 'Technician', 10);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (5, 8, 'Project Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (6, 7, 'Analyst', 20);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_hours) VALUES (7, 6, 'Legal Advisor', 15);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (4, 'Need hardware access', 5, FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (5, 'Scheduled meeting with realtor', 8, FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (6, 'Almost finished with data collection', 7, FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (7, 'Reviewing final draft', 6, FALSE);
COMMIT;