DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(150),
    employment_status VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT[],
    notes TEXT,
    priority_weight INTEGER,
    revision_count INTEGER DEFAULT 0,
    created_by VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG01', 'Floor 1');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT01', 'Floor 2');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR01', 'Floor 3');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', '2021-05-15');

INSERT INTO projects (department_id, project_name, start_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', 'in-progress');
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (1, 'Database Refactor', '2023-06-01', 'planned');

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline) VALUES (1, 1, 'Setup VPC', '2023-02-01');
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline) VALUES (1, 2, 'IAM Roles', '2023-02-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_chain VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN automated_deployment BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_names ON employees(last_name, first_name);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, middle_name) VALUES (2, 'Alice', 'Brown', 'abrown@example.com', '2022-02-20', 'J.');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, middle_name) VALUES (3, 'Bob', 'White', 'bwhite@example.com', '2019-11-11', 'T.');

UPDATE projects SET cost_center = 'CC-100' WHERE status = 'in-progress';
UPDATE projects SET risk_score = 5 WHERE priority_level > 2;

UPDATE project_tasks SET impact_level = 'High' WHERE is_completed = FALSE;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(10);

ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN storage_bucket_uri VARCHAR(500);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN team_capacity_used INTEGER;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);

INSERT INTO departments (name, code, office_location, region_code) VALUES ('Operations', 'OPS01', 'Building A', 'US-WEST');
INSERT INTO departments (name, code, office_location, region_code) VALUES ('Legal', 'LEG01', 'Building B', 'EU-CENTRAL');

UPDATE employees SET certification_level = 'Senior' WHERE salary > 100000;
UPDATE projects SET billing_cycle = 'Monthly' WHERE status = 'in-progress';
UPDATE project_tasks SET quality_gate_status = 'Pending' WHERE is_completed = FALSE;