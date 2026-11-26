DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_number VARCHAR(10);

ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS complexity_score INTEGER;

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skill_level INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS comments TEXT;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, TRUE, 'ENG-01', 10, 101, '555-0101', 'OFF-1');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000, CURRENT_TIMESTAMP, TRUE, 'MKT-01', 11, 102, '555-0102', 'OFF-2');
INSERT INTO departments VALUES (3, 'HR', 'Building A', 100000, CURRENT_TIMESTAMP, TRUE, 'HR-01', 10, 103, '555-0103', 'OFF-3');
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-01', 80000, 'Lead', '101', '1985-05-15', 'Road 1', 'Jane Doe', FALSE);
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'a.smith@company.com', 2, '2021-02-01', 75000, 'Manager', '102', '1990-08-20', 'Road 2', 'Bob Smith', TRUE);
INSERT INTO projects VALUES (501, 'Data Migration', '2023-01-01', '2023-12-31', 'Active', 1, 'Migration of legacy data', 'IT', 'Acme Corp', 'Alice Brown', 5);
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Planning', 2, 'Rebranding company', 'Marketing', 'Global Co', 'Tom White', 3);
INSERT INTO project_members VALUES (1001, 501, 101, 'Lead Engineer', '2023-01-01', 100.00, TRUE, TRUE, 5, 'Good');
INSERT INTO project_members VALUES (1002, 502, 102, 'Project Manager', '2023-06-01', 120.00, TRUE, TRUE, 5, 'Excellent');
INSERT INTO project_tasks VALUES (9001, 501, 101, 'Prepare DB Scripts', '2023-02-01', FALSE, 20, 5, 'High', 'Phase1', TRUE, NULL);
INSERT INTO project_tasks VALUES (9002, 501, 101, 'Execute Migration', '2023-03-01', FALSE, 40, 8, 'Critical', 'Phase2', TRUE, 9001);