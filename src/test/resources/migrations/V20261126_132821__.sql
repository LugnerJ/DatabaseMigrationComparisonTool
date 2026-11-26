DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(50)
);
CREATE TABLE project_details (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    client_name VARCHAR(150),
    contract_value INTEGER,
    project_status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    description TEXT,
    internal_ref_code VARCHAR(50)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(id),
    milestone_name VARCHAR(150),
    due_date DATE,
    completion_percentage INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    reviewer_name VARCHAR(100),
    review_date TIMESTAMP
);
CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_description TEXT,
    assigned_date DATE,
    deadline DATE,
    hours_estimated INTEGER,
    task_priority VARCHAR(20),
    task_status VARCHAR(20),
    reviewer_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER,
    access_level VARCHAR(20),
    department_ref VARCHAR(10)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
INSERT INTO departments (dept_name, dept_code, office_location, budget, head_of_department) VALUES ('Engineering', 'ENG', 'Building A', 500000, 'Alice Smith');
INSERT INTO departments (dept_name, dept_code, office_location, budget, head_of_department) VALUES ('Marketing', 'MKT', 'Building B', 250000, 'Bob Johnson');
INSERT INTO departments (dept_name, dept_code, office_location, budget, head_of_department) VALUES ('Human Resources', 'HR', 'Building C', 150000, 'Charlie Davis');
INSERT INTO departments (dept_name, dept_code, office_location, budget, head_of_department) VALUES ('Finance', 'FIN', 'Building D', 300000, 'Diana Prince');
INSERT INTO departments (dept_name, dept_code, office_location, budget, head_of_department) VALUES ('Operations', 'OPS', 'Building E', 400000, 'Edward Norton');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 95000, 'Lead Architect');
INSERT INTO project_details (project_name, start_date, end_date, priority_level, client_name, contract_value, project_status, manager_id) VALUES ('Phoenix', '2023-01-01', '2023-12-31', 1, 'TechCorp', 1000000, 'Active', 1);
INSERT INTO project_details (project_name, start_date, end_date, priority_level, client_name, contract_value, project_status, manager_id) VALUES ('Horizon', '2023-06-01', '2024-06-01', 2, 'GlobalInc', 500000, 'Active', 2);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completion_percentage, is_completed) VALUES (1, 'Requirements Gathering', '2023-02-01', 100, TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completion_percentage, is_completed) VALUES (1, 'System Design', '2023-04-01', 80, FALSE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completion_percentage, is_completed) VALUES (2, 'Initial Research', '2023-07-01', 50, FALSE);
INSERT INTO employee_tasks (employee_id, task_description, assigned_date, deadline, hours_estimated, task_priority, task_status) VALUES (1, 'API Development', '2023-01-10', '2023-03-01', 120, 'High', 'In Progress');
INSERT INTO employee_tasks (employee_id, task_description, assigned_date, deadline, hours_estimated, task_priority, task_status) VALUES (2, 'Database Schema', '2023-01-10', '2023-02-15', 80, 'High', 'Completed');
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocation_percentage, access_level) VALUES (1, 1, 'Backend Developer', 100, 'ReadWrite');
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocation_percentage, access_level) VALUES (1, 2, 'Team Lead', 50, 'Admin');
INSERT INTO project_assignments (project_id, employee_id, role_assigned, allocation_percentage, access_level) VALUES (2, 2, 'Project Manager', 50, 'Admin');