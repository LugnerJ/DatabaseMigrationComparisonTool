DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit_log;
DROP USER IF EXISTS app_user_read_only;
DROP USER IF EXISTS app_user_admin;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(255),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_audit_log (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    action_performed TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE USER app_user_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_user_read_only;
GRANT SELECT ON employee_details TO app_user_read_only;
GRANT SELECT ON projects TO app_user_read_only;
GRANT SELECT ON project_tasks TO app_user_read_only;
GRANT SELECT ON project_assignments TO app_user_read_only;

GRANT ALL PRIVILEGES ON TABLE departments TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE employee_details TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_user_admin;
GRANT ALL PRIVILEGES ON TABLE users_audit_log TO app_user_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;

INSERT INTO departments (dept_name, dept_code, location) VALUES ('Engineering', 'ENG-001', 'Floor 1');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Human Resources', 'HR-001', 'Floor 2');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Finance', 'FIN-001', 'Floor 3');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Marketing', 'MKT-001', 'Floor 4');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Sales', 'SAL-001', 'Floor 5');

INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 85000.00);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 2, 75000.00);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@example.com', '2021-06-10', 1, 95000.00);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Emily', 'Davis', 'emily.davis@example.com', '2022-09-01', 3, 68000.00);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Michael', 'Wilson', 'michael.wilson@example.com', '2018-11-12', 4, 72000.00);

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Cloud Migration', '2023-01-01', 500000.00, 'Active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Employee Portal', '2023-02-15', 250000.00, 'On Hold');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Security Audit', '2023-03-10', 100000.00, 'Active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Marketing Refresh', '2023-04-01', 150000.00, 'Completed');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Q3 Financial Report', '2023-07-01', 50000.00, 'Active');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1, 'Setup AWS environment', 1, 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1, 'Data migration scripts', 2, 3, 80);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, estimated_hours) VALUES (2, 'Design login interface', 3, 2, 20);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, estimated_hours) VALUES (3, 'Penetration testing', 1, 1, 120);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, estimated_hours) VALUES (5, 'Consolidate revenue data', 2, 4, 30);

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 3, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 2, 'UI Designer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (3, 1, 'Security Specialist');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (5, 4, 'Financial Analyst');

INSERT INTO users_audit_log (user_name, action_performed, ip_address) VALUES ('admin', 'Created database schema', '127.0.0.1');
INSERT INTO users_audit_log (user_name, action_performed, ip_address) VALUES ('admin', 'Inserted seed data', '127.0.0.1');
INSERT INTO users_audit_log (user_name, action_performed, ip_address) VALUES ('admin', 'Granted permissions to users', '127.0.0.1');
INSERT INTO users_audit_log (user_name, action_performed, ip_address) VALUES ('admin', 'System initialized successfully', '127.0.0.1');
INSERT INTO users_audit_log (user_name, action_performed, ip_address) VALUES ('admin', 'Final sync complete', '127.0.0.1')