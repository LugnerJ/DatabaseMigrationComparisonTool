DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_credentials;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE employee_credentials (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    employee_id INTEGER REFERENCES employees(id),
    role_title VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(id),
    budget_limit NUMERIC(18, 2),
    client_name VARCHAR(255),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    assignment_type VARCHAR(50)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON departments, employees, projects, project_tasks, project_metadata TO data_analyst_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Human Resources', 'HR'), ('Marketing', 'MKT'), ('Finance', 'FIN'), ('Operations', 'OPS');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 85000), ('Bob', 'Johnson', 'bob@company.com', '2019-05-15', 72000), ('Charlie', 'Davis', 'charlie@company.com', '2021-03-22', 65000);
INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', 'in_progress'), ('Internal Audit', 'Quarterly review', 'pending'), ('Marketing Blitz', 'Q4 campaign', 'planned');
INSERT INTO project_tasks (project_id, title, is_completed) VALUES (1, 'Setup VPC', TRUE), (1, 'Database Migration', FALSE), (2, 'Financial Statement Review', FALSE), (3, 'Ad Placement', FALSE);
INSERT INTO project_metadata (project_id, budget_limit, client_name) VALUES (1, 50000.00, 'Global Tech'), (2, 10000.00, 'Internal'), (3, 25000.00, 'Local Brand');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Completed on schedule'), (2, 1, 'Blocked by network permissions'), (3, 2, 'Pending documents from finance');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead'), (1, 2, 'Developer'), (2, 3, 'Auditor');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, assignment_type) VALUES (1, 1, 160, 'Development'), (2, 3, 40, 'Review'), (3, 2, 80, 'Creative');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_metadata ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employee_credentials ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_metadata ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE task_comments ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN stakeholders TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN objective TEXT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN deadline_extension DATE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN performance_metric NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_text TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);