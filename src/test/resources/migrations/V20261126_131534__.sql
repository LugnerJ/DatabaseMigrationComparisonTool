DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT ON projects TO lead_developer;
GRANT SELECT, UPDATE ON tasks TO lead_developer;
GRANT SELECT ON project_assignments TO lead_developer;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Human Resources', 'Building C', 100000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Finance', 'Building E', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 85000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 1, 92000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (103, 'Alice', 'Johnson', 'alice.j@company.com', '2019-11-05', 2, 70000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (104, 'Bob', 'Brown', 'bob.b@company.com', '2022-06-12', 3, 65000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (105, 'Charlie', 'Davis', 'charlie.d@company.com', '2023-01-10', 4, 75000, 'Active');

INSERT INTO projects (project_id, title, description, start_date, end_date, department_id) VALUES (501, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-02-01', '2023-12-31', 1);
INSERT INTO projects (project_id, title, description, start_date, end_date, department_id) VALUES (502, 'Web Portal Redesign', 'Update company website', '2023-04-15', '2023-09-30', 2);
INSERT INTO projects (project_id, title, description, start_date, end_date, department_id) VALUES (503, 'New Hire Onboarding', 'Streamline HR workflows', '2023-05-01', '2023-08-31', 3);

INSERT INTO tasks (task_id, project_id, title, priority, is_completed, estimated_hours) VALUES (1001, 501, 'Audit legacy systems', 1, FALSE, 40);
INSERT INTO tasks (task_id, project_id, title, priority, is_completed, estimated_hours) VALUES (1002, 501, 'Provision VPC', 1, FALSE, 20);
INSERT INTO tasks (task_id, project_id, title, priority, is_completed, estimated_hours) VALUES (1003, 502, 'Wireframe design', 2, TRUE, 15);
INSERT INTO tasks (task_id, project_id, title, priority, is_completed, estimated_hours) VALUES (1004, 502, 'Backend API setup', 1, FALSE, 50);
INSERT INTO tasks (task_id, project_id, title, priority, is_completed, estimated_hours) VALUES (1005, 503, 'Employee handbook update', 3, FALSE, 10);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (1, 101, 501, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (2, 102, 501, 'Senior Dev');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (3, 103, 502, 'Project Lead');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (4, 104, 503, 'HR Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;

ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);

ALTER TABLE tasks ADD COLUMN assigned_by INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;