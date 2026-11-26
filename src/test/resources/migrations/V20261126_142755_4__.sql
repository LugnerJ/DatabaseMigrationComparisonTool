DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INT,
    department_id INT REFERENCES departments(id),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255),
    home_address TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    priority INT,
    budget_allocated INT,
    objective TEXT,
    estimated_hours INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    tags VARCHAR(255),
    version_id INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    contribution_percentage INT,
    access_level INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    target_id INT,
    performed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_state TEXT,
    current_state TEXT,
    ip_address VARCHAR(45),
    system_version VARCHAR(20)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT ON audit_logs TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN peer_reviewed BOOLEAN;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN server_node VARCHAR(50);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-01', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2023-02-15', 92000, 1);
INSERT INTO projects (title, description, department_id, status, priority) VALUES ('Core Migration', 'Database migration project', 1, 'In-Progress', 1);
INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 1, 'Design Schema', 5);
INSERT INTO audit_logs (action_type, target_table, performed_by) VALUES ('INSERT', 'projects', 'admin');
INSERT INTO audit_logs (action_type, target_table, performed_by) VALUES ('INSERT', 'tasks', 'admin');
INSERT INTO audit_logs (action_type, target_table, performed_by) VALUES ('UPDATE', 'employees', 'admin');
INSERT INTO audit_logs (action_type, target_table, performed_by) VALUES ('INSERT', 'departments', 'admin');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Senior Developer');