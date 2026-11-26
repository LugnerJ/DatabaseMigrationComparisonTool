DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO developer_user;
INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC-01');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'SF-02');
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000.00, 'LON-03');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 1, 105000, 'Team Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 2, 80000, 'Marketing Specialist');
INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Internal Audit', '2023-06-01', '2023-09-01', 2, 'Planning');
INSERT INTO tasks (project_id, assigned_to, title, description, deadline) VALUES (1, 1, 'Setup CI/CD', 'Configure pipelines for production', '2023-05-01 17:00:00');
INSERT INTO tasks (project_id, assigned_to, title, description, deadline) VALUES (1, 2, 'Database Schema Review', 'Audit current schema performance', '2023-04-15 17:00:00');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial configuration complete.', 1);
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Infrastructure Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Architect');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_step VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(100);
ALTER TABLE tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack_summary TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automated_testing_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN file_attachment_path VARCHAR(1000);
ALTER TABLE departments ADD COLUMN primary_ledger_account VARCHAR(100);
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_requirement_id INTEGER;
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id UUID;
ALTER TABLE project_assignments ADD COLUMN access_level_code VARCHAR(20)