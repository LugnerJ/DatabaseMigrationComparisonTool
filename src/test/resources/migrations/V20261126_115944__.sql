DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    description TEXT,
    internal_code CHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    role VARCHAR(50),
    is_full_time BOOLEAN DEFAULT TRUE,
    address VARCHAR(500),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    date_of_birth DATE,
    skill_level INTEGER DEFAULT 1,
    performance_score FLOAT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    objective TEXT,
    methodology VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    tags VARCHAR(500),
    last_review_date DATE,
    completion_percentage FLOAT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    task_category VARCHAR(100),
    dependency_task_id INTEGER,
    created_by VARCHAR(100),
    milestone_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_in_project VARCHAR(100),
    hours_per_week INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    access_level VARCHAR(20),
    approved_by VARCHAR(100),
    review_period_months INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'London', 250000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (101, 'John', 'Doe', 'john@company.com', '2020-01-01', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (102, 'Jane', 'Smith', 'jane@company.com', '2021-05-15', 2);
INSERT INTO projects (project_id, title, start_date, department_id, lead_employee_id) VALUES (1, 'Cloud Migration', '2023-01-01', 1, 101);
INSERT INTO projects (project_id, title, start_date, department_id, lead_employee_id) VALUES (2, 'Summer Sale', '2023-06-01', 2, 102);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1001, 1, 'Analyze Infrastructure', 101);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1002, 2, 'Design Banners', 102);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_in_project) VALUES (1, 101, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_in_project) VALUES (2, 102, 2, 'Lead Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN completion_percentage SET DEFAULT 0.0;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(50);