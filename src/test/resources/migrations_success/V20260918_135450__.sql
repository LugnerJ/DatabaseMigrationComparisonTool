DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    attachment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    file_name VARCHAR(255),
    file_size_bytes BIGINT,
    uploaded_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_proj_status ON projects(status);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO migration_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-NY', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 'US-CA', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade) VALUES (1, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 5);
INSERT INTO projects (project_id, project_name, status, department_id) VALUES (101, 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, priority) VALUES (1001, 101, 'Setup DB', 1, 3);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5001, 1001, 1, 'Initial setup started');
INSERT INTO task_attachments (attachment_id, task_id, file_name, file_size_bytes) VALUES (9001, 1001, 'schema.sql', 1024);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, assigned_date) VALUES (8001, 101, 1, 'Lead', '2023-10-01');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN utilization_pct INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN creator_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(64);
ALTER TABLE task_attachments ADD COLUMN storage_bucket VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_on_call BOOLEAN;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_reason VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN expiry_date DATE;
ALTER TABLE task_comments ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN payment_type VARCHAR(50)