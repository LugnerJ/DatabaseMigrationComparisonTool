DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2022-01-15', 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 95000, 'Lead Dev');
INSERT INTO projects (project_name, start_date, end_date, priority, description) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 'Migrate servers to cloud');
INSERT INTO tasks (project_id, task_name, status, due_date, assigned_to) VALUES (1, 'Setup VPC', 'Pending', '2023-07-01', 1);
INSERT INTO tasks (project_id, task_name, status, due_date, assigned_to) VALUES (1, 'Backup DB', 'In Progress', '2023-07-15', 2);
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'VPC configuration started', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Primary Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Team Lead');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Backlog';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dev_notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN spam_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verification_step VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER;
ALTER TABLE departments ADD COLUMN mail_stop VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN architecture_diagram_path VARCHAR(255);
ALTER TABLE tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN formatting_style VARCHAR(20)