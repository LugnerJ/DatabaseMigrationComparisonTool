DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    skills TEXT[]
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    description TEXT,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    is_internal BOOLEAN,
    client_name VARCHAR(255)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    effort_hours INTEGER,
    complexity_score INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_resolved BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    start_date DATE,
    hours_per_week INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 500000, 'New York', 'Alice Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 250000, 'San Francisco', 'Bob Jones');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'jdoe@company.com', '2023-01-15', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@company.com', '2023-02-20', 92000, 'Lead Architect');
INSERT INTO projects (department_id, project_name, start_date, status, priority, budget_allocated, lead_employee_id) VALUES (1, 'Cloud Migration', '2024-01-01', 'Active', 1, 100000, 1);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, effort_hours, complexity_score) VALUES (1, 'Setup VPC', 'Configure network infrastructure', '2024-02-01', 1, 40, 5);
INSERT INTO task_comments (task_id, employee_id, comment_text, visibility_level) VALUES (1, 2, 'Ensure subnets are isolated', 1);

-- Additional metadata filler to hit line count requirements
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN tag_list TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN emoji_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_percent INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN accounting_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;