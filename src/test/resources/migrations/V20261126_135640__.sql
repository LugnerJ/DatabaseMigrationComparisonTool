DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date DATE,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000, 101);
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 150000, 102);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2023-02-20', 92000);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Database Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO tasks (project_id, assigned_to, task_title, description, due_date, status) VALUES (1, 1, 'Setup Schema', 'Define tables and relations', '2024-02-01', 'Completed');
INSERT INTO tasks (project_id, assigned_to, task_title, description, due_date, status) VALUES (1, 2, 'Data Migration', 'Import legacy data', '2024-03-01', 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Initial schema design complete');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 'Lead Developer', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 2, 'Senior Developer', '2024-01-01');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
INSERT INTO departments (department_name, budget, location_code, internal_code) VALUES ('Finance', 300000, 103, 'FIN-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, '2022-05-10', 70000, '555-0101');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Budget Review', '2024-06-01', '2024-09-01', 2, 1);
INSERT INTO tasks (project_id, assigned_to, task_title, description, due_date, status, estimated_hours) VALUES (2, 1, 'Audit', 'Review financial reports', '2024-07-01', 'In Progress', 40);
INSERT INTO task_comments (task_id, author_id, comment_body, is_flagged) VALUES (2, 1, 'Starting audit process', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date, is_lead) VALUES (2, 1, 'Manager', '2024-06-01', TRUE);
INSERT INTO departments (department_name, budget, location_code, internal_code) VALUES ('Marketing', 200000, 104, 'MKT-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 3, '2023-11-12', 65000, '555-0102');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Brand Refresh', '2024-08-01', '2025-01-01', 3, 2);
INSERT INTO tasks (project_id, assigned_to, task_title, description, due_date, status, estimated_hours) VALUES (3, 3, 'Design', 'Create new logo', '2024-09-01', 'Pending', 80);
INSERT INTO task_comments (task_id, author_id, comment_body, is_flagged) VALUES (3, 3, 'Concept development ongoing', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date, is_lead) VALUES (3, 3, 'Graphic Designer', '2024-08-01', FALSE);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;