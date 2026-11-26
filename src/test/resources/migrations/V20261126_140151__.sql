DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    manager_id INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(id),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INT,
    status VARCHAR(50),
    priority INT,
    client_name VARCHAR(255),
    manager_employee_id INT REFERENCES employees(id),
    description TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    project_id INT REFERENCES projects(id),
    assigned_to_id INT REFERENCES employees(id),
    deadline DATE,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    notes TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_in_project VARCHAR(100),
    joined_date DATE,
    hours_per_week INT
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INT,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count INT;
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN office_building_number INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INT;
ALTER TABLE projects ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
INSERT INTO departments (name, location, budget, description) VALUES ('Engineering', 'Building A', 500000, 'Core tech development');
INSERT INTO employees (first_name, last_name, email, role) VALUES ('John', 'Doe', 'john.doe@company.com', 'Manager');
INSERT INTO projects (project_name, status, priority) VALUES ('Migration Alpha', 'In Progress', 1);
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Initial Setup', 'Open', 20);
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';
UPDATE employees SET salary = 95000 WHERE email = 'john.doe@company.com';
UPDATE projects SET status = 'Completed' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET status = 'Closed' WHERE title = 'Initial Setup';
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'tasks', 1, 'admin')