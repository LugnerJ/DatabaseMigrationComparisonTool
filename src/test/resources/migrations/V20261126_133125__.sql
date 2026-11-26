DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(200),
    description TEXT,
    priority INT,
    assigned_to INT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    changed_at TIMESTAMP,
    user_performed VARCHAR(100)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_level INT;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT ON audit_logs TO application_user;
INSERT INTO departments (department_id, dept_name, location, manager_id) VALUES (1, 'Engineering', 'Building A', 101);
INSERT INTO departments (department_id, dept_name, location, manager_id) VALUES (2, 'HR', 'Building B', 102);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 75000.00, 2);
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, status) VALUES (500, 'Cloud Migration', 500000.00, '2023-01-01', '2024-01-01', 'Active');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 500, 101, 'Lead Engineer');
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to) VALUES (1001, 500, 'Define Architecture', 'Detailed design for cloud migration', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to) VALUES (1002, 500, 'Setup Environments', 'Provisioning development and stage', 2, 101);
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_tasks', 'INSERT', CURRENT_TIMESTAMP, 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'UPDATE', CURRENT_TIMESTAMP, 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('projects', 'UPDATE', CURRENT_TIMESTAMP, 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_tasks', 'UPDATE', CURRENT_TIMESTAMP, 'system_admin');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'db_maintainer');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'INSERT', CURRENT_TIMESTAMP, 'db_maintainer');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_members', 'INSERT', CURRENT_TIMESTAMP, 'db_maintainer');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'UPDATE', CURRENT_TIMESTAMP, 'db_maintainer');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'UPDATE', CURRENT_TIMESTAMP, 'db_maintainer');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_tasks', 'UPDATE', CURRENT_TIMESTAMP, 'db_maintainer');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'db_maintainer');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'batch_job');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'INSERT', CURRENT_TIMESTAMP, 'batch_job');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_members', 'INSERT', CURRENT_TIMESTAMP, 'batch_job');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'UPDATE', CURRENT_TIMESTAMP, 'batch_job');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'UPDATE', CURRENT_TIMESTAMP, 'batch_job');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_tasks', 'UPDATE', CURRENT_TIMESTAMP, 'batch_job');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'batch_job');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'migration_script');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'INSERT', CURRENT_TIMESTAMP, 'migration_script');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_members', 'INSERT', CURRENT_TIMESTAMP, 'migration_script');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'UPDATE', CURRENT_TIMESTAMP, 'migration_script');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'UPDATE', CURRENT_TIMESTAMP, 'migration_script');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_tasks', 'UPDATE', CURRENT_TIMESTAMP, 'migration_script');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'migration_script');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'data_load');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'INSERT', CURRENT_TIMESTAMP, 'data_load');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_members', 'INSERT', CURRENT_TIMESTAMP, 'data_load');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'UPDATE', CURRENT_TIMESTAMP, 'data_load');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'UPDATE', CURRENT_TIMESTAMP, 'data_load');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_tasks', 'UPDATE', CURRENT_TIMESTAMP, 'data_load');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'data_load');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'migration_task');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'INSERT', CURRENT_TIMESTAMP, 'migration_task');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_members', 'INSERT', CURRENT_TIMESTAMP, 'migration_task');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('employees', 'UPDATE', CURRENT_TIMESTAMP, 'migration_task');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('departments', 'UPDATE', CURRENT_TIMESTAMP, 'migration_task');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('project_tasks', 'UPDATE', CURRENT_TIMESTAMP, 'migration_task');
INSERT INTO audit_logs (table_name, action_type, changed_at, user_performed) VALUES ('projects', 'INSERT', CURRENT_TIMESTAMP, 'migration_task')