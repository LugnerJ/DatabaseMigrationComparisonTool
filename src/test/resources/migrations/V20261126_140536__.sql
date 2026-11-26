DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 95000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 98000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-05', 75000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'Bob', 'Johnson', 'bob.johnson@company.com', '2022-07-19', 82000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@company.com', '2020-09-12', 88000, 'Active');

INSERT INTO projects (name, start_date, end_date, priority) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (name, start_date, end_date, priority) VALUES ('Beta', '2023-02-01', '2024-02-01', 2);
INSERT INTO projects (name, start_date, end_date, priority) VALUES ('Gamma', '2023-03-01', '2023-09-01', 3);
INSERT INTO projects (name, start_date, end_date, priority) VALUES ('Delta', '2023-04-01', '2024-04-01', 1);
INSERT INTO projects (name, start_date, end_date, priority) VALUES ('Epsilon', '2023-05-01', '2023-11-01', 2);

INSERT INTO project_tasks (project_id, description, assigned_to, due_date) VALUES (1, 'Initial Setup', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, description, assigned_to, due_date) VALUES (1, 'Database Schema', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, description, assigned_to, due_date) VALUES (2, 'Market Research', 4, '2023-04-01');
INSERT INTO project_tasks (project_id, description, assigned_to, due_date) VALUES (3, 'Budget Analysis', 5, '2023-05-01');
INSERT INTO project_tasks (project_id, description, assigned_to, due_date) VALUES (5, 'HR Policy Review', 3, '2023-06-01');

INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-01-01', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-01-01', 4, 'Very good work');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2023-01-01', 5, 'Exceptional dedication');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (4, '2023-01-01', 3, 'Steady progress');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (5, '2023-01-01', 4, 'Reliable contributor');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE department_resources ADD COLUMN condition_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN projected_hours_required INTEGER;
ALTER TABLE department_resources ADD COLUMN location_room VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN last_serviced_date DATE;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN risks TEXT;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE department_resources ADD COLUMN model_number VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);