DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks, project_assignments TO developer_user;
GRANT SELECT ON departments, employees, projects TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Product', 400000.00, 'Seattle');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 75000, 'Marketer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-05-05', 70000, 'Recruiter');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 'Edward', 'Norton', 'edward@company.com', '2023-01-10', 90000, 'Product Manager');

INSERT INTO projects (department_id, title, start_date, end_date, status) VALUES (1, 'Alpha Engine', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (department_id, title, start_date, end_date, status) VALUES (2, 'Campaign X', '2023-02-01', '2023-06-01', 'Completed');
INSERT INTO projects (department_id, title, start_date, end_date, status) VALUES (5, 'Web Portal', '2023-06-01', '2024-06-01', 'Planning');

INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 1, 'Database Schema', 'Design the new database schema', 1, '2023-03-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'API Implementation', 'Build REST API endpoints', 2, '2023-04-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (3, 5, 'Wireframes', 'Create UI/UX wireframes', 1, '2023-07-01');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Member');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN reference_url TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN contribution_percent INTEGER;
ALTER TABLE departments ADD COLUMN tier INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN budget_approval_date DATE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_of_involvement DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN modified_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(20);