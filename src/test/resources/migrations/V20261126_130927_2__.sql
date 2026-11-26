DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    evaluation_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2019-03-22', 92000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (3, 'Alice', 'Brown', 'abrown@corp.com', '2021-06-10', 60000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 200000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_allocated) VALUES (102, 'Internal Portal', '2023-05-01', '2024-05-01', 'Planning', 2, 50000.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (5001, 101, 'Setup Load Balancers', 1, '2023-06-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (5002, 101, 'Database Schema Tuning', 2, '2023-07-01');
INSERT INTO employee_performance (performance_id, employee_id, evaluation_date, rating, comments) VALUES (9001, 1, '2023-12-01', 5, 'Excellent contributions to the cloud team.');
INSERT INTO employee_performance (performance_id, employee_id, evaluation_date, rating, comments) VALUES (9002, 2, '2023-12-01', 4, 'Very strong database skills.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (1001, 101, 1, 'Lead Architect', 800);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (1002, 101, 2, 'Database Administrator', 600);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hours_allocated) VALUES (1003, 102, 3, 'HR Consultant', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;