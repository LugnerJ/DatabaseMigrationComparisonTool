DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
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
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating SMALLINT,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority SMALLINT,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_level SMALLINT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 3000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Boston', 4000000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-15', 1, 85000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-06-01', 2, 75000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Diana', 'Evans', 'diana@company.com', '2022-02-20', 2, 80000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Edward', 'Wilson', 'edward@company.com', '2018-11-12', 3, 90000, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Fiona', 'Moore', 'fiona@company.com', '2023-05-05', 3, 70000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('George', 'Taylor', 'george@company.com', '2020-08-14', 4, 95000, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Hannah', 'Anderson', 'hannah@company.com', '2021-09-30', 4, 85000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Ian', 'Thomas', 'ian@company.com', '2017-04-12', 5, 110000, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, performance_rating) VALUES ('Jane', 'White', 'jane@company.com', '2022-07-22', 5, 95000, 4);

INSERT INTO projects (title, start_date, end_date, department_id, status, priority, description) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress', 1, 'Migrating on-prem servers to AWS');
INSERT INTO projects (title, start_date, end_date, department_id, status, priority, description) VALUES ('Q3 Marketing Campaign', '2024-07-01', '2024-09-30', 2, 'Planned', 2, 'Social media and ad strategy');
INSERT INTO projects (title, start_date, end_date, department_id, status, priority, description) VALUES ('HR Portal Redesign', '2024-03-01', '2024-06-30', 3, 'Completed', 3, 'Improving UI/UX for employees');
INSERT INTO projects (title, start_date, end_date, department_id, status, priority, description) VALUES ('Sales Automation', '2024-05-01', '2024-12-31', 4, 'In Progress', 1, 'Implementing CRM triggers');
INSERT INTO projects (title, start_date, end_date, department_id, status, priority, description) VALUES ('Audit Compliance', '2024-01-01', '2024-06-01', 5, 'Completed', 2, 'Annual fiscal audit prep');

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (1, 'Refactor DB schema', 1, '2024-03-01', 40, 5);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (1, 'Setup CI/CD', 2, '2024-04-01', 20, 3);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (2, 'Design graphics', 3, '2024-07-15', 15, 2);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (2, 'Copywriting', 4, '2024-07-20', 10, 1);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (3, 'Wireframe', 5, '2024-03-15', 20, 3);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (3, 'User testing', 6, '2024-04-15', 30, 4);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (4, 'Lead scoring logic', 7, '2024-06-01', 50, 5);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (4, 'Integrate APIs', 8, '2024-06-15', 60, 5);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (5, 'Prepare tax docs', 9, '2024-02-01', 100, 5);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours, complexity_level) VALUES (5, 'Review expenses', 10, '2024-02-15', 40, 3);

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'DevOps Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (3, 2, 'Designer');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (4, 2, 'Copywriter');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (5, 3, 'HR Consultant');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (6, 3, 'QA Tester');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (7, 4, 'Sales Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (8, 4, 'Sales Analyst');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (9, 5, 'Finance Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (10, 5, 'Financial Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);