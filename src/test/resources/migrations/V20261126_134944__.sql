DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_employee_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, NULL, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 1000000.00, NULL, CURRENT_TIMESTAMP, NULL);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-10', 85000.00, 1, TRUE, 'Lead Engineer', '555-0101');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-15', 70000.00, 1, TRUE, 'Developer', '555-0102');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@example.com', '2019-07-22', 65000.00, 2, TRUE, 'HR Manager', '555-0103');
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 250000.00, 101, 1);
INSERT INTO projects VALUES (1002, 'Internal Portal', '2023-06-01', '2024-06-01', 'Planned', 150000.00, 101, 2);
INSERT INTO project_milestones VALUES (5001, 1001, 'Phase 1 Complete', '2023-04-01', TRUE, 'Basic infrastructure setup');
INSERT INTO project_milestones VALUES (5002, 1001, 'Phase 2 Complete', '2023-08-01', FALSE, 'Security audit');
INSERT INTO employee_tasks VALUES (9001, 102, 1001, 'Database Schema', '2023-01-05', 40, 35, 'Finished');
INSERT INTO employee_tasks VALUES (9002, 102, 1001, 'Api Endpoints', '2023-02-01', 80, 70, 'In Progress');
INSERT INTO project_assignments VALUES (1, 1001, 101, 'Project Manager', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 1001, 102, 'Backend Developer', CURRENT_TIMESTAMP);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employee_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN industry VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_milestones ADD COLUMN cost_incurred NUMERIC(15, 2);
ALTER TABLE employee_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employee_tasks ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_note TEXT;