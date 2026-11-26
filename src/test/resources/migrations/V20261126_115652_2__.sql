DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    user_name VARCHAR(50),
    timestamp_val TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO roles VALUES (1, 'Admin', 10);
INSERT INTO roles VALUES (2, 'Manager', 5);
INSERT INTO roles VALUES (3, 'Developer', 2);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 2);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 1, 3);
INSERT INTO employees VALUES (3, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-05', 2, 3);

INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 75000.00, 1);
INSERT INTO projects VALUES (102, 'Mobile App Refresh', '2023-06-01', '2024-06-01', 45000.00, 1);

INSERT INTO project_members VALUES (1, 101, 1, '2023-01-01');
INSERT INTO project_members VALUES (2, 101, 2, '2023-01-05');
INSERT INTO project_members VALUES (3, 102, 3, '2023-06-10');

INSERT INTO project_tasks VALUES (1, 101, 'Provision Servers', 1, TRUE);
INSERT INTO project_tasks VALUES (2, 101, 'Migrate DB', 1, FALSE);
INSERT INTO project_tasks VALUES (3, 102, 'Design UI', 2, FALSE);
INSERT INTO project_tasks VALUES (4, 102, 'Implement Auth', 1, FALSE);

INSERT INTO audit_logs VALUES (1, 'CREATE', 'admin', CURRENT_TIMESTAMP, 'Initial setup of project database');

ALTER TABLE roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (2, 'UPDATE', 'admin', 'Altered schema constraints');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (3, 'INSERT', 'system', 'Populated initial department records');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (4, 'INSERT', 'system', 'Populated initial role records');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (5, 'INSERT', 'system', 'Populated initial employee records');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (6, 'INSERT', 'system', 'Populated initial project records');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (7, 'INSERT', 'system', 'Populated initial task records');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (8, 'GRANT', 'admin', 'Granted permissions to project_manager');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (9, 'GRANT', 'admin', 'Granted permissions to data_analyst');

INSERT INTO audit_logs (log_id, action_type, user_name, details) VALUES (10, 'FINISH', 'admin', 'Migration sequence complete')