DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    status VARCHAR(20) DEFAULT 'full-time'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    project_code VARCHAR(20) UNIQUE,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2022-01-15', 5);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2022-02-20', 4);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_grade) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2021-11-05', 3);

INSERT INTO projects (dept_id, project_name, start_date, estimated_end_date, priority_level, project_code) VALUES (1, 'System Upgrade', '2023-01-01', '2023-12-31', 1, 'SYS-001');
INSERT INTO projects (dept_id, project_name, start_date, estimated_end_date, priority_level, project_code) VALUES (1, 'Database Migration', '2023-06-01', '2024-06-01', 2, 'DB-002');

INSERT INTO project_tasks (project_id, task_title, due_date, complexity_score) VALUES (1, 'Backup old DB', '2023-02-01', 3);
INSERT INTO project_tasks (project_id, task_title, due_date, complexity_score) VALUES (1, 'Install New Cluster', '2023-03-01', 8);
INSERT INTO project_tasks (project_id, task_title, due_date, complexity_score) VALUES (2, 'Schema Design', '2023-07-01', 5);

INSERT INTO project_assignments (emp_id, project_id, assignment_date, hours_allocated) VALUES (1, 1, '2023-01-05', 40);
INSERT INTO project_assignments (emp_id, project_id, assignment_date, hours_allocated) VALUES (2, 1, '2023-01-05', 20);
INSERT INTO project_assignments (emp_id, project_id, assignment_date, hours_allocated) VALUES (1, 2, '2023-06-05', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'probation';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN emp_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN reports_to INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_update TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_function VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN internal_remarks TEXT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE projects ADD COLUMN status_history TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50)