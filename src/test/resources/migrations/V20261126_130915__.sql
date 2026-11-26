DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    hours_allocated NUMERIC(10, 2),
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 85000.00, '2022-01-15');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 92000.00, '2021-03-22');
INSERT INTO projects (name, description, start_date, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-06-01', 'In Progress');
INSERT INTO project_members (proj_id, emp_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_tasks (proj_id, title, priority, deadline) VALUES (1, 'Database Schema Setup', 1, '2023-07-01 17:00:00');
INSERT INTO project_assignments (task_id, member_id, hours_allocated) VALUES (1, 1, 40.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN requires_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;