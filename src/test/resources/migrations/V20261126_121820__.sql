DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_date DATE
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'San Francisco');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2022-06-01', 2, 75000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Migration Project', '2024-01-01', '2024-12-31', 'Active');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'Design Schema', 'Design the new database structure', 1, '2024-02-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'Implement Migrations', 'Write SQL scripts for schema transition', 1, '2024-03-01');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance on infrastructure tasks.');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Very helpful during recruitment phases.');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_date) VALUES (1, 1, 'Lead Architect', '2024-01-02');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN goals_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Seattle');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-03-10', 3, 90000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'White', 'bob.white@example.com', '2020-05-20', 4, 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@example.com', '2019-11-12', 5, 88000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Transition', '2024-05-01', '2025-05-01', 'Planned');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Marketing Campaign', '2024-04-01', '2024-09-01', 'In Progress');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (2, 'Setup AWS', 'Configure cloud instances', 2, '2024-06-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (3, 'Ad Spend Analysis', 'Analyze marketing budget effectiveness', 3, '2024-05-15');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (3, '2024-01-10', 4, 'Great work on marketing initiatives.');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (4, '2024-01-15', 5, 'Exceptional financial accuracy.');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_date) VALUES (3, 3, 'Campaign Manager', '2024-04-05');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_date) VALUES (4, 2, 'Financial Consultant', '2024-05-02');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_date) VALUES (5, 2, 'DevOps Lead', '2024-05-02');
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN secondary_reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
INSERT INTO departments (name, budget, location) VALUES ('R&D', 800000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 250000.00, 'Denver');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('David', 'Blue', 'david.blue@example.com', '2022-09-09', 6, 120000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Eva', 'Yellow', 'eva.yellow@example.com', '2023-02-14', 7, 70000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Next Gen Product', '2024-06-01', '2026-01-01', 'New');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Summer Sale Event', '2024-06-01', '2024-08-31', 'Planned');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (4, 'Prototype Research', 'Research materials for next gen product', 1, '2024-08-01');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (5, 'Sales Prep', 'Prepare sales materials', 2, '2024-06-15');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (6, '2024-02-01', 5, 'Outstanding innovation in R&D.');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (7, '2024-02-01', 3, 'Meeting sales targets.');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_date) VALUES (6, 4, 'Head Researcher', '2024-06-02');
INSERT INTO project_assignments (employee_id, project_id, role, assigned_date) VALUES (7, 5, 'Sales Lead', '2024-06-02');
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE employee_performance ADD COLUMN professional_development_plan TEXT;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
GRANT SELECT ON departments TO project_lead;
GRANT SELECT ON employees TO project_lead;
GRANT SELECT ON employee_performance TO project_lead;
GRANT INSERT, UPDATE ON project_tasks TO hr_manager;
GRANT INSERT, UPDATE ON projects TO hr_manager;
GRANT INSERT, UPDATE ON project_assignments TO hr_manager