DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assignment_role VARCHAR(50),
    assigned_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC');
INSERT INTO departments (department_id, department_name, budget, location_code) VALUES (2, 'Marketing', 250000.00, 'LA');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_employee_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9001, 5001, 'Setup VPC', 1, 40);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (9002, 5001, 'Database Schema Design', 2, 80);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_role, assigned_at) VALUES (1, 101, 9001, 'Lead', '2023-01-02 09:00:00');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_role, assigned_at) VALUES (2, 102, 9002, 'Consultant', '2023-01-03 10:00:00');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;

UPDATE departments SET active_status = TRUE WHERE department_id = 1;
UPDATE departments SET active_status = TRUE WHERE department_id = 2;
UPDATE projects SET contract_value = 100000.00 WHERE project_id = 5001;
UPDATE tasks SET review_required = FALSE WHERE task_id = 9001;
UPDATE tasks SET review_required = TRUE WHERE task_id = 9002;

INSERT INTO departments (department_id, department_name, budget, location_code, active_status) VALUES (3, 'HR', 100000.00, 'CHI', TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (103, 'Alice', 'Johnson', 'alice.j@example.com', '2022-05-10', 3);
INSERT INTO projects (project_id, project_name, start_date, client_name, contract_value) VALUES (5002, 'Onboarding Automation', '2023-06-01', 'GlobalCorp', 50000.00);
INSERT INTO tasks (task_id, project_id, task_description, priority, estimated_hours, review_required) VALUES (9003, 5002, 'Draft Manual', 3, 20, TRUE);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, assignment_role, hours_worked) VALUES (3, 103, 9003, 'Author', 15);

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO surname;
ALTER TABLE projects RENAME TO initiative_tracker;
ALTER TABLE initiative_tracker RENAME COLUMN project_name TO initiative_title;
ALTER TABLE tasks RENAME COLUMN task_description TO scope_summary;
ALTER TABLE tasks RENAME COLUMN priority TO urgency_level;
ALTER TABLE project_assignments RENAME TO work_log;
ALTER TABLE work_log RENAME COLUMN assignment_role TO duty_description;
ALTER TABLE work_log RENAME COLUMN hours_worked TO logged_hours;

COMMENT ON TABLE departments IS 'Stores operational department details';
COMMENT ON TABLE staff_directory IS 'Contains all employee personnel records';
COMMENT ON TABLE initiative_tracker IS 'Main repository for active and past business initiatives';
COMMENT ON TABLE tasks IS 'Specific work units belonging to initiatives';
COMMENT ON TABLE work_log IS 'Time tracking for employee assignments to tasks';