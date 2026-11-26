DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP SEQUENCE IF EXISTS global_id_seq;
DROP ROLE IF EXISTS dev_manager;
DROP ROLE IF EXISTS dev_user;

CREATE SEQUENCE global_id_seq START 1000;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    job_title VARCHAR(100)
);

ALTER TABLE departments ADD CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours NUMERIC(5, 2),
    due_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    hours_worked NUMERIC(5, 2) NOT NULL,
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    verified BOOLEAN DEFAULT FALSE,
    verifier_id INTEGER REFERENCES employees(employee_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY DEFAULT nextval('global_id_seq'),
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    audit_id INTEGER PRIMARY KEY DEFAULT nextval('global_id_seq'),
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(100)
);

CREATE ROLE dev_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO dev_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO dev_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON work_logs TO dev_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO dev_manager;
GRANT SELECT, INSERT ON audit_logs TO dev_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT, INSERT ON work_logs TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT ON tasks TO dev_user;

INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC-01', 1000000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (2, 'Design', 'SF-02', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_limit) VALUES (3, 'HR', 'LDN-03', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, phone_number, address, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 85000, '555-0101', '123 Maple St', 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, phone_number, address, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 75000, '555-0102', '456 Oak Ave', 'Junior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, phone_number, address, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000, '555-0103', '789 Pine Rd', 'UX Designer');

UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE departments SET manager_id = 103 WHERE department_id = 2;

INSERT INTO projects (project_id, project_name, budget, status, priority_level, manager_id) VALUES (5001, 'Cloud Migration', 500000, 'In Progress', 1, 101);
INSERT INTO projects (project_id, project_name, budget, status, priority_level, manager_id) VALUES (5002, 'Redesign UI', 200000, 'Planning', 2, 103);

INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, estimated_hours) VALUES (9001, 5001, 'Database Setup', 1, 101, 40.0);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, estimated_hours) VALUES (9002, 5001, 'API Development', 2, 102, 80.0);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, estimated_hours) VALUES (9003, 5002, 'Wireframe Mockups', 1, 103, 20.0);

INSERT INTO work_logs (log_id, task_id, hours_worked, description, verified, verifier_id) VALUES (10001, 9001, 8.5, 'Initial database schema design', TRUE, 101);
INSERT INTO work_logs (log_id, task_id, hours_worked, description, verified, verifier_id) VALUES (10002, 9002, 7.0, 'Setting up REST endpoints', TRUE, 101);
INSERT INTO work_logs (log_id, task_id, hours_worked, description, verified) VALUES (10003, 9003, 4.0, 'Created initial wireframes', FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary) VALUES (5001, 101, 'Lead', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary) VALUES (5001, 102, 'Backend Dev', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary) VALUES (5002, 103, 'Lead Designer', TRUE);

INSERT INTO audit_logs (table_name, action_type, username) VALUES ('employees', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, action_type, username) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, action_type, username) VALUES ('tasks', 'INSERT', 'admin_user')