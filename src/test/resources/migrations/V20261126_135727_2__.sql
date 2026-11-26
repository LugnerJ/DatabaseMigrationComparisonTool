DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_category VARCHAR(100)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO db_user_alpha;
GRANT developer_role TO db_user_beta;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Johnson', 'bjohnson@example.com', 1, 'Junior Developer');

INSERT INTO projects (title, description, status, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 'Active', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Security Audit', 'Conduct annual security review', 'Pending', 2);

INSERT INTO tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Define Infrastructure', 1, 8);
INSERT INTO tasks (project_id, title, assigned_to, complexity_score) VALUES (1, 'Select Provider', 3, 5);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Checking documentation.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 3, 'Support Developer');

-- Finalizing structural expansions
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN archivation_date DATE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN peer_reviewed BOOLEAN;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN mentioned_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN priority_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN capacity_utilization NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;