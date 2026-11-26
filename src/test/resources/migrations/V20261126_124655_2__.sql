DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100) NOT NULL,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(100) NOT NULL,
    hours_estimated INTEGER,
    difficulty_level SMALLINT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocated_percentage SMALLINT
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN performance_rating SMALLINT;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level SMALLINT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN external_code VARCHAR(50);

INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building B', 750000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-15', 92000);
INSERT INTO projects (dept_id, title, status, priority) VALUES (1, 'Quantum Computing', 'active', 5);
INSERT INTO projects (dept_id, title, status, priority) VALUES (2, 'Supply Chain Optimization', 'active', 4);

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_dept ON projects(dept_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);
CREATE INDEX idx_milestone_proj ON project_milestones(project_id);

ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50)