DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_lead_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50),
    due_date DATE
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(100),
    quantity INTEGER,
    maintenance_date DATE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    role_description TEXT
);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (full_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (full_name, email, hire_date, dept_id, salary, job_title) VALUES ('Bob Jones', 'bob@company.com', '2021-03-22', 2, 75000, 'Marketing Specialist');
INSERT INTO projects (project_name, start_date, end_date, priority_level, project_lead_id) VALUES ('Core Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status, due_date) VALUES (1, 'Database Schema Design', 40, 'Completed', '2023-02-01');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status, due_date) VALUES (1, 'API Development', 120, 'In Progress', '2023-06-01');
INSERT INTO department_resources (dept_id, resource_type, quantity, maintenance_date) VALUES (1, 'Server Rack', 5, '2023-01-10');
INSERT INTO department_resources (dept_id, resource_type, quantity, maintenance_date) VALUES (2, 'Design Software', 10, '2023-02-15');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (1, '2023-01-01', 5, 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (2, '2023-01-01', 4, 'Good team player');
INSERT INTO project_assignments (project_id, emp_id, assignment_date, role_description) VALUES (1, 1, '2023-01-01', 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, assignment_date, role_description) VALUES (1, 2, '2023-01-05', 'Resource Coordination');
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN reviewer_name VARCHAR(255);