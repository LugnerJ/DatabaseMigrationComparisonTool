DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    office_room_number INTEGER,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    sponsor_name VARCHAR(255),
    estimated_hours INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    assigned_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    weekly_hours_commitment INTEGER,
    is_primary_assignment BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(200);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN external_reference_url TEXT;
ALTER TABLE tasks ADD COLUMN estimated_cost_usd NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;

INSERT INTO departments (department_name, location_code, budget_allocation, manager_name) VALUES ('Engineering', 'ENG-01', 500000.00, 'Alice Manager');
INSERT INTO departments (department_name, location_code, budget_allocation, manager_name) VALUES ('Marketing', 'MKT-01', 250000.00, 'Bob Lead');
INSERT INTO departments (department_name, location_code, budget_allocation, manager_name) VALUES ('Sales', 'SLS-01', 300000.00, 'Charlie Chief');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 1, 92000);

INSERT INTO projects (project_name, status, priority_level) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Mobile App Redesign', 'PLANNING', 2);

INSERT INTO tasks (project_id, employee_id, task_title, complexity_score) VALUES (1, 1, 'Setup Kubernetes Cluster', 8);
INSERT INTO tasks (project_id, employee_id, task_title, complexity_score) VALUES (1, 2, 'Configure Load Balancers', 7);