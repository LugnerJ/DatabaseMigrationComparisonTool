DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO migration_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building B', 80000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', '2019-03-22', 1, 88000, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie.brown@company.com', '2021-06-01', 2, 72000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('David', 'Davis', 'david.davis@company.com', '2022-11-10', 3, 65000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Eve', 'Wilson', 'eve.wilson@company.com', '2023-02-14', 4, 70000, 'Marketing Specialist');

INSERT INTO projects (title, start_date, end_date, priority_level) VALUES ('System Overhaul', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (title, start_date, end_date, priority_level) VALUES ('Office Expansion', '2024-03-01', '2024-09-01', 2);
INSERT INTO projects (title, start_date, end_date, priority_level) VALUES ('Market Outreach', '2024-04-01', '2024-10-01', 3);

INSERT INTO project_tasks (project_id, task_description, assigned_to_id, due_date, status) VALUES (1, 'Refactor Database', 1, '2024-05-01', 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_to_id, due_date, status) VALUES (1, 'API Documentation', 2, '2024-06-01', 'Pending');
INSERT INTO project_tasks (project_id, task_description, assigned_to_id, due_date, status) VALUES (2, 'Furniture Procurement', 3, '2024-07-01', 'Pending');

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Developer', 30);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Coordinator', 20);

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-15', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-12-15', 4, 'Very good work');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-12-15', 4, 'Reliable and proactive');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE departments ADD COLUMN creation_reason TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tool_used VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_attended BOOLEAN;