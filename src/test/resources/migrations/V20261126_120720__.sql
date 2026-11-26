DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    emergency_contact VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE(completed) ON project_tasks TO junior_dev;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (dept_name, office_location, budget, internal_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT-01');

INSERT INTO employees (first_name, last_name, email, dept_id, salary_grade) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, dept_id, salary_grade) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, 4);

INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'in-progress');

INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 2, 'Setup Server', 8);

ALTER TABLE employees RENAME COLUMN salary_grade TO performance_rank;
ALTER TABLE projects RENAME COLUMN status TO workflow_state;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;

ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE employee_profiles ADD COLUMN access_level INTEGER;

ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);

ALTER TABLE projects ADD COLUMN archiver_user_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);

ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;

ALTER TABLE employee_profiles ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(10);

ALTER TABLE departments ADD COLUMN manager_ref_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;

ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;

ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;

ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_zone VARCHAR(50);

ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;

ALTER TABLE project_tasks ADD COLUMN effort_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_found BOOLEAN DEFAULT FALSE;