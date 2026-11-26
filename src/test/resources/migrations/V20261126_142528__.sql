DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Paris', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 6);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 2, 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Alice', 'Davis', 'alice.davis@corp.com', 3, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_grade) VALUES ('Charlie', 'Wilson', 'charlie.wilson@corp.com', 4, 3);

INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Cloud Migration', 'In Progress', 1, 10);
INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Website Redesign', 'Planning', 3, 5);
INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Q4 Sales Drive', 'Active', 4, 8);
INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('HR Audit', 'Pending', 2, 2);
INSERT INTO projects (project_name, status, department_id, priority_level) VALUES ('Compliance Check', 'Active', 5, 9);

INSERT INTO tasks (project_id, assigned_to, title, completion_percentage) VALUES (1, 1, 'Refactor DB', 50);
INSERT INTO tasks (project_id, assigned_to, title, completion_percentage) VALUES (1, 2, 'API Setup', 25);
INSERT INTO tasks (project_id, assigned_to, title, completion_percentage) VALUES (2, 4, 'Design Mockups', 10);
INSERT INTO tasks (project_id, assigned_to, title, completion_percentage) VALUES (3, 5, 'Client Outreach', 80);
INSERT INTO tasks (project_id, assigned_to, title, completion_percentage) VALUES (5, 1, 'Security Logs', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN salary_grade SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN phone_contact VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN internal_ref VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN is_external BOOLEAN;
ALTER TABLE tasks ADD COLUMN is_blocking BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN annual_tax_filing_date DATE;
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE tasks ADD COLUMN technology_category VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tester_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'Pending'