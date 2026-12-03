DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    location_id INTEGER,
    manager_name VARCHAR(100),
    department_type VARCHAR(50),
    hq_address TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(100),
    bank_account_info TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(id),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to_id INTEGER REFERENCES employees(id),
    priority_level VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(50),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    task_notes TEXT,
    is_primary_lead BOOLEAN DEFAULT FALSE
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_headquarter VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN ticketing_system_link TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Engineering', 'ENG', 500000.00, 'Alice Smith');
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Marketing', 'MKT', 250000.00, 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Roe', 'jroe@corp.com', 2, 'Marketing Lead');
INSERT INTO projects (name, status, priority, project_lead_id) VALUES ('System Migration', 'In Progress', 1, 1);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Database Design', 'Pending', 40);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'API Integration', 'Pending', 80);
INSERT INTO project_members (project_id, employee_id, role_in_project, joined_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO task_assignments (task_id, employee_id, task_notes) VALUES (1, 1, 'Focus on normalization');
INSERT INTO task_assignments (task_id, employee_id, task_notes) VALUES (2, 1, 'Ensure REST compliance');
UPDATE departments SET budget = 600000.00 WHERE code = 'ENG';
UPDATE employees SET salary = 95000 WHERE email = 'jdoe@corp.com';
UPDATE projects SET status = 'Completed' WHERE id = 1 AND status = 'In Progress';
UPDATE tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE project_members SET role_in_project = 'Architect' WHERE employee_id = 1;
DELETE FROM task_assignments WHERE task_id = 2;
DELETE FROM tasks WHERE title = 'API Integration';
INSERT INTO departments (name, code, budget, manager_name) VALUES ('Finance', 'FIN', 150000.00, 'Carol White');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Sam', 'Brown', 'sbrown@corp.com', 3, 'Accountant');
UPDATE employees SET is_remote = TRUE WHERE email = 'jroe@corp.com';
UPDATE departments SET is_active = FALSE WHERE code = 'MKT';
INSERT INTO projects (name, status, priority, project_lead_id) VALUES ('Q4 Budget Review', 'New', 3, 2);
UPDATE projects SET is_confidential = TRUE WHERE name = 'System Migration';
DELETE FROM employees WHERE email = 'sbrown@corp.com';
UPDATE departments SET manager_name = 'David Black' WHERE code = 'FIN';
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Eve', 'Green', 'egreen@corp.com', 3, 'Finance Director');