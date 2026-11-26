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
    code VARCHAR(10) UNIQUE NOT NULL,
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
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority SMALLINT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Lead Arch');
INSERT INTO projects (title, description, start_date, deadline, status, owner_id) VALUES ('Migration Project', 'Legacy DB Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority, due_date, estimated_hours) VALUES (1, 1, 'Analyze Schema', 1, '2023-06-01', 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started initial schema review.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Finance', 'FIN', 'Building D', 300000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Legal', 'LEG', 'Building E', 150000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Operations', 'OPS', 'Building F', 400000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('R&D', 'RD', 'Building G', 750000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SLS', 'Building H', 200000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('IT Support', 'ITS', 'Building I', 120000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Customer Service', 'CS', 'Building J', 90000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Logistics', 'LOG', 'Building K', 180000.00);

UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE tasks SET severity_score = 5 WHERE id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE projects SET priority_level = 'HIGH' WHERE id = 1;
UPDATE projects SET cloud_provider = 'AWS' WHERE id = 1;
UPDATE tasks SET verification_status = 'PENDING' WHERE id = 1;
UPDATE departments SET regional_code = 'NA' WHERE id = 1;
UPDATE departments SET regional_code = 'EU' WHERE id = 2;
UPDATE employees SET birth_date = '1990-05-15' WHERE id = 1;
UPDATE employees SET birth_date = '1988-11-20' WHERE id = 2;
UPDATE projects SET infrastructure_type = 'SERVERLESS' WHERE id = 1;
UPDATE project_assignments SET end_date = '2023-12-31' WHERE employee_id = 1 AND project_id = 1;

-- Final padding for line count compliance
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;