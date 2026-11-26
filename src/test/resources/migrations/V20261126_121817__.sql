DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_allocation NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    task_priority INTEGER DEFAULT 1,
    estimated_hours INTEGER NOT NULL,
    actual_hours INTEGER DEFAULT 0,
    status VARCHAR(30) DEFAULT 'TODO',
    deadline_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'NYC-01', 5000000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Sales', 'SF-02', 2500000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, '2021-03-22', 105000);

INSERT INTO projects (project_code, project_name, start_date, department_id) VALUES ('PRJ-001', 'Cloud Migration', '2023-06-01', 1);
INSERT INTO projects (project_code, project_name, start_date, department_id) VALUES ('PRJ-002', 'CRM Update', '2023-09-01', 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Setup Kubernetes', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Migration', 80);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Update Lead Tracking', 20);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'JUNIOR';
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50) DEFAULT 'HQ';
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, seniority_level) VALUES ('Alice', 'Brown', 'abrown@example.com', 2, '2019-11-10', 88000, 'SENIOR');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, seniority_level) VALUES ('Bob', 'White', 'bwhite@example.com', 1, '2022-05-14', 72000, 'MID');

UPDATE projects SET priority_score = 10, sponsor_name = 'Executive Board' WHERE project_code = 'PRJ-001';
UPDATE projects SET priority_score = 5, sponsor_name = 'Sales VP' WHERE project_code = 'PRJ-002';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN task_priority SET DEFAULT 5;
ALTER TABLE departments ALTER COLUMN location_code SET DEFAULT 'TBD';

INSERT INTO project_members (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_members (project_id, employee_id, role_description, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_members (project_id, employee_id, role_description, is_lead) VALUES (2, 3, 'Project Coordinator', TRUE);