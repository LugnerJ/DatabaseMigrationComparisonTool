DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    created_by VARCHAR(100),
    updated_by VARCHAR(100)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    complexity_level INTEGER,
    priority_label VARCHAR(20),
    phase_name VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user_01;
GRANT SELECT ON employees TO dev_user_02;
GRANT SELECT ON departments TO dev_user_02;
GRANT SELECT ON projects TO dev_user_02;
GRANT SELECT ON project_members TO dev_user_02;
GRANT SELECT ON project_tasks TO dev_user_02;
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 85000);
INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 300000);
INSERT INTO projects (project_name, description, start_date, status, priority, department_id) VALUES ('Cloud Migration', 'Migrating to AWS', '2023-01-01', 'Active', 1, 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_label) VALUES (1, 'Setup VPC', 1, '2023-02-01', 40, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_label) VALUES (1, 'Database Config', 1, '2023-02-15', 20, 'Medium');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_label) VALUES (1, 'Security Audit', 2, '2023-03-01', 30, 'High');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;