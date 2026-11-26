DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active',
    phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    priority INT DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Design', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 350000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 72000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-11-10', 95000.00, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Diana', 'Evans', 'diana@company.com', '2022-06-05', 68000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Edward', 'Franklin', 'edward@company.com', '2023-01-20', 60000.00, 4);

INSERT INTO projects (title, description, start_date, budget_allocated, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2024-01-01', 100000.00, 1);
INSERT INTO projects (title, description, start_date, budget_allocated, priority) VALUES ('New Website', 'Redesign main portal', '2024-02-01', 50000.00, 2);
INSERT INTO projects (title, description, start_date, budget_allocated, priority) VALUES ('Mobile App', 'Launch iOS and Android versions', '2024-03-01', 150000.00, 1);
INSERT INTO projects (title, description, start_date, budget_allocated, priority) VALUES ('HR System', 'Update performance tracking', '2024-04-01', 30000.00, 3);
INSERT INTO projects (title, description, start_date, budget_allocated, priority) VALUES ('Market Analysis', 'Q1 Trend analysis', '2024-05-01', 20000.00, 2);

INSERT INTO tasks (project_id, assigned_to, title, deadline, estimated_hours) VALUES (1, 1, 'Architecture Design', '2024-02-15', 40);
INSERT INTO tasks (project_id, assigned_to, title, deadline, estimated_hours) VALUES (1, 2, 'Network Config', '2024-02-20', 30);
INSERT INTO tasks (project_id, assigned_to, title, deadline, estimated_hours) VALUES (2, 3, 'UX Wireframes', '2024-03-01', 20);
INSERT INTO tasks (project_id, assigned_to, title, deadline, estimated_hours) VALUES (3, 1, 'API Development', '2024-04-15', 80);
INSERT INTO tasks (project_id, assigned_to, title, deadline, estimated_hours) VALUES (4, 5, 'Database Schema', '2024-04-20', 25);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started working on the layout.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Dependencies updated.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for network approval.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Feedback needed from manager.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Schema is ready for review.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Network Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Lead Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 1, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 5, 'Database Admin');

ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN importance INT;

UPDATE employees SET address = '123 Tech Lane', zip_code = '10001' WHERE id = 1;
UPDATE employees SET address = '456 Innovation Blvd', zip_code = '10002' WHERE id = 2;
UPDATE departments SET department_code = 'ENG', office_number = 'A101' WHERE id = 1;
UPDATE departments SET department_code = 'DES', office_number = 'B202' WHERE id = 2;
UPDATE projects SET client_name = 'Acme Corp', project_lead_id = 1 WHERE id = 1;
UPDATE projects SET client_name = 'Globex', project_lead_id = 3 WHERE id = 2;
UPDATE tasks SET severity_level = 'High', last_updated = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE tasks SET severity_level = 'Medium', last_updated = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE task_comments SET importance = 5 WHERE id = 1;
UPDATE task_comments SET importance = 3 WHERE id = 2;