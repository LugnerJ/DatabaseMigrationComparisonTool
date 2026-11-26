DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    skills TEXT[],
    contact_number VARCHAR(50)
);
CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    log_date TIMESTAMP NOT NULL,
    hours_worked DECIMAL(5, 2),
    task_description TEXT,
    verification_code VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_date DATE
);
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON work_logs TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON work_logs TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_name) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Alice Smith');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_name) VALUES (102, 'UI Overhaul', '2023-06-01', '2023-09-01', 2, 'Bob Jones');
INSERT INTO employees (emp_id, full_name, email, hire_date, dept_id, salary_grade, skills) VALUES (1, 'John Doe', 'john.doe@corp.com', '2022-01-15', 1, 5, ARRAY['Java', 'SQL', 'Python']);
INSERT INTO employees (emp_id, full_name, email, hire_date, dept_id, salary_grade, skills) VALUES (2, 'Jane Roe', 'jane.roe@corp.com', '2022-03-20', 1, 4, ARRAY['C++', 'Rust']);
INSERT INTO employees (emp_id, full_name, email, hire_date, dept_id, salary_grade, skills) VALUES (3, 'Sam Brown', 'sam.brown@corp.com', '2021-11-10', 2, 3, ARRAY['Figma', 'CSS']);
INSERT INTO work_logs (log_id, emp_id, log_date, hours_worked, task_description) VALUES (1, 1, CURRENT_TIMESTAMP, 8.5, 'Backend API development');
INSERT INTO work_logs (log_id, emp_id, log_date, hours_worked, task_description) VALUES (2, 2, CURRENT_TIMESTAMP, 7.0, 'Database query optimization');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, assigned_date) VALUES (1, 101, 1, 'Lead Developer', '2023-01-10');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, assigned_date) VALUES (2, 101, 2, 'Backend Developer', '2023-01-15');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned, assigned_date) VALUES (3, 102, 3, 'UX Designer', '2023-06-05');
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN personal_bio TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_last4 VARCHAR(4);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN audit_owner VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE work_logs ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN location_log VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN device_id VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN jira_ticket_ref VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN overtime_hours DECIMAL(5, 2);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_pct INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
COMMENT ON TABLE employees IS 'Table storing core personnel information';
COMMENT ON TABLE departments IS 'Table storing organizational department details';
COMMENT ON COLUMN employees.salary_grade IS 'Internal salary band identifier';
COMMENT ON COLUMN work_logs.verification_code IS 'Secure token for timesheet validation';
COMMENT ON COLUMN projects.tech_stack IS 'List of primary technologies used in project';
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM work_logs;
SELECT * FROM departments;
SELECT * FROM project_assignments;