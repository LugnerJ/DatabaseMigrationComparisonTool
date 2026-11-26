DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    start_date DATE
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN sign_off_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 5000000, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 2000000, 'Building B', 'MKT-002');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 1000000, 'Building C', 'HR-003');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 3000000, 'Building A', 'SAL-004');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Legal', 1500000, 'Building D', 'LEG-005');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 'Lead Engineer', 120000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 'Junior Engineer', 80000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-20', 'Marketing Lead', 95000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2018-05-12', 'HR Manager', 90000);
INSERT INTO projects (dept_id, name, status, priority, progress_percentage) VALUES (1, 'Data Migration', 'In Progress', 1, 45);
INSERT INTO projects (dept_id, name, status, priority, progress_percentage) VALUES (2, 'Ad Campaign', 'Planning', 2, 10);
INSERT INTO project_milestones (project_id, title, due_date, complexity_level) VALUES (1, 'Schema Design', '2024-06-01', 'High');
INSERT INTO project_milestones (project_id, title, due_date, complexity_level) VALUES (1, 'Data Import', '2024-07-01', 'Medium');
INSERT INTO project_tasks (milestone_id, title, estimated_hours, priority_rank) VALUES (1, 'Define Tables', 40, 1);
INSERT INTO project_tasks (milestone_id, title, estimated_hours, priority_rank) VALUES (1, 'Setup Indexes', 20, 2);
INSERT INTO project_tasks (milestone_id, title, estimated_hours, priority_rank) VALUES (2, 'Load Batch 1', 16, 1);
INSERT INTO project_assignments (project_id, emp_id, role, utilization_rate) VALUES (1, 1, 'Architect', 100);
INSERT INTO project_assignments (project_id, emp_id, role, utilization_rate) VALUES (1, 2, 'Developer', 80);
INSERT INTO project_assignments (project_id, emp_id, role, utilization_rate) VALUES (2, 3, 'Strategist', 50);