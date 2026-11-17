DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_audit_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_grade INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    lead_employee_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE employee_audit_logs (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    action_type VARCHAR(100),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO dev_user_02;
GRANT SELECT ON projects TO dev_user_02;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN testing_phase_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN repository_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN verified_by_manager BOOLEAN;
INSERT INTO departments (name, budget, internal_code) VALUES ('Engineering', 500000.00, 'ENG-001');
INSERT INTO departments (name, budget, internal_code) VALUES ('Human Resources', 150000.00, 'HR-002');
INSERT INTO departments (name, budget, internal_code) VALUES ('Marketing', 250000.00, 'MKT-003');
INSERT INTO departments (name, budget, internal_code) VALUES ('Sales', 300000.00, 'SLS-004');
INSERT INTO departments (name, budget, internal_code) VALUES ('Legal', 100000.00, 'LGL-005');
INSERT INTO departments (name, budget, internal_code) VALUES ('Finance', 200000.00, 'FIN-006');
INSERT INTO departments (name, budget, internal_code) VALUES ('Support', 120000.00, 'SPT-007');
INSERT INTO departments (name, budget, internal_code) VALUES ('Operations', 400000.00, 'OPS-008');
INSERT INTO departments (name, budget, internal_code) VALUES ('Research', 600000.00, 'RES-009');
INSERT INTO departments (name, budget, internal_code) VALUES ('Design', 180000.00, 'DSN-010');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Robert', 'Brown', 'r.brown@corp.com', 'Leave');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Emily', 'Davis', 'e.davis@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Michael', 'Wilson', 'm.wilson@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Sarah', 'Miller', 's.miller@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('David', 'Moore', 'd.moore@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Laura', 'Taylor', 'l.taylor@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Kevin', 'Anderson', 'k.anderson@corp.com', 'Active');
INSERT INTO employees (first_name, last_name, email, status) VALUES ('Anna', 'Thomas', 'a.thomas@corp.com', 'Active');