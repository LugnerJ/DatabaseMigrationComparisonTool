DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE department_employees (
    mapping_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(5, 1)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_worked NUMERIC(5, 1) DEFAULT 0.0
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', 68000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 82000.00);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO department_employees (department_id, employee_id) VALUES (1, 1);
INSERT INTO department_employees (department_id, employee_id) VALUES (1, 2);
INSERT INTO department_employees (department_id, employee_id) VALUES (2, 3);
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Database Migration', 'Migration of legacy systems', '2024-01-01', 100000.00, 'active');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Cloud Infrastructure', 'Setup of cloud servers', '2024-02-01', 250000.00, 'planned');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 40.0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Import', 2, 80.0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Networking', 1, 60.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (1, 1, 35.5);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (2, 2, 70.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (3, 3, 50.0);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('David', 'Wilson', 'david.wilson@example.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Brown', 'eve.brown@example.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Miller', 'frank.miller@example.com', 88000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Wilson', 'grace.wilson@example.com', 79000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hank', 'Moore', 'hank.moore@example.com', 72000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Ivy', 'Taylor', 'ivy.taylor@example.com', 65000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jack', 'Anderson', 'jack.anderson@example.com', 99000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Kelly', 'Thomas', 'kelly.thomas@example.com', 55000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Liam', 'Jackson', 'liam.jackson@example.com', 62000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Mia', 'White', 'mia.white@example.com', 71000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Noah', 'Harris', 'noah.harris@example.com', 68000.00);
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('AI Research', 'Internal AI project', '2024-03-01', 500000.00, 'active');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Mobile App', 'Customer portal mobile app', '2024-04-01', 300000.00, 'active');
INSERT INTO projects (title, description, start_date, budget, status) VALUES ('Security Audit', 'Penetration testing', '2024-05-01', 50000.00, 'planned');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Model Training', 1, 200.0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Data Cleaning', 2, 100.0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Frontend UI', 1, 150.0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Backend API', 1, 150.0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Code Review', 1, 20.0);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Penetration Testing', 2, 30.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (4, 4, 120.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (5, 5, 80.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (6, 6, 140.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (7, 7, 110.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (8, 8, 15.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (9, 9, 25.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (1, 10, 30.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (2, 11, 40.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (3, 4, 50.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (4, 5, 20.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (5, 6, 10.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (6, 7, 30.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (7, 8, 40.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (8, 9, 5.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (9, 10, 5.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (1, 11, 10.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (2, 4, 20.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (3, 5, 30.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (4, 6, 40.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (5, 7, 5.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (6, 8, 10.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (7, 9, 20.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (8, 10, 10.0);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (9, 11, 10.0);
INSERT INTO department_employees (department_id, employee_id) VALUES (1, 4);
INSERT INTO department_employees (department_id, employee_id) VALUES (1, 5);
INSERT INTO department_employees (department_id, employee_id) VALUES (1, 6);
INSERT INTO department_employees (department_id, employee_id) VALUES (1, 7);
INSERT INTO department_employees (department_id, employee_id) VALUES (2, 8);
INSERT INTO department_employees (department_id, employee_id) VALUES (2, 9);
INSERT INTO department_employees (department_id, employee_id) VALUES (2, 10);
INSERT INTO department_employees (department_id, employee_id) VALUES (2, 11);
ALTER TABLE projects ADD COLUMN priority_value INTEGER;
ALTER TABLE projects ALTER COLUMN priority_value SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'DEPT-000';
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0.0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN hours_worked SET DEFAULT 0.0;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE departments ALTER COLUMN department_id SET DEFAULT nextval('departments_department_id_seq');
ALTER TABLE employees ALTER COLUMN employee_id SET DEFAULT nextval('employees_employee_id_seq');
ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq');
ALTER TABLE project_tasks ALTER COLUMN task_id SET DEFAULT nextval('project_tasks_task_id_seq');
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');
ALTER TABLE department_employees ALTER COLUMN mapping_id SET DEFAULT nextval('department_employees_mapping_id_seq')