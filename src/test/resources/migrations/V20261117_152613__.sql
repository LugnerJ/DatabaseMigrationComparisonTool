DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 90000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 75000, 'Developer');
INSERT INTO projects (owner_id, name, description, budget, status) VALUES (1, 'Cloud Migration', 'Move servers to cloud', 50000.00, 'ACTIVE');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, due_date) VALUES (1, 'Set up VPN', 1, 2, '2024-12-01');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Make sure to check firewall settings.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Primary Implementation Lead');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(id);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN importance_level SET DEFAULT 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 'MEDIUM';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_internal SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN location_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ALTER COLUMN address SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN location_code SET DEFAULT 'HQ';
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN office_building SET DEFAULT 'Main';
ALTER TABLE task_comments ALTER COLUMN sentiment_score SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN access_level SET DEFAULT 'READ';
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ALTER COLUMN emergency_contact SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN client_name SET DEFAULT 'Internal';
ALTER TABLE project_tasks ALTER COLUMN tags SET DEFAULT 'General';
ALTER TABLE departments ALTER COLUMN cost_center_id SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN flag_for_review SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN shift_pattern SET DEFAULT 'Regular';