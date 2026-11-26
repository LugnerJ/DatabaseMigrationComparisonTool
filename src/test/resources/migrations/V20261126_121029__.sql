DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    effort_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user_01;
GRANT SELECT ON departments TO application_user_02;
GRANT SELECT ON employees TO application_user_02;
GRANT SELECT ON projects TO application_user_02;
GRANT SELECT ON tasks TO application_user_02;
GRANT SELECT ON task_comments TO application_user_02;
GRANT SELECT ON project_assignments TO application_user_02;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, title, effort_hours) VALUES (1, 'Setup Infrastructure', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup started.', 1);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building E', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 120000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 4, 75000);
INSERT INTO projects (project_name, status, priority) VALUES ('Annual Report', 'PLANNED', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Brand Refresh', 'IN_PROGRESS', 3);
INSERT INTO tasks (project_id, title, effort_hours) VALUES (2, 'Drafting Content', 20);
INSERT INTO tasks (project_id, title, effort_hours) VALUES (3, 'Logo Redesign', 60);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Editor');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Designer');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Reviewing first draft.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Waiting for assets.', 3);
INSERT INTO departments (name, office_location, budget) VALUES ('Logistics', 'Building F', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Legal', 'Building G', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', 5, 55000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('George', 'Costanza', 'george@company.com', 6, 90000);
INSERT INTO projects (project_name, status, priority) VALUES ('Warehouse Expansion', 'ON_HOLD', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Compliance Audit', 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, title, effort_hours) VALUES (4, 'Inventory Check', 100);
INSERT INTO tasks (project_id, title, effort_hours) VALUES (5, 'Document Review', 200);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 5, 'Auditor');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Inventory delayed.', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Strict deadline.', 5);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE departments SET internal_code = 'ENG01' WHERE id = 1;
UPDATE departments SET internal_code = 'HR01' WHERE id = 2;
UPDATE departments SET internal_code = 'MKT01' WHERE id = 3;
UPDATE departments SET internal_code = 'SAL01' WHERE id = 4;
UPDATE departments SET internal_code = 'FIN01' WHERE id = 5;
UPDATE tasks SET difficulty_level = 3 WHERE id = 1;
UPDATE tasks SET difficulty_level = 2 WHERE id = 2;
UPDATE tasks SET difficulty_level = 5 WHERE id = 3;
UPDATE tasks SET difficulty_level = 4 WHERE id = 4;
UPDATE tasks SET difficulty_level = 5 WHERE id = 5;
UPDATE project_assignments SET is_lead = TRUE WHERE id = 1;
UPDATE project_assignments SET is_lead = FALSE WHERE id = 2;
UPDATE project_assignments SET is_lead = TRUE WHERE id = 3;
UPDATE project_assignments SET is_lead = TRUE WHERE id = 4;
UPDATE project_assignments SET is_lead = FALSE WHERE id = 5;