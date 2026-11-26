DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO projects (title, start_date, status) VALUES ('Database Migration', '2023-01-01', 'In Progress');
INSERT INTO projects (title, start_date, status) VALUES ('Cloud Infrastructure', '2023-06-01', 'Planned');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 90000, 'Lead Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Technical Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Database Architect');
GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_cost INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_note TEXT;
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'New department added');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'New project initialized');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Updated salary information');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned employee to project');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Secondary department added');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Updated status to active');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Onboarded new engineering staff');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Mapped resource to infrastructure');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Log entry initialized');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Refined budget allocation');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'Added R&D project');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Updated role description');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Created assignment record');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Opened warehouse branch');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Marked project as delayed');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Added marketing intern');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Linked intern to campaign');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Created overflow log');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Updated building access');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'Started client project');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Updated contact details');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned consultant');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Added logistics team');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Closed project milestone');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Hired new manager');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned manager to lead');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Maintenance log entry');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Budget review completed');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'New internal pilot');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Updated performance rating');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Mapping resource pool');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Added research group');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Updated deadline extension');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Added researcher');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned research tasks');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Auditor signature added');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Updated floor plan');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'Added security project');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Updated security clearance');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Linked security team');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Added legal unit');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Approved project charter');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Added legal counsel');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned legal review');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Compliance check done');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Standardized internal naming');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'Started legacy upgrade');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Finalized onboarding process');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Added migration lead');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Added IT services');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Updated priority level');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Added systems admin');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned system maintenance');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Cleanup log processed');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Updated server hosting location');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'Launched user portal');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Updated office building');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Mapped UI designer');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Added creative studio');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Finished prototype phase');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Added graphic designer');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned design sprints');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Archive move complete');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Renamed department head');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'Initiated quality assurance');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Updated certification status');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Linked QA lead');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Added support branch');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Resolved open bugs');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Added support technician');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned helpdesk ticket');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Report finalized');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'departments', 'Expanded branch size');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'projects', 'New strategic initiative');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'employees', 'Modified salary band');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned strategist');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'departments', 'Added training hub');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('UPDATE', 'projects', 'Marked initiative active');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'employees', 'Added training mentor');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned training session');
INSERT INTO audit_logs (event_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'End of migration phase');