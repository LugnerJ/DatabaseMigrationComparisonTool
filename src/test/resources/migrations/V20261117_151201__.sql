DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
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
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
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
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (project_name, priority_level) VALUES ('Cloud Migration', 1);
INSERT INTO projects (project_name, priority_level) VALUES ('UI Redesign', 2);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Configure VPC', 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Setup Databases', 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase setup complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Need more permissions.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN participation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN access_key VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE tasks ADD COLUMN color_coding_hex VARCHAR(7);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_token VARCHAR(100);