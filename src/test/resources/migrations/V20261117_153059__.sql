DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    role_id INT REFERENCES roles(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    hours_allocated INT,
    assigned_date DATE
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    review_date DATE,
    score INT,
    comments TEXT
);
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_user;
GRANT SELECT, INSERT ON employee_performance TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Austin');
INSERT INTO roles (role_name, access_level) VALUES ('Manager', 10);
INSERT INTO roles (role_name, access_level) VALUES ('Developer', 5);
INSERT INTO roles (role_name, access_level) VALUES ('Analyst', 5);
INSERT INTO roles (role_name, access_level) VALUES ('Intern', 1);
INSERT INTO roles (role_name, access_level) VALUES ('Support', 3);
INSERT INTO employees (first_name, last_name, email, department_id, role_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 1);
INSERT INTO employees (first_name, last_name, email, department_id, role_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 2);
INSERT INTO employees (first_name, last_name, email, department_id, role_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 3);
INSERT INTO employees (first_name, last_name, email, department_id, role_id) VALUES ('David', 'Wilson', 'david@company.com', 3, 4);
INSERT INTO employees (first_name, last_name, email, department_id, role_id) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 2);
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Beta Migration', '2023-06-01', '2024-06-01', 2);
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Gamma UI', '2023-08-01', '2023-11-01', 3);
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Delta API', '2023-09-01', '2024-01-01', 1);
INSERT INTO projects (title, start_date, end_date, priority) VALUES ('Epsilon Cloud', '2023-10-01', '2024-10-01', 2);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, assigned_date) VALUES (1, 1, 40, '2023-01-05');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, assigned_date) VALUES (2, 1, 30, '2023-01-06');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, assigned_date) VALUES (3, 2, 20, '2023-06-05');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, assigned_date) VALUES (4, 3, 10, '2023-08-10');
INSERT INTO project_assignments (employee_id, project_id, hours_allocated, assigned_date) VALUES (5, 4, 15, '2023-09-15');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (1, '2023-12-01', 95, 'Excellent leadership.');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (2, '2023-12-01', 88, 'Good technical skills.');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (3, '2023-12-01', 92, 'Strong analytical output.');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (4, '2023-12-01', 75, 'Consistent work.');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (5, '2023-12-01', 85, 'Improving rapidly.');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary_grade INT;
ALTER TABLE employees ADD COLUMN home_office BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE roles ADD COLUMN is_management BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN department_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN security_clearance_level INT;
ALTER TABLE roles ADD COLUMN requires_certification BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_update TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_logged INT;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INT;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_achievement_percentage INT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_score INT;