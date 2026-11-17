DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS analyst_user_01;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_01;
GRANT SELECT ON departments TO analyst_user_01;
GRANT SELECT ON employees TO analyst_user_01;
GRANT SELECT ON projects TO analyst_user_01;
GRANT SELECT ON tasks TO analyst_user_01;
GRANT SELECT ON task_comments TO analyst_user_01;
GRANT SELECT ON project_assignments TO analyst_user_01;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@example.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@example.com', 2);
INSERT INTO projects (title, status) VALUES ('Database Migration', 'In Progress');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Schema Creation', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Data Migration', 2);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial migration started.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for source data.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Data Analyst');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO employees (first_name, last_name, email) VALUES ('Charlie', 'Brown', 'charlie@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Diana', 'Prince', 'diana@example.com');
INSERT INTO projects (title, status) VALUES ('Cloud Transition', 'Planned');
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Cloud Setup', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Security Audit', 1);
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Reviewing cloud providers.');
INSERT INTO task_comments (task_id, comment_text) VALUES (4, 'Scheduling audit.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 1, 'Consultant');
INSERT INTO departments (name, code) VALUES ('R&D', 'RND');
INSERT INTO departments (name, code) VALUES ('Support', 'SPT');
INSERT INTO employees (first_name, last_name, email) VALUES ('Edward', 'Norton', 'ed@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Fiona', 'Gallagher', 'fiona@example.com');
INSERT INTO projects (title, status) VALUES ('AI Integration', 'Draft');
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Model Training', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'UI Integration', 3);
INSERT INTO task_comments (task_id, comment_text) VALUES (5, 'Need more data samples.');
INSERT INTO task_comments (task_id, comment_text) VALUES (6, 'UI design is ready.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 1, 'Lead Researcher');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 2, 'Product Manager');