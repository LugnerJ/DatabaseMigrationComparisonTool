DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2),
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON department_assignments TO data_analyst;

INSERT INTO departments (department_name, location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_name, location, budget_allocation) VALUES ('Finance', 'Building C', 300000.00);
INSERT INTO departments (department_name, location, budget_allocation) VALUES ('Marketing', 'Building D', 250000.00);
INSERT INTO departments (department_name, location, budget_allocation) VALUES ('Sales', 'Building E', 400000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'David', 'Davis', 'david@company.com', 65000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Eve', 'White', 'eve@company.com', 110000.00);

INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 5);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Cloud Transition', '2023-06-01', '2024-06-01', 4);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('UI Overhaul', '2023-09-01', '2023-11-01', 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Data Mapping', 2, 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'API Integration', 3, 120);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Wireframe Creation', 4, 20);

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(200);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE employees RENAME COLUMN is_active TO status_active;
ALTER TABLE projects RENAME COLUMN priority_level TO impact_score;
ALTER TABLE departments RENAME COLUMN budget_allocation TO total_budget;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO time_budget;
ALTER TABLE project_members RENAME COLUMN role_description TO "current_role";
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN weekly_hours_capacity INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN project_access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_available INTEGER DEFAULT 20