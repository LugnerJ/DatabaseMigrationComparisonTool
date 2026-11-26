DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level SMALLINT DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20) DEFAULT 'OPEN',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_floor INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS archive_status BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS preferred_name VARCHAR(50);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS delivery_deadline DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity_score SMALLINT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocking_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tech_stack VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS utilization_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS supervisor_id INTEGER;

INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 101, 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'Marketing', 102, 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (1001, 'Migration Alpha', 1);
INSERT INTO tasks (task_id, project_id, task_title, assigned_to) VALUES (5001, 1001, 'Setup Database', 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 5001, 2, 'Initialization complete');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1001, 2, 'Lead Developer');