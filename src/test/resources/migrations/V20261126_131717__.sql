DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS admin_user_01;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    office_location VARCHAR(255),
    cost_center_code VARCHAR(50),
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary_grade INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    ssn_hash VARCHAR(64),
    is_remote BOOLEAN DEFAULT FALSE,
    birth_date DATE,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    technical_lead_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    status_code VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT,
    created_by VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    priority_order INTEGER
);
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user_01;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user_01;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS certification_date DATE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS steering_committee_contact VARCHAR(255);
INSERT INTO departments (name, budget, office_location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, office_location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', '2023-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2023-02-20', 2);
INSERT INTO projects (project_name, start_date, budget_allocated, department_id, project_code) VALUES ('Cloud Migration', '2024-01-01', 200000.00, 1, 'PRJ-001');
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Initial Analysis', 1, 'OPEN', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Data Migration', 1, 'PENDING', 120);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Testing', 1, 'WAITING', 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Documentation', 1, 'NEW', 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Review', 1, 'NEW', 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Finalization', 1, 'NEW', 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Backup', 1, 'NEW', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Server Setup', 1, 'NEW', 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Security Audit', 1, 'NEW', 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'User Training', 1, 'NEW', 25);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Network Config', 1, 'NEW', 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Load Testing', 1, 'NEW', 45);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Deployment', 1, 'NEW', 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Rollback Plan', 1, 'NEW', 35);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Integration', 1, 'NEW', 55);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'API Setup', 1, 'NEW', 70);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Database Schema', 1, 'NEW', 90);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'UI Design', 1, 'NEW', 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'QA Testing', 1, 'NEW', 110);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, estimated_hours) VALUES (1, 'Client Sync', 1, 'NEW', 20)