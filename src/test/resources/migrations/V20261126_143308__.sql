DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255),
    description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO projects (project_name, status, department_id) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_level) VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_level) VALUES (1, 2, 'Migrate Database', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 70000, 'Marie');
INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 2, 72000, 'Lee');
INSERT INTO projects (project_name, status, department_id, manager_id) VALUES ('Campaign 2024', 'PLANNED', 2, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_level) VALUES (2, 3, 'Market Research', 2);

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;

UPDATE project_tasks SET due_date = '2024-12-31' WHERE priority_level = 1;
UPDATE projects SET priority = 1 WHERE status = 'IN_PROGRESS';
UPDATE departments SET internal_code = 'ENG01' WHERE department_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE department_name = 'Marketing';

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'DB Admin');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Campaign Lead');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE project_tasks SET complexity_score = 5 WHERE task_title = 'Setup VPC';
UPDATE project_tasks SET complexity_score = 8 WHERE task_title = 'Migrate Database';
UPDATE employees SET is_active = TRUE WHERE department_id = 1;
UPDATE projects SET end_date = '2025-01-01' WHERE project_name = 'Cloud Migration';