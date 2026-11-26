DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    latitude NUMERIC(9, 6),
    longitude NUMERIC(9, 6),
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    department_id INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES employees(employee_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_employee_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    office_location_id INTEGER REFERENCES office_locations(location_id),
    foundation_date DATE,
    department_code VARCHAR(10) UNIQUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    complexity_score INTEGER,
    task_notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON office_locations TO manager_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;

INSERT INTO office_locations (city, country, postal_code, latitude, longitude) VALUES ('Berlin', 'Germany', '10115', 52.5200, 13.4050);
INSERT INTO office_locations (city, country, postal_code, latitude, longitude) VALUES ('Paris', 'France', '75001', 48.8566, 2.3522);
INSERT INTO office_locations (city, country, postal_code, latitude, longitude) VALUES ('London', 'UK', 'EC1A', 51.5074, -0.1278);
INSERT INTO office_locations (city, country, postal_code, latitude, longitude) VALUES ('Madrid', 'Spain', '28001', 40.4168, -3.7038);
INSERT INTO office_locations (city, country, postal_code, latitude, longitude) VALUES ('Rome', 'Italy', '00118', 41.9028, 12.4964);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 85000.00, 'Manager');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob.jones@example.com', '2021-03-22', 65000.00, 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', '2022-07-10', 72000.00, 'Analyst');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('David', 'Davis', 'david.davis@example.com', '2019-11-05', 95000.00, 'Architect');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Eve', 'Evans', 'eve.evans@example.com', '2023-02-14', 55000.00, 'Intern');

INSERT INTO departments (dept_name, budget, department_code) VALUES ('Engineering', 500000.00, 'ENG');
INSERT INTO departments (dept_name, budget, department_code) VALUES ('Data Science', 300000.00, 'DS');
INSERT INTO departments (dept_name, budget, department_code) VALUES ('Marketing', 200000.00, 'MKT');
INSERT INTO departments (dept_name, budget, department_code) VALUES ('Human Resources', 150000.00, 'HR');
INSERT INTO departments (dept_name, budget, department_code) VALUES ('Operations', 400000.00, 'OPS');

INSERT INTO projects (project_name, start_date, budget_allocated, status, priority_level) VALUES ('Cloud Migration', '2023-01-01', 120000.00, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, budget_allocated, status, priority_level) VALUES ('Data Warehouse', '2023-03-01', 80000.00, 'Planning', 2);
INSERT INTO projects (project_name, start_date, budget_allocated, status, priority_level) VALUES ('Market Research', '2023-05-01', 40000.00, 'Completed', 3);
INSERT INTO projects (project_name, start_date, budget_allocated, status, priority_level) VALUES ('Internal Audit', '2023-06-01', 25000.00, 'In Progress', 2);
INSERT INTO projects (project_name, start_date, budget_allocated, status, priority_level) VALUES ('New Office Setup', '2023-08-01', 200000.00, 'Planning', 1);

INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_score) VALUES (1, 'Requirement Analysis', '2023-02-01', 40.00, 5);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_score) VALUES (1, 'Architecture Design', '2023-03-01', 80.00, 8);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_score) VALUES (2, 'Schema Modeling', '2023-04-01', 30.00, 7);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_score) VALUES (3, 'Surveys', '2023-06-01', 20.00, 3);
INSERT INTO project_tasks (project_id, task_name, due_date, estimated_hours, complexity_score) VALUES (5, 'Lease Signing', '2023-09-01', 10.00, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN capacity INTEGER DEFAULT 50;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'MEDIUM';