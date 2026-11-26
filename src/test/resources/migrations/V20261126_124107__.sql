DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    description TEXT,
    estimated_hours INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    last_updated TIMESTAMP WITH TIME ZONE,
    category VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_allocation_hours INTEGER,
    notes TEXT,
    security_level INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE,
    is_public BOOLEAN DEFAULT TRUE,
    revision_number INTEGER,
    tags VARCHAR(255),
    sentiment_score FLOAT,
    version_label VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000.00, 'Alice');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Human Resources', 'Building B', 150000.00, 'Bob');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Sales', 'Building C', 300000.00, 'Charlie');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Marketing', 'Building D', 200000.00, 'David');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Operations', 'Building E', 400000.00, 'Eve');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 75000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Sam', 'Brown', 'sam.brown@corp.com', '2019-11-05', 60000, 'HR Specialist');

INSERT INTO projects (title, start_date, status, priority, client_name, estimated_hours) VALUES ('Cloud Migration', '2023-01-01', 'Active', 1, 'TechCorp', 1000);
INSERT INTO projects (title, start_date, status, priority, client_name, estimated_hours) VALUES ('Security Audit', '2023-02-01', 'Planning', 2, 'SafeBank', 500);

INSERT INTO tasks (project_id, assigned_to, task_name, due_date, complexity_score, category) VALUES (1, 1, 'Setup VPC', '2023-02-15', 5, 'Infrastructure');
INSERT INTO tasks (project_id, assigned_to, task_name, due_date, complexity_score, category) VALUES (1, 2, 'Migrate DB', '2023-03-01', 8, 'Backend');

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, is_lead) VALUES (1, 1, 'System Architect', '2023-01-05', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date, is_lead) VALUES (1, 2, 'Database Migration Specialist', '2023-01-10', FALSE);

INSERT INTO task_comments (task_id, employee_id, comment_text, created_at, sentiment_score) VALUES (1, 1, 'Initial setup complete.', '2023-02-05 10:00:00+00', 0.8);
INSERT INTO task_comments (task_id, employee_id, comment_text, created_at, sentiment_score) VALUES (2, 2, 'Waiting for schema validation.', '2023-02-20 14:30:00+00', 0.2);

ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_contact_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_notes TEXT;

ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN automation_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage FLOAT;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(50);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN equipment_inventory_id INTEGER;