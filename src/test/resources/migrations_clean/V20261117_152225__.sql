DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    created_by_user VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed_at TIMESTAMP,
    priority_level VARCHAR(20),
    task_type VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER DEFAULT 1
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;
GRANT SELECT ON projects TO staff_member;

ALTER TABLE employees ADD COLUMN rank_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN verification_code VARCHAR(64);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_index INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN certification_required VARCHAR(100);

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG', 500000.00, 'North Wing');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 150000.00, 'South Wing');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 85000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, 92000.00, 'Team Lead');
INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Database migration to Postgres 16', 'in-progress');
INSERT INTO tasks (project_id, title, assigned_to, priority_level) VALUES (1, 'Schema Creation', 1, 'High');
INSERT INTO tasks (project_id, title, assigned_to, priority_level) VALUES (1, 'Permission Setup', 2, 'Medium');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema definition completed.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Revoked public access and assigned roles.');
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (2, 1, 'Project Architect', TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_description, is_lead) VALUES (1, 1, 'Developer', FALSE);

UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE employees SET salary = 95000.00 WHERE email = 'jdoe@example.com';
UPDATE departments SET budget = 550000.00 WHERE code = 'ENG';
UPDATE tasks SET is_flagged = TRUE WHERE priority_level = 'High';
UPDATE task_comments SET visibility_level = 2 WHERE is_internal = FALSE;