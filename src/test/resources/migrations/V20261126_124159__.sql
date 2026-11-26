DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_reached BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_milestones TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 92000, 'Analyst');

INSERT INTO projects (owner_id, name, description, start_date, budget, status) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 500000, 'Active');
INSERT INTO projects (owner_id, name, description, start_date, budget, status) VALUES (2, 'Website Redesign', 'Update frontend stack', '2023-06-01', 150000, 'Planning');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, estimated_hours) VALUES (1, 1, 'Architecture Review', 1, '2023-02-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, estimated_hours) VALUES (1, 2, 'IAM Setup', 2, '2023-02-15 17:00:00', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, estimated_hours) VALUES (2, 2, 'Component Design', 3, '2023-07-01 17:00:00', 60);

INSERT INTO project_milestones (project_id, title, due_date, is_reached) VALUES (1, 'Phase 1 Complete', '2023-03-01', TRUE);
INSERT INTO project_milestones (project_id, title, due_date, is_reached) VALUES (1, 'Beta Launch', '2023-09-01', FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Cloud Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Frontend Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_hours_logged INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;