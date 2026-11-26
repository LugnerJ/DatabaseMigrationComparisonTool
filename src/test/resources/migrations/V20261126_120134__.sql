DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_rank INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority INTEGER,
    deadline DATE,
    created_by INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;

ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'US-NY');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'US-CA');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (3, 'HR', 100000.00, 'UK-LDN');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (4, 'Sales', 300000.00, 'DE-BER');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (5, 'Legal', 150000.00, 'FR-PAR');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000, 2, 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (4, 'David', 'Wilson', 'david@company.com', '2022-06-10', 60000, 3, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, access_level) VALUES (5, 'Eve', 'Davis', 'eve@company.com', '2023-01-01', 65000, 4, 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_rank, is_urgent) VALUES (101, 'Migration A', '2024-01-01', '2024-12-31', 1, 1, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_rank, is_urgent) VALUES (102, 'Campaign B', '2024-02-01', '2024-06-01', 3, 2, FALSE);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_rank, is_urgent) VALUES (103, 'Internal Policy', '2024-03-01', '2024-09-01', 4, 3, FALSE);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_rank, is_urgent) VALUES (104, 'Sales Optimization', '2024-04-01', '2024-10-01', 5, 2, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_rank, is_urgent) VALUES (105, 'Legal Review', '2024-05-01', '2024-08-01', 1, 1, TRUE);

INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, actual_hours, priority, deadline, created_by) VALUES (1, 101, 'Setup DB', 'Done', 40, 35, 1, '2024-02-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, actual_hours, priority, deadline, created_by) VALUES (2, 101, 'Migrate Data', 'In Progress', 100, 20, 1, '2024-05-01', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, actual_hours, priority, deadline, created_by) VALUES (3, 102, 'Ad Copy', 'Pending', 20, 0, 2, '2024-03-01', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, actual_hours, priority, deadline, created_by) VALUES (4, 103, 'Update Handbook', 'Pending', 60, 0, 3, '2024-04-01', 4);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, actual_hours, priority, deadline, created_by) VALUES (5, 104, 'CRM Sync', 'In Progress', 80, 10, 1, '2024-05-01', 5);