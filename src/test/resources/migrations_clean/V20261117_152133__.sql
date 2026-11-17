DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_by VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON audit_logs TO application_user;
INSERT INTO departments (dept_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (2, 'Human Resources', 150000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (3, 'Finance', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@corp.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@corp.com', 1, 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@corp.com', 2, 72000.00);
INSERT INTO projects (project_id, project_name, lead_emp_id, status) VALUES (1, 'Cloud Migration', 101, 'In-Progress');
INSERT INTO projects (project_id, project_name, lead_emp_id, status) VALUES (2, 'HR Portal Update', 103, 'Planned');
INSERT INTO project_milestones (milestone_id, project_id, title, completion_percentage) VALUES (1, 1, 'Architecture Design', 100);
INSERT INTO project_milestones (milestone_id, project_id, title, completion_percentage) VALUES (2, 1, 'Database Migration', 50);
INSERT INTO project_milestones (milestone_id, project_id, title, completion_percentage) VALUES (3, 2, 'Requirements Gathering', 0);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (2, 1, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (3, 2, 103, 'Project Manager');
INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INIT', 'departments', 'admin');
INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INIT', 'employees', 'admin');
INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INIT', 'projects', 'admin');
ALTER TABLE departments ADD COLUMN description VARCHAR(500);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN note VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
UPDATE departments SET description = 'All software and hardware engineering' WHERE dept_id = 1;
UPDATE departments SET description = 'Staffing and payroll' WHERE dept_id = 2;
UPDATE departments SET description = 'Corporate accounts' WHERE dept_id = 3;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE project_milestones SET note = 'Phase 1 completed' WHERE milestone_id = 1;
UPDATE project_milestones SET note = 'On schedule' WHERE milestone_id = 2;
UPDATE project_milestones SET note = 'Pending' WHERE milestone_id = 3;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 3;
UPDATE audit_logs SET ip_address = '127.0.0.1' WHERE log_id = 1;
UPDATE audit_logs SET ip_address = '127.0.0.1' WHERE log_id = 2;
UPDATE audit_logs SET ip_address = '127.0.0.1' WHERE log_id = 3;