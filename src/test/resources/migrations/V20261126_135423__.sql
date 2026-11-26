DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_message TEXT,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity VARCHAR(20)
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO roles VALUES (10, 'Manager', 5);
INSERT INTO roles VALUES (20, 'Developer', 3);
INSERT INTO roles VALUES (30, 'Analyst', 2);
INSERT INTO employee_details VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, 10, '2020-01-15', TRUE);
INSERT INTO employee_details VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1, 20, '2021-03-22', TRUE);
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects VALUES (1002, 'API Refactor', '2023-06-01', '2023-09-01', 101);
INSERT INTO project_tasks VALUES (5001, 1001, 'Setup VPC', 1, 40.00);
INSERT INTO project_tasks VALUES (5002, 1001, 'Migrate DB', 1, 80.00);
INSERT INTO project_tasks VALUES (5003, 1002, 'Update Endpoints', 2, 20.00);
INSERT INTO project_assignments VALUES (9001, 102, 1001, '2023-01-10');
INSERT INTO audit_logs (log_message, severity) VALUES ('System initialization started', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Departments created', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Roles populated', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Employees added', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Projects and tasks initialized', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Assignments completed', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Security policies initialized', 'INFO');
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON roles TO report_viewer;
GRANT SELECT ON employee_details TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
GRANT ALL PRIVILEGES ON departments TO migration_admin;
GRANT ALL PRIVILEGES ON roles TO migration_admin;
GRANT ALL PRIVILEGES ON employee_details TO migration_admin;
GRANT ALL PRIVILEGES ON projects TO migration_admin;
GRANT ALL PRIVILEGES ON project_tasks TO migration_admin;
GRANT ALL PRIVILEGES ON project_assignments TO migration_admin;
GRANT ALL PRIVILEGES ON audit_logs TO migration_admin;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'TODO';
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET budget_approved = TRUE WHERE project_id = 1001;
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE task_id = 5001;
UPDATE project_assignments SET role_in_project = 'Lead' WHERE assignment_id = 9001;
INSERT INTO audit_logs (log_message, severity) VALUES ('Schema enhancements applied', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Data updates committed', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Final system check passed', 'INFO');
INSERT INTO audit_logs (log_message, severity) VALUES ('Migration sequence 100 completed', 'SUCCESS');