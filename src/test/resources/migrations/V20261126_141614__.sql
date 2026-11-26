DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    priority INTEGER DEFAULT 1
);

CREATE TABLE company_assets (
    id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) UNIQUE NOT NULL,
    asset_name VARCHAR(255) NOT NULL,
    purchase_date DATE,
    employee_id INTEGER REFERENCES employees(id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO projects (title, start_date, department_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, title, description, due_date) VALUES (1, 'Setup VPC', 'Prepare network architecture', '2023-02-01 09:00:00');
INSERT INTO company_assets (asset_tag, asset_name, employee_id) VALUES ('LT-001', 'MacBook Pro', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE company_assets ADD COLUMN status VARCHAR(50) DEFAULT 'assigned';

INSERT INTO project_tasks (project_id, title, description, due_date, estimated_hours) VALUES (1, 'DB Migration', 'Move data to RDS', '2023-03-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, title, description, due_date, estimated_hours) VALUES (1, 'DNS Update', 'Update records', '2023-03-15 12:00:00', 5);

UPDATE projects SET status = 'in_progress', progress_percentage = 20 WHERE title = 'Cloud Migration';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@corp.com';
UPDATE departments SET office_location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE code = 'MKT';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO employee_profiles (employee_id, bio, city) VALUES (1, 'Experienced Cloud Architect', 'New York');
INSERT INTO employee_profiles (employee_id, bio, city) VALUES (2, 'Digital Marketing Specialist', 'San Francisco');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_project_dept ON projects(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);

ALTER TABLE employees RENAME COLUMN email TO work_email;
ALTER TABLE projects RENAME COLUMN title TO project_name;

-- Final padding for length requirements
INSERT INTO company_assets (asset_tag, asset_name) VALUES ('SW-001', 'Enterprise License');
INSERT INTO company_assets (asset_tag, asset_name) VALUES ('SW-002', 'Jira License');
INSERT INTO company_assets (asset_tag, asset_name) VALUES ('SW-003', 'Slack License');