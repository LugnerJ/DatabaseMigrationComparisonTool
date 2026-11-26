DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS auditor_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    job_title VARCHAR(150),
    department_id INTEGER
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_code VARCHAR(50),
    head_employee_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    allocation_percentage INTEGER
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN internal_phone_extension VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN department_group VARCHAR(100);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
INSERT INTO company_departments (dept_name, location_city, budget_code, floor_number) VALUES ('Engineering', 'New York', 'ENG-001', 5);
INSERT INTO company_departments (dept_name, location_city, budget_code, floor_number) VALUES ('Human Resources', 'London', 'HR-002', 2);
INSERT INTO company_departments (dept_name, location_city, budget_code, floor_number) VALUES ('Marketing', 'Tokyo', 'MKT-003', 8);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', 'Senior Engineer', 1);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 'HR Manager', 2);
INSERT INTO employees (first_name, last_name, email, job_title, department_id) VALUES ('Robert', 'Brown', 'rbrown@corp.com', 'Marketing Lead', 3);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Database Refactor', 'PLANNED', 2);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Website Redesign', 'COMPLETE', 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Setup Kubernetes Cluster', 1, 40.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (2, 'Migrate Schema', 1, 120.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (3, 'Logo Update', 3, 10.00);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Cluster is ready for deployment', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for production access', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Design reviewed by stakeholders', 3);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 1, 'Database Admin', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (3, 3, 'Campaign Manager', 25);