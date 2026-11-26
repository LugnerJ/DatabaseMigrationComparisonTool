DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    country VARCHAR(100),
    city VARCHAR(100),
    floor_count INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department_id INT,
    location_id INT REFERENCES office_locations(location_id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON employees TO manager_user;

INSERT INTO office_locations (name, country, city, floor_count) VALUES ('HQ North', 'Germany', 'Berlin', 5);
INSERT INTO office_locations (name, country, city, floor_count) VALUES ('HQ South', 'France', 'Paris', 3);
INSERT INTO office_locations (name, country, city, floor_count) VALUES ('Tech Hub', 'Spain', 'Madrid', 2);
INSERT INTO office_locations (name, country, city, floor_count) VALUES ('Sales Office', 'Italy', 'Rome', 1);
INSERT INTO office_locations (name, country, city, floor_count) VALUES ('Support Center', 'Poland', 'Warsaw', 4);

INSERT INTO employees (first_name, last_name, email, salary, location_id) VALUES ('Alice', 'Smith', 'alice@example.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, location_id) VALUES ('Bob', 'Johnson', 'bob@example.com', 82000, 1);
INSERT INTO employees (first_name, last_name, email, salary, location_id) VALUES ('Charlie', 'Brown', 'charlie@example.com', 68000, 2);
INSERT INTO employees (first_name, last_name, email, salary, location_id) VALUES ('David', 'Davis', 'david@example.com', 95000, 3);
INSERT INTO employees (first_name, last_name, email, salary, location_id) VALUES ('Eve', 'Evans', 'eve@example.com', 72000, 3);

INSERT INTO departments (dept_name, manager_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (dept_name, manager_id, budget) VALUES ('Sales', 4, 300000.00);
INSERT INTO departments (dept_name, manager_id, budget) VALUES ('Marketing', 3, 250000.00);
INSERT INTO departments (dept_name, manager_id, budget) VALUES ('Human Resources', 5, 150000.00);
INSERT INTO departments (dept_name, manager_id, budget) VALUES ('Finance', 2, 400000.00);

INSERT INTO projects (project_name, dept_id, start_date, priority, description) VALUES ('Cloud Migration', 1, '2023-01-01', 1, 'Migrating core services to AWS');
INSERT INTO projects (project_name, dept_id, start_date, priority, description) VALUES ('Q4 Sales Drive', 2, '2023-10-01', 2, 'Focus on European market expansion');
INSERT INTO projects (project_name, dept_id, start_date, priority, description) VALUES ('Internal Portal', 1, '2023-05-01', 3, 'Improving employee engagement');
INSERT INTO projects (project_name, dept_id, start_date, priority, description) VALUES ('Brand Refresh', 3, '2023-02-15', 2, 'New corporate identity implementation');
INSERT INTO projects (project_name, dept_id, start_date, priority, description) VALUES ('Salary Audit', 5, '2023-11-01', 1, 'Annual compensation review');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Inventory API', 1, '2023-12-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Load Balancer', 2, '2023-12-15', 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Lead Generation', 4, '2023-12-20', 120);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (3, 'Auth Module', 1, '2023-12-30', 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (4, 'Logo Design', 3, '2024-01-10', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(10);