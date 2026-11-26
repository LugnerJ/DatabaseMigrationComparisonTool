DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS data_entry_clerk;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    last_inventory_check DATE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_type VARCHAR(50)
);
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON department_resources TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON projects TO data_entry_clerk;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO data_entry_clerk;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_entry_clerk;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN manufacturer VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN depreciation_rate FLOAT;
ALTER TABLE department_resources ADD COLUMN current_value INTEGER;
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE employee_performance ADD COLUMN goal_setting_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN development_plan_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN signature_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN billable_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (name, location, budget_code) VALUES ('Human Resources', 'Building B', 'HR-002');
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building C', 'MKT-003');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Brown', 'abrown@corp.com', '2019-11-05', 2);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Website Redesign', 'Planning', 2);
INSERT INTO project_tasks (project_id, task_description, complexity_score) VALUES (1, 'Setup Database', 5);
INSERT INTO project_tasks (project_id, task_description, complexity_score) VALUES (1, 'Configure Networking', 3);
INSERT INTO project_tasks (project_id, task_description, complexity_score) VALUES (2, 'Design Mockups', 4);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Workstation Laptop', 50);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Server Rack', 2);
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (1, '2023-01-01', 5);
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (2, '2023-01-01', 4);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (2, 1, 20);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (2, 2, 20);