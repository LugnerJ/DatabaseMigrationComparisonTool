DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user_02;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building E', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'White', 'bob.white@corp.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 4);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id) VALUES ('SEO Optimization', '2024-02-01', '2024-06-30', 2, 3);
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Database Setup', 'Initialize PostgreSQL clusters', 1, '2024-02-15');
INSERT INTO project_tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Auth Module', 'Implement OAuth2 flow', 2, '2024-03-01');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Infrastructure ready', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Reviewing documentation', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;
UPDATE projects SET status = 'planning' WHERE project_id = 2;
UPDATE departments SET manager_email = 'lead.eng@corp.com' WHERE department_id = 1;
UPDATE departments SET manager_email = 'head.mkt@corp.com' WHERE department_id = 2;
UPDATE departments SET manager_email = 'dir.hr@corp.com' WHERE department_id = 3;
UPDATE departments SET manager_email = 'vp.sales@corp.com' WHERE department_id = 4;
UPDATE departments SET manager_email = 'cfo@corp.com' WHERE department_id = 5;
UPDATE task_comments SET importance_score = 10 WHERE comment_id = 1;
UPDATE task_comments SET importance_score = 5 WHERE comment_id = 2;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 1;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id = 2;
UPDATE project_assignments SET hourly_rate = 150.00 WHERE assignment_id = 1;
UPDATE project_assignments SET hourly_rate = 100.00 WHERE assignment_id = 2;