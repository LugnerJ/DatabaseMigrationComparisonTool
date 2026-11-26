DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_write_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary_grade INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_write_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN qualification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(4, 2);
ALTER TABLE task_comments ADD COLUMN author_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
INSERT INTO departments (department_name, office_location, budget_code, internal_code, head_count, region_code, operational_flag, last_audit_date) VALUES ('Engineering', 'New York', 1001, 'ENG-01', 50, 'US-NY', TRUE, '2023-01-15');
INSERT INTO departments (department_name, office_location, budget_code, internal_code, head_count, region_code, operational_flag, last_audit_date) VALUES ('Human Resources', 'London', 2002, 'HR-01', 10, 'UK-LD', TRUE, '2023-02-20');
INSERT INTO departments (department_name, office_location, budget_code, internal_code, head_count, region_code, operational_flag, last_audit_date) VALUES ('Sales', 'Tokyo', 3003, 'SLS-01', 25, 'JP-TY', TRUE, '2023-03-10');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade, status, phone_number, emergency_contact, blood_type, qualification_level, years_of_experience) VALUES (1, 'John', 'Doe', 'jdoe@example.com', '2020-01-01', 5, 'Active', '555-0101', 'Jane Doe', 'A+', 'Masters', 5);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade, status, phone_number, emergency_contact, blood_type, qualification_level, years_of_experience) VALUES (1, 'Alice', 'Smith', 'asmith@example.com', '2021-05-15', 4, 'Active', '555-0102', 'Bob Smith', 'O-', 'Bachelors', 3);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade, status, phone_number, emergency_contact, blood_type, qualification_level, years_of_experience) VALUES (2, 'Charlie', 'Brown', 'cbrown@example.com', '2019-11-20', 3, 'Active', '555-0103', 'Lucy Brown', 'AB+', 'Bachelors', 8);
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id, budget_total, client_name, external_reference, progress_percentage, documentation_url) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 'In Progress', 1, 1, 50000.00, 'Global Corp', 'REF-001', 25.50, 'https://wiki.corp/cloud');
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id, budget_total, client_name, external_reference, progress_percentage, documentation_url) VALUES ('HR System Audit', '2023-07-01', '2023-09-01', 'Planning', 2, 3, 15000.00, 'Internal', 'REF-002', 10.00, 'https://wiki.corp/hr');
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, complexity_score, dependency_task_id, tags, recurrence_rule, verification_required) VALUES (1, 'Infrastructure Setup', 1, '2023-07-15', FALSE, 40.00, 8, NULL, 'infra,cloud', 'none', TRUE);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, complexity_score, dependency_task_id, tags, recurrence_rule, verification_required) VALUES (1, 'Database Migration', 2, '2023-08-01', FALSE, 80.00, 9, 1, 'db,data', 'none', TRUE);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, complexity_score, dependency_task_id, tags, recurrence_rule, verification_required) VALUES (2, 'Policy Review', 3, '2023-07-20', FALSE, 20.00, 3, NULL, 'hr,legal', 'none', TRUE);
INSERT INTO task_comments (task_id, employee_id, comment_text, visibility_level, attachment_reference, edit_count, sentiment_score, author_ip) VALUES (1, 1, 'Initial setup started.', 'internal', 'doc_01.pdf', 0, 0.50, '192.168.1.1');
INSERT INTO task_comments (task_id, employee_id, comment_text, visibility_level, attachment_reference, edit_count, sentiment_score, author_ip) VALUES (1, 2, 'Dependencies verified.', 'public', NULL, 1, 0.80, '192.168.1.2');
INSERT INTO task_comments (task_id, employee_id, comment_text, visibility_level, attachment_reference, edit_count, sentiment_score, author_ip) VALUES (2, 2, 'Starting data dump.', 'internal', 'dump_01.csv', 0, 0.20, '192.168.1.2');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, contract_type, approved_by, hours_allocated, is_remote) VALUES (1, 1, 'Project Manager', 100.00, 'Full-time', 1, 160.00, FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, contract_type, approved_by, hours_allocated, is_remote) VALUES (1, 2, 'Lead Developer', 50.00, 'Part-time', 1, 80.00, TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, contract_type, approved_by, hours_allocated, is_remote) VALUES (2, 3, 'Analyst', 25.00, 'Full-time', 3, 40.00, FALSE);