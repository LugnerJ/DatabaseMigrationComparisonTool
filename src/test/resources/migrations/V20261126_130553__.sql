DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline DATE
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob.jones@corp.com', 92000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@corp.com', 70000.00);
INSERT INTO projects (name, start_date, end_date, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (name, start_date, end_date, manager_id) VALUES ('Beta', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (1, 'Setup DB', 'Initialize base database', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (1, 'API Design', 'Define endpoints', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, title, description, priority, deadline) VALUES (2, 'Campaign Launch', 'Start ads', 1, '2023-07-01');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-01-15', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-01-15', 4, 'Very good');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Project Manager');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN vaccination_status BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN university_degree VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote_work BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_mentor BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN potential_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN development_plan TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN goal_achievement_pct NUMERIC(5,2);
ALTER TABLE employee_performance ADD COLUMN is_promotion_eligible BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN coaching_needed BOOLEAN;