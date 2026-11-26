DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_email VARCHAR(255),
    cost_center INTEGER,
    audit_code VARCHAR(50),
    office_room_number INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_full_time BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    ssn_hash VARCHAR(256),
    emergency_contact VARCHAR(255),
    vacation_days_accrued INTEGER,
    remote_work_eligible BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER,
    birth_date DATE,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    project_manager_id INTEGER REFERENCES employees(emp_id),
    internal_code VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE,
    phase_number INTEGER,
    documentation_url TEXT,
    risk_assessment_score INTEGER,
    team_size_limit INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER,
    hours_estimated NUMERIC(5, 2),
    tags VARCHAR(255),
    dependency_task_id INTEGER,
    last_updated_by VARCHAR(100),
    verification_required BOOLEAN DEFAULT TRUE,
    priority_weight FLOAT,
    error_log_id INTEGER,
    acceptance_criteria TEXT
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    attachment_path TEXT,
    sentiment_score FLOAT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocated_percentage FLOAT,
    start_assignment DATE,
    end_assignment DATE,
    is_primary_assignment BOOLEAN,
    reporting_manager_id INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT, UPDATE ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN confidential_data_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contract_signed_date DATE;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN automated_deployment_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN system_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN skill_set_used TEXT;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP, TRUE, 'eng.mgr@corp.com', 101, 'ENG-001', 101, 'Primary Tech Dept', 'US-WEST');
INSERT INTO employees VALUES (1001, 1, 'John', 'Doe', 'j.doe@corp.com', '2020-01-15', 95000.00, TRUE, 'Lead Developer', 'HASH123', 'Jane Doe', 20, TRUE, 5, '1985-05-20', 15, 'P12345', 'A+');
INSERT INTO projects VALUES (501, 'System Migration', '2023-01-01', '2024-12-31', 'Active', 1, 'Global Corp', 150000.00, 1001, 'SM-2023', TRUE, 1, 'http://docs.corp', 8, 10, FALSE, '2022-12-01');
INSERT INTO tasks VALUES (9001, 501, 1001, 'Design Database Schema', '2023-06-01 17:00:00', FALSE, 5, 40.5, 'SQL,PostgreSQL', NULL, 'Admin', TRUE, 0.95, 888, 'Schema must pass normalization', FALSE, TRUE);
INSERT INTO task_comments VALUES (7001, 9001, 'Initial thought on indexing', 1001, CURRENT_TIMESTAMP, FALSE, '/path/doc.pdf', 0.8, 0, 'LOG-999');
INSERT INTO project_assignments VALUES (1, 501, 1001, 'Lead Architect', 100.0, '2023-01-01', '2024-12-31', TRUE, 1001, 150.00, 'PostgreSQL, Java, Spring');