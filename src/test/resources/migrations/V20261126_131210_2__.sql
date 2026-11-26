DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_code CHAR(5)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id),
    client_name VARCHAR(255),
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    priority INTEGER,
    is_completed BOOLEAN,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT, UPDATE ON tasks TO editor_user;
GRANT SELECT ON projects TO editor_user;
GRANT SELECT ON employees TO editor_user;

INSERT INTO departments (department_id, department_name, location, budget, established_date, department_code) VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'ENG01');
INSERT INTO departments (department_id, department_name, location, budget, established_date, department_code) VALUES (2, 'Marketing', 'Building B', 200000.00, '2020-05-15', 'MKT01');
INSERT INTO departments (department_id, department_name, location, budget, established_date, department_code) VALUES (3, 'Human Resources', 'Building C', 100000.00, '2021-02-10', 'HR001');
INSERT INTO departments (department_id, department_name, location, budget, established_date, department_code) VALUES (4, 'Sales', 'Building D', 300000.00, '2021-08-20', 'SAL01');
INSERT INTO departments (department_id, department_name, location, budget, established_date, department_code) VALUES (5, 'Research', 'Building E', 600000.00, '2019-11-12', 'RES01');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_rating, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-02-01', 85000, 1, TRUE, 5, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_rating, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2020-03-15', 92000, 1, TRUE, 4, 'Tech Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_rating, job_title) VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', '2021-06-01', 70000, 2, TRUE, 3, 'Analyst');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_rating, job_title) VALUES (104, 'Alice', 'White', 'alice.white@corp.com', '2021-09-10', 65000, 3, TRUE, 5, 'HR Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, performance_rating, job_title) VALUES (105, 'Charlie', 'Black', 'charlie.black@corp.com', '2022-01-05', 75000, 4, TRUE, 4, 'Sales Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, priority_level, status, manager_id, client_name, description) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 100000, 1, 'In Progress', 102, 'Global Corp', 'Migrate legacy data');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, priority_level, status, manager_id, client_name, description) VALUES (2, 'Brand Overhaul', '2023-02-01', '2023-06-01', 50000, 2, 'Completed', 103, 'Local Biz', 'Rebranding campaign');

INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, priority, is_completed, estimated_hours, actual_hours, notes) VALUES (1, 1, 'Analyze Schema', 101, '2023-02-15 17:00:00', 1, FALSE, 40, 35, 'Initial analysis done');
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, priority, is_completed, estimated_hours, actual_hours, notes) VALUES (2, 1, 'Write Queries', 102, '2023-03-01 17:00:00', 1, FALSE, 80, 0, 'In progress');
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, priority, is_completed, estimated_hours, actual_hours, notes) VALUES (3, 2, 'Logo Design', 103, '2023-03-15 17:00:00', 2, TRUE, 20, 22, 'Approved');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assigned_at, is_lead) VALUES (1, 1, 101, 'Developer', CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assigned_at, is_lead) VALUES (2, 1, 102, 'Manager', CURRENT_TIMESTAMP, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assigned_at, is_lead) VALUES (3, 2, 103, 'Analyst', CURRENT_TIMESTAMP, TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);

ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN resource_cost NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tech_stack_used VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;