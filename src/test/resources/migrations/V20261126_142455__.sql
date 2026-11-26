DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    address_street VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    head_of_dept VARCHAR(100),
    notes TEXT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(20),
    owner_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO office_locations (office_name, city, country) VALUES ('HQ', 'New York', 'USA');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Engineering', 1, 500000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 85000, 'Developer');
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Migration V1', 1, 1);
INSERT INTO tasks (project_id, task_title, assigned_to) VALUES (1, 'Setup DB', 2);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial setup completed');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');

INSERT INTO office_locations (office_name, city, country) VALUES ('EU Branch', 'Berlin', 'Germany');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Sales', 2, 200000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Hans', 'Muller', 'hans@corp.com', 2, 75000, 'Sales Manager');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice@corp.com', 2, 65000, 'Analyst');
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('EU Expansion', 2, 3);
INSERT INTO tasks (project_id, task_title, assigned_to) VALUES (2, 'Market Research', 4);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 4, 'Market analysis ready');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'Analyst');

INSERT INTO office_locations (office_name, city, country) VALUES ('Asia Hub', 'Tokyo', 'Japan');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Operations', 3, 300000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Ken', 'Tanaka', 'ken@corp.com', 3, 80000, 'Ops Manager');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Yuki', 'Sato', 'yuki@corp.com', 3, 70000, 'Specialist');
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Logistics Optimization', 3, 5);
INSERT INTO tasks (project_id, task_title, assigned_to) VALUES (3, 'Supply Chain Audit', 6);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 5, 'Waiting for documentation');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 6, 'Logistics Specialist');

INSERT INTO office_locations (office_name, city, country) VALUES ('LATAM Base', 'Bogota', 'Colombia');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('HR', 4, 150000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Sofia', 'Lopez', 'sofia@corp.com', 4, 60000, 'HR Manager');
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Cultural Integration', 4, 7);
INSERT INTO tasks (project_id, task_title, assigned_to) VALUES (4, 'Employee Surveys', 7);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 7, 'Collecting feedback');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 7, 'Program Lead');

INSERT INTO office_locations (office_name, city, country) VALUES ('Remote Team', 'Global', 'Online');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Cloud Infra', 5, 400000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Mike', 'Ross', 'mike@corp.com', 5, 90000, 'SRE');
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Cloud Migration', 1, 8);
INSERT INTO tasks (project_id, task_title, assigned_to) VALUES (5, 'Provision Clusters', 8);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (5, 8, 'Kubernetes clusters active');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 8, 'Lead SRE');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN priority INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN start_time TIME;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN square_footage INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE office_locations ADD COLUMN parking_available BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_extension INTEGER;
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_marker VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN public_email VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN security_code VARCHAR(20);