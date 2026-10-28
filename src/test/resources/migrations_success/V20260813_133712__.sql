DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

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
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INT,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    deadline DATE,
    priority INT,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT, INSERT ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Austin');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 98000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'White', 'awhite@corp.com', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Black', 'cblack@corp.com', 85000);

INSERT INTO projects (name, deadline, priority, description) VALUES ('Cloud Migration', '2025-12-31', 1, 'Migrating on-prem to AWS');
INSERT INTO projects (name, deadline, priority, description) VALUES ('Mobile App', '2025-06-30', 2, 'Development of iOS and Android app');
INSERT INTO projects (name, deadline, priority, description) VALUES ('Marketing Campaign', '2025-03-31', 3, 'Q1 social media push');

INSERT INTO tasks (project_id, title, status, due_date) VALUES (1, 'Setup VPC', 'Pending', '2025-01-15');
INSERT INTO tasks (project_id, title, status, due_date) VALUES (1, 'Setup DB', 'InProgress', '2025-02-01');
INSERT INTO tasks (project_id, title, status, due_date) VALUES (2, 'Design UI', 'Pending', '2025-04-01');

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Need AWS credentials');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Done with initial setup');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for dev team');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN assigned_to_employee_id INT REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN effort_hours INT;
ALTER TABLE task_comments ADD COLUMN author_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN urgency_level INT;
ALTER TABLE departments ADD COLUMN department_head_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;

CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    message TEXT
);

INSERT INTO logs (event_type, message) VALUES ('INIT', 'Migration completed successfully');

UPDATE employees SET phone_number = '555-0101', office_building = 'Building A' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_building = 'Building A' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_building = 'Building B' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_building = 'Building C' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105', office_building = 'Building D' WHERE id = 5;

UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 20000.00 WHERE id = 3;

UPDATE tasks SET assigned_to_employee_id = 1, effort_hours = 40 WHERE id = 1;
UPDATE tasks SET assigned_to_employee_id = 2, effort_hours = 80 WHERE id = 2;
UPDATE tasks SET assigned_to_employee_id = 1, effort_hours = 20 WHERE id = 3;

UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MAR-01' WHERE id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE id = 3;
UPDATE departments SET internal_code = 'FIN-01' WHERE id = 4;
UPDATE departments SET internal_code = 'SAL-01' WHERE id = 5;

UPDATE project_assignments SET role_description = 'Lead Developer', hours_allocated = 100 WHERE id = 1;
UPDATE project_assignments SET role_description = 'Junior Developer', hours_allocated = 50 WHERE id = 2;
UPDATE project_assignments SET role_description = 'Manager', hours_allocated = 20 WHERE id = 3;

INSERT INTO logs (event_type, message) VALUES ('UPDATE', 'Initial data population finished');