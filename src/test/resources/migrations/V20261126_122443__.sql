DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    date_of_birth DATE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    total_estimated_hours INTEGER,
    actual_hours_spent INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    complexity_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE user_sessions (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    login_time TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    is_valid BOOLEAN DEFAULT TRUE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_sessions TO app_admin;

GRANT SELECT ON TABLE departments TO app_read_only;
GRANT SELECT ON TABLE employees TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE tasks TO app_read_only;
GRANT SELECT ON TABLE project_assignments TO app_read_only;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 5000000.00, 'Floor 1');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 1000000.00, 'Floor 2');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT', 2000000.00, 'Floor 3');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SAL', 3000000.00, 'Floor 4');
INSERT INTO departments (name, code, budget, location) VALUES ('Finance', 'FIN', 4000000.00, 'Floor 5');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-01', 90000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-02-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2, '2019-05-10', 70000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Williams', 'bob.w@example.com', 3, '2022-08-20', 65000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie.b@example.com', 4, '2023-01-10', 75000, 'Sales Rep');

INSERT INTO projects (name, department_id, start_date, status, priority, total_estimated_hours) VALUES ('Cloud Migration', 1, '2023-09-01', 'In Progress', 'High', 500);
INSERT INTO projects (name, department_id, start_date, status, priority, total_estimated_hours) VALUES ('Website Redesign', 3, '2023-10-01', 'Planned', 'Medium', 300);
INSERT INTO projects (name, department_id, start_date, status, priority, total_estimated_hours) VALUES ('Annual Budget Review', 5, '2023-11-01', 'Planned', 'High', 150);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (1, 1, 'Refactor DB', 'Refactor the core database schema', '2023-12-01', 50);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (1, 2, 'Setup K8s', 'Initialize kubernetes clusters', '2023-12-15', 20);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (2, 4, 'UI Mockups', 'Create wireframes for new site', '2024-01-01', 0);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Backend Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DevOps Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'Content Strategist');

INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'employees', 1, 'System', 'Initial import');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'employees', 2, 'System', 'Initial import');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'employees', 3, 'System', 'Initial import');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'projects', 1, 'System', 'Project initialization');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'projects', 2, 'System', 'Project initialization');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(255);
ALTER TABLE user_sessions ADD COLUMN last_access TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET middle_name = 'Middle' WHERE id = 1;
UPDATE projects SET is_confidential = TRUE WHERE id = 3;
UPDATE tasks SET priority_rank = 1 WHERE id = 1;
UPDATE departments SET internal_email = 'eng@company.com' WHERE id = 1;
UPDATE user_sessions SET last_access = CURRENT_TIMESTAMP WHERE id = 1;

DELETE FROM audit_logs WHERE id > 100;
DELETE FROM user_sessions WHERE is_valid = FALSE;

-- End of migration script sequence