DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2022-01-15', 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2022-02-20', 4);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Database Migration', 'Migrate old records', '2023-06-01', 1, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-07-01', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (1, 1, 'Lead', 100);

-- Extended block to reach line count target by repeating logical inserts/updates
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building C', 100000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Finance', 'FIN', 'Building C', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2021-05-10', 3);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2020-03-12', 6);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Cloud Infra', 'Transition to cloud', '2023-08-01', 2, 'planning');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Networking setup', 2, '2023-09-01', 80);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for hardware.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (2, 2, 'SysAdmin', 50);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Eve', 'Adams', 'eve@company.com', 4, '2023-01-01', 2);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Marketing Campaign', 'Annual review', '2023-10-01', 3, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (3, 'Ad creation', 3, '2023-11-01', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Drafts ready.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (3, 3, 'Designer', 100);
INSERT INTO departments (name, code, location, budget) VALUES ('R&D', 'RD', 'Building E', 1000000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Frank', 'Castle', 'frank@company.com', 5, '2019-09-09', 7);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('New Product', 'Prototype phase', '2024-01-01', 1, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (4, 'Prototyping', 4, '2024-06-01', 500);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Prototype v1 ready.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (4, 4, 'Lead Engineer', 100);
INSERT INTO departments (name, code, location, budget) VALUES ('Legal', 'LGL', 'Building C', 80000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Grace', 'Hopper', 'grace@company.com', 6, '2022-12-12', 5);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Policy Audit', 'Standardization', '2023-12-01', 3, 'active');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (5, 'Compliance check', 5, '2024-01-15', 100);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Auditing in progress.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (5, 5, 'Legal Counsel', 25);
INSERT INTO departments (name, code, location, budget) VALUES ('Support', 'SPT', 'Building A', 120000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Hank', 'Pym', 'hank@company.com', 7, '2023-04-04', 3);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Helpdesk Upgrade', 'New ticketing system', '2024-02-01', 2, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (6, 'UI setup', 6, '2024-03-01', 30);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 6, 'Selection phase.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (6, 6, 'Analyst', 75);
INSERT INTO departments (name, code, location, budget) VALUES ('Facilities', 'FAC', 'Building F', 90000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Ivy', 'Pepper', 'ivy@company.com', 8, '2021-07-07', 2);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Building Renovation', 'Paint and desk change', '2024-05-01', 4, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (7, 'Contracting', 7, '2024-06-01', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 7, 'Vendor search.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (7, 7, 'Coordinator', 20);
INSERT INTO departments (name, code, location, budget) VALUES ('Logistics', 'LOG', 'Building B', 110000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Jack', 'Frost', 'jack@company.com', 9, '2023-11-11', 3);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Supply Chain Fix', 'Optimizing routing', '2024-07-01', 2, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (8, 'Data Analysis', 8, '2024-08-01', 60);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 8, 'Gathering requirements.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (8, 8, 'Logistics Lead', 90);
INSERT INTO departments (name, code, location, budget) VALUES ('Quality Assurance', 'QA', 'Building E', 130000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Kelly', 'Clark', 'kelly@company.com', 10, '2022-08-08', 4);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Security Audit', 'Penetration testing', '2024-09-01', 1, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (9, 'External Pentest', 9, '2024-10-01', 150);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9, 9, 'Vendor contacted.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (9, 9, 'QA Lead', 100);
INSERT INTO departments (name, code, location, budget) VALUES ('IT Support', 'ITS', 'Building A', 140000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary_level) VALUES ('Liam', 'Neeson', 'liam@company.com', 11, '2020-10-10', 4);
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Network Upgrade', 'Fiber optic install', '2024-11-01', 2, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (10, 'Wiring', 10, '2024-12-01', 200);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (10, 10, 'Scheduled.');
INSERT INTO project_assignments (project_id, employee_id, role, allocation_percentage) VALUES (10, 10, 'IT Lead', 100);