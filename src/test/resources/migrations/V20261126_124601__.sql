DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_code VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    head_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    dept_code VARCHAR(10) REFERENCES departments(dept_code)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00, TRUE, 'IT', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2020-02-15', 82000.00, TRUE, 'HR', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 95000.00, TRUE, 'IT', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO departments VALUES ('IT', 'Information Technology', 'Building A', 500000.00, 1);
INSERT INTO departments VALUES ('HR', 'Human Resources', 'Building B', 200000.00, 2);

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1, 'IT');
INSERT INTO projects VALUES (102, 'Onboarding Automation', '2023-06-01', '2023-09-01', 'COMPLETED', 2, 'HR');

INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (101, 1, 'Manager', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (101, 3, 'Lead Developer', '2023-01-10');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (102, 2, 'Manager', '2023-06-01');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed) VALUES (101, 'Setup AWS', 1, 3, '2023-02-01 17:00:00', TRUE);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed) VALUES (101, 'Data Migration', 2, 3, '2023-03-01 17:00:00', FALSE);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, is_completed) VALUES (102, 'Define Workflows', 1, 2, '2023-07-01 17:00:00', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_funding NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_schedule VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level INTEGER;