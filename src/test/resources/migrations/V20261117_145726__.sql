DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    lead_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    priority INTEGER,
    tags TEXT[],
    notes TEXT,
    created_by VARCHAR(100),
    is_template BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_date DATE,
    hours_allocated NUMERIC(10, 2),
    is_primary BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    description TEXT,
    task_priority VARCHAR(20),
    category VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user;
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (2, 'HR', 'Building B', 150000.00, 'HR');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2023-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2023-02-20', 2);
INSERT INTO projects (project_id, project_name, start_date, budget, lead_id, department_id) VALUES (101, 'Cloud Migration', '2024-01-01', 50000.00, 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1001, 101, 'Database Setup', 1, '2024-06-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1002, 101, 'API Design', 1, '2024-07-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1003, 101, 'Frontend UI', 1, '2024-08-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1004, 101, 'Security Review', 1, '2024-09-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1005, 101, 'Documentation', 1, '2024-10-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1006, 101, 'Testing', 1, '2024-11-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1007, 101, 'User Training', 1, '2024-12-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1008, 101, 'QA Audit', 1, '2025-01-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1009, 101, 'UAT', 1, '2025-02-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date) VALUES (1010, 101, 'Deployment', 1, '2025-03-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN severity INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_notice_period INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_members ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE project_members ADD COLUMN certifications TEXT;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_code SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN employee_id SET NOT NULL;