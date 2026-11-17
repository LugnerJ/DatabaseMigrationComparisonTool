DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    location_city VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary DECIMAL(12, 2),
    job_title VARCHAR(100),
    work_phone VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    owner_id INT REFERENCES employees(id),
    client_name VARCHAR(255),
    estimated_cost DECIMAL(15, 2),
    project_code VARCHAR(20) UNIQUE,
    notes TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INT DEFAULT 0,
    severity_level VARCHAR(20),
    created_by INT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT NOT NULL,
    author_id INT REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated DECIMAL(10, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, code, location_city, budget_allocation) VALUES ('Engineering', 'ENG-01', 'Berlin', 500000.00);
INSERT INTO departments (name, code, location_city, budget_allocation) VALUES ('Human Resources', 'HR-01', 'Munich', 150000.00);
INSERT INTO departments (name, code, location_city, budget_allocation) VALUES ('Marketing', 'MKT-01', 'Hamburg', 250000.00);
INSERT INTO departments (name, code, location_city, budget_allocation) VALUES ('Operations', 'OPS-01', 'Frankfurt', 300000.00);
INSERT INTO departments (name, code, location_city, budget_allocation) VALUES ('Sales', 'SLS-01', 'Berlin', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 75000.00, 'Junior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000.00, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('David', 'Wilson', 'david@company.com', 5, 90000.00, 'Sales Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Eve', 'Davis', 'eve@company.com', 3, 65000.00, 'Designer');

INSERT INTO projects (name, project_code, status, priority_level, owner_id, estimated_cost) VALUES ('Project Alpha', 'PRJ-001', 'In Progress', 1, 1, 120000.00);
INSERT INTO projects (name, project_code, status, priority_level, owner_id, estimated_cost) VALUES ('Project Beta', 'PRJ-002', 'Planning', 2, 2, 80000.00);
INSERT INTO projects (name, project_code, status, priority_level, owner_id, estimated_cost) VALUES ('Project Gamma', 'PRJ-003', 'Completed', 3, 4, 200000.00);

INSERT INTO tasks (project_id, title, description, assigned_to, severity_level) VALUES (1, 'Database Schema Design', 'Draft the tables for the project.', 1, 'High');
INSERT INTO tasks (project_id, title, description, assigned_to, severity_level) VALUES (1, 'API Implementation', 'Implement REST endpoints.', 2, 'Medium');
INSERT INTO tasks (project_id, title, description, assigned_to, severity_level) VALUES (2, 'Design Mockups', 'Create UI layouts.', 5, 'Low');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocking_task_id INT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INT DEFAULT 0;