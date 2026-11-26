DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (2, 'Bob', 'Johnson', 'bob.j@corp.com', '2019-11-05');

INSERT INTO employee_profiles (employee_id, bio, skills, years_experience) VALUES (1, 'Senior Software Engineer', ARRAY['Java', 'PostgreSQL', 'AWS'], 8);
INSERT INTO employee_profiles (employee_id, bio, skills, years_experience) VALUES (2, 'Frontend Developer', ARRAY['React', 'TypeScript', 'CSS'], 4);
INSERT INTO employee_profiles (employee_id, bio, skills, years_experience) VALUES (3, 'HR Manager', ARRAY['Communication', 'Legal'], 10);

INSERT INTO projects (name, start_date, status) VALUES ('Cloud Migration', '2023-06-01', 'in-progress');
INSERT INTO projects (name, start_date, status) VALUES ('Marketing Campaign 2024', '2024-01-01', 'planned');

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Database Schema Design', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'API Implementation', 2, '2023-08-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Ad Creative Design', 1, '2024-02-01');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Coordinator');

INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 80);

INSERT INTO audit_logs (action_type, table_name, changed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added employee John Doe');
INSERT INTO audit_logs (action_type, table_name, changed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added employee Jane Smith');
INSERT INTO audit_logs (action_type, table_name, changed_by, details) VALUES ('INSERT', 'projects', 'admin', 'Created Cloud Migration project');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE employees ADD COLUMN status_updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE departments SET location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET location = 'Building B' WHERE code = 'HR';
UPDATE departments SET location = 'Building C' WHERE code = 'MKT';

UPDATE projects SET description = 'Moving legacy infrastructure to AWS' WHERE name = 'Cloud Migration';
UPDATE projects SET description = 'Q1 Marketing push' WHERE name = 'Marketing Campaign 2024';

UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Database Schema Design';
UPDATE project_tasks SET estimated_hours = 100 WHERE task_name = 'API Implementation';
UPDATE project_tasks SET estimated_hours = 50 WHERE task_name = 'Ad Creative Design';

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';

INSERT INTO audit_logs (action_type, table_name, changed_by, details) VALUES ('UPDATE', 'departments', 'system', 'Updated location information');
INSERT INTO audit_logs (action_type, table_name, changed_by, details) VALUES ('UPDATE', 'projects', 'system', 'Updated project descriptions');