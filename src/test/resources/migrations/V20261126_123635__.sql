DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    office_location VARCHAR(100),
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_contractor BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    lead_id INTEGER REFERENCES employees(id),
    project_code VARCHAR(50) UNIQUE,
    client_name VARCHAR(255),
    project_type VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, code, budget, office_location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Sales', 'SLS', 250000.00, 'Building B');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Marketing', 'MKT', 300000.00, 'Building C');
INSERT INTO departments (name, code, budget, office_location) VALUES ('HR', 'HRD', 150000.00, 'Building D');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Finance', 'FIN', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-10', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', '2021-02-15', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2019-05-20', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('David', 'Wilson', 'david@example.com', '2022-03-01', 3, 65000.00);

INSERT INTO projects (title, project_code, department_id, status) VALUES ('Alpha', 'PRJ-001', 1, 'In Progress');
INSERT INTO projects (title, project_code, department_id, status) VALUES ('Beta', 'PRJ-002', 1, 'Planned');
INSERT INTO projects (title, project_code, department_id, status) VALUES ('Gamma', 'PRJ-003', 2, 'In Progress');

INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Database Schema Design', 1, 'Completed');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'API Implementation', 2, 'In Progress');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (2, 'Frontend Wireframes', 2, 'Pending');

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial design complete.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 2, 'Working on auth endpoints.');

INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (2, 2, 'Frontend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_mentor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN requires_external_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN has_meeting_room BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cleaning_service_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN fire_safety_officer VARCHAR(100)