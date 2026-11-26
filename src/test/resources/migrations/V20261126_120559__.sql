DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    role_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT manager_role TO dev_user;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000, 'Building B', 'MKT-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 100000, 'Building C', 'HR-001');

INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 80000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'Marketer');

INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (2, 'Brand Revamp', '2023-02-01', 'Planned', 2);

INSERT INTO tasks (project_id, assigned_to, title, description, estimated_hours) VALUES (1, 1, 'Setup Cluster', 'Setup the new K8s cluster', 40);
INSERT INTO tasks (project_id, assigned_to, title, description, estimated_hours) VALUES (1, 2, 'DB Migration', 'Move data to RDS', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(department_id);
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN contribution_percentage INTEGER;
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN logs_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE task_comments ADD COLUMN resolution_time_minutes INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN wiki_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN performance_rating_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN deployment_frequency_per_week INTEGER;