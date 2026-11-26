DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(150),
    resource_type VARCHAR(50),
    acquisition_year INTEGER
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    feedback TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocated) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Smith', 'alice.s@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'Jones', 'bob.j@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 2);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Database Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Cloud Infrastructure', 'Planned', 2);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Mobile App Redesign', 'Completed', 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema Design', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Migration', 80);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Networking Setup', 120);
INSERT INTO department_resources (dept_id, resource_name, resource_type) VALUES (1, 'Server Rack 01', 'Hardware');
INSERT INTO department_resources (dept_id, resource_name, resource_type) VALUES (1, 'Workstation 01', 'Hardware');
INSERT INTO employee_performance (emp_id, review_date, rating, feedback) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_date, rating, feedback) VALUES (2, '2023-12-01', 4, 'Very good work');
INSERT INTO project_assignments (emp_id, project_id, role_description, is_lead) VALUES (1, 1, 'Lead Developer', TRUE);
INSERT INTO project_assignments (emp_id, project_id, role_description, is_lead) VALUES (2, 1, 'Junior Developer', FALSE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_status VARCHAR(10);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN attendance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE department_resources ADD COLUMN maintenance_schedule_date DATE;