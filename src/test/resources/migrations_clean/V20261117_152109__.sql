DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(200)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    due_date DATE
);
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
INSERT INTO departments (department_id, department_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (department_id, department_name, location) VALUES (2, 'Marketing', 'Building B');
INSERT INTO departments (department_id, department_name, location) VALUES (3, 'HR', 'Building C');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 78000, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 500000, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (2, 'Brand Refresh', '2024-02-01', '2024-06-01', 150000, 103);
INSERT INTO project_tasks (project_id, task_description, priority, status, due_date) VALUES (1, 'Setup Database', 1, 'In Progress', '2024-03-01');
INSERT INTO project_tasks (project_id, task_description, priority, status, due_date) VALUES (1, 'Setup Networking', 2, 'Pending', '2024-03-15');
INSERT INTO project_tasks (project_id, task_description, priority, status, due_date) VALUES (2, 'Design Logo', 1, 'Completed', '2024-02-28');
INSERT INTO project_tasks (project_id, task_description, priority, status, due_date) VALUES (2, 'Social Media Campaign', 3, 'Pending', '2024-04-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachments_folder VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN needs_security_badge BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE project_members ADD COLUMN authorization_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_team_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_members ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);