DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS department_budgets;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated NUMERIC(10, 2)
);
CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    fiscal_year INTEGER,
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2)
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(100),
    key_value VARCHAR(255)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON department_budgets TO data_analyst_user;
GRANT SELECT ON project_metadata TO data_analyst_user;
INSERT INTO departments (name, location) VALUES ('Engineering', 'Building A'), ('Human Resources', 'Building B'), ('Marketing', 'Building C'), ('Finance', 'Building D'), ('Sales', 'Building E');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 85000.00), (1, 'Jane', 'Smith', 'jane.smith@example.com', 92000.00), (2, 'Bob', 'Brown', 'bob.brown@example.com', 60000.00), (3, 'Alice', 'White', 'alice.white@example.com', 75000.00), (4, 'Charlie', 'Green', 'charlie.green@example.com', 80000.00);
INSERT INTO projects (title, description, status, manager_id) VALUES ('System Migration', 'Migrate servers to cloud', 'In Progress', 1), ('HR Portal', 'New employee onboarding', 'Planned', 3), ('Marketing Campaign', 'Q4 Strategy', 'Completed', 4);
INSERT INTO tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Database Backup', 1), (1, 2, 'Schema Design', 1), (2, 3, 'Draft Requirements', 2), (3, 4, 'Create Assets', 3);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead', 40), (1, 2, 'Dev', 30), (2, 3, 'HR Lead', 20), (3, 4, 'Marketing Lead', 25);
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount) VALUES (1, 2024, 500000.00, 150000.00), (2, 2024, 200000.00, 50000.00), (3, 2024, 300000.00, 100000.00), (4, 2024, 400000.00, 20000.00), (5, 2024, 250000.00, 80000.00);
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'CloudProvider', 'AWS'), (1, 'Region', 'US-East'), (2, 'Platform', 'Web'), (3, 'Platform', 'Social');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments RENAME TO department_units;
ALTER TABLE department_units RENAME COLUMN name TO unit_name;
ALTER TABLE department_units RENAME COLUMN location TO building_site;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE department_budgets ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE department_units ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_metadata ADD COLUMN data_type VARCHAR(50);
ALTER TABLE department_budgets ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE department_units ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE department_budgets ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_working BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN storage_bucket VARCHAR(255);
ALTER TABLE department_units ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE department_budgets ADD COLUMN approval_required BOOLEAN;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN access_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE department_units ADD COLUMN division_id INTEGER;
ALTER TABLE employees ADD COLUMN hire_source VARCHAR(100);
ALTER TABLE department_budgets ADD COLUMN override_amount NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN version_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE department_units ADD COLUMN iso_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE department_budgets ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_priority INTEGER;
ALTER TABLE department_units ADD COLUMN parent_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_metadata ADD COLUMN source_app VARCHAR(50)