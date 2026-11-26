DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER DEFAULT 1,
    performance_score FLOAT DEFAULT 0.0
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'PLANNING'
);
CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    phase_name VARCHAR(100) NOT NULL,
    sequence_order INTEGER NOT NULL,
    expected_duration_days INTEGER
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_hours NUMERIC(10, 2),
    assignment_role VARCHAR(100)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO roles (role_name, access_level) VALUES ('Administrator', 10), ('Manager', 5), ('Staff', 1);
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 1);
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 2);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('Database Migration', CURRENT_DATE, 1);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (1, 'Analysis', 1, 10);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (1, 'Development', 2, 30);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (1, 'Testing', 3, 15);
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (2, 'Setup development environment', CURRENT_DATE + INTERVAL '5 days');
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (2, 'Write database schema', CURRENT_DATE + INTERVAL '10 days');
INSERT INTO project_assignments (proj_id, emp_id, assigned_hours, assignment_role) VALUES (1, 2, 160.00, 'Lead Developer');
INSERT INTO roles (role_name, access_level) VALUES ('Intern', 0);
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Support', 100000.00, 'Building C');
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 3);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('API Optimization', CURRENT_DATE, 1);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (2, 'Refactoring', 1, 20);
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (1, 'Review PRs', CURRENT_DATE + INTERVAL '2 days');
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (1, 'Update docs', CURRENT_DATE + INTERVAL '7 days');
INSERT INTO project_assignments (proj_id, emp_id, assigned_hours, assignment_role) VALUES (2, 1, 40.00, 'Manager');
INSERT INTO roles (role_name, access_level) VALUES ('Analyst', 3);
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Research', 300000.00, 'Building D');
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Dana', 'White', 'dana@company.com', 1, 4);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('Cloud Infra', CURRENT_DATE, 1);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (3, 'Architecture', 1, 5);
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (3, 'Log tickets', CURRENT_DATE + INTERVAL '1 day');
INSERT INTO project_assignments (proj_id, emp_id, assigned_hours, assignment_role) VALUES (3, 3, 80.00, 'Support Lead');
INSERT INTO roles (role_name, access_level) VALUES ('Contractor', 2);
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('HR', 150000.00, 'Building E');
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Eve', 'Adams', 'eve@company.com', 2, 4);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('Security Audit', CURRENT_DATE, 2);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (3, 'Compliance', 2, 10);
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (3, 'Email users', CURRENT_DATE + INTERVAL '3 days');
INSERT INTO project_assignments (proj_id, emp_id, assigned_hours, assignment_role) VALUES (3, 1, 20.00, 'Auditor');
INSERT INTO roles (role_name, access_level) VALUES ('Consultant', 4);
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Legal', 200000.00, 'Building F');
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Frank', 'Castle', 'frank@company.com', 1, 2);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('Product Launch', CURRENT_DATE, 2);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (2, 'Deployment', 2, 5);
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (1, 'Meeting prep', CURRENT_DATE + INTERVAL '1 day');
INSERT INTO project_assignments (proj_id, emp_id, assigned_hours, assignment_role) VALUES (1, 3, 10.00, 'Intern');
INSERT INTO roles (role_name, access_level) VALUES ('Guest', 0);
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Internship', 50000.00, 'Building A');
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Grace', 'Hopper', 'grace@company.com', 1, 1);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('Legacy Code', CURRENT_DATE, 1);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (1, 'Cleanup', 4, 20);
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (2, 'Refactor main', CURRENT_DATE + INTERVAL '10 days');
INSERT INTO project_assignments (proj_id, emp_id, assigned_hours, assignment_role) VALUES (2, 2, 50.00, 'Developer');
INSERT INTO roles (role_name, access_level) VALUES ('Director', 9);
INSERT INTO departments (dept_name, budget_allocation, office_location) VALUES ('Executive', 1000000.00, 'Penthouse');
INSERT INTO employees (first_name, last_name, email, dept_id, role_id) VALUES ('Hank', 'Pym', 'hank@company.com', 1, 2);
INSERT INTO projects (proj_name, start_date, manager_id) VALUES ('Research Labs', CURRENT_DATE, 2);
INSERT INTO project_phases (proj_id, phase_name, sequence_order, expected_duration_days) VALUES (3, 'Testing', 3, 30);
INSERT INTO employee_tasks (emp_id, task_description, due_date) VALUES (1, 'Set strategy', CURRENT_DATE + INTERVAL '30 days');
INSERT INTO project_assignments (proj_id, emp_id, assigned_hours, assignment_role) VALUES (1, 1, 100.00, 'Manager');