DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(200),
    description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Sales', 'Building B', 250000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'HR', 'Building C', 150000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2, 85000, 'Sales Manager');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (2, 'Market Expansion', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, completed) VALUES (1, 1, 1, 'Setup DB', 'Configure primary DB instances', '2023-02-01', TRUE);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, completed) VALUES (2, 1, 1, 'Migration Script', 'Write automation scripts', '2023-03-01', FALSE);
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by) VALUES (1, 1, 'Done with initial setup', 1);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 2, 2, 'Coordinator');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN department_reference INTEGER;
ALTER TABLE departments ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;