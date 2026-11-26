DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Bob', 'Jones', 'bob@example.com', 2, '2021-03-10', 65000);

INSERT INTO projects (title, description, start_date, end_date, manager_id, status)
VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 1, 'In Progress');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed)
VALUES (1, 'Initial Assessment', 1, 1, '2023-02-01 09:00:00', TRUE);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed)
VALUES (1, 'Backup Database', 2, 1, '2023-03-01 17:00:00', FALSE);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed)
VALUES (1, 'Configure Load Balancers', 3, 1, '2023-04-01 17:00:00', FALSE);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed)
VALUES (1, 'Performance Testing', 4, 1, '2023-05-01 17:00:00', FALSE);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed)
VALUES (1, 'User Acceptance Testing', 5, 1, '2023-06-01 17:00:00', FALSE);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed)
VALUES (1, 'Production Deployment', 1, 1, '2023-07-01 17:00:00', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE employees ADD COLUMN direct_manager INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100)