DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Lead Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000.00, 'Dev');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000.00, 'HR Spec');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 80000.00, 'Marketing Lead');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 75000.00, 'Ops Manager');

INSERT INTO projects (department_id, title, description, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', 1);
INSERT INTO projects (department_id, title, description, priority) VALUES (1, 'App Refactoring', 'Modernize legacy codebase', 2);
INSERT INTO projects (department_id, title, description, priority) VALUES (3, 'Summer Campaign', 'National ad reach project', 3);

INSERT INTO project_tasks (project_id, employee_id, task_name, estimated_hours) VALUES (1, 1, 'Architecture Review', 20);
INSERT INTO project_tasks (project_id, employee_id, task_name, estimated_hours) VALUES (1, 2, 'Database Schema update', 40);
INSERT INTO project_tasks (project_id, employee_id, task_name, estimated_hours) VALUES (2, 1, 'Unit test coverage', 30);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Architecture seems sound.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Started migration scripts.');

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);