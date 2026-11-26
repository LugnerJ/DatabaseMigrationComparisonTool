DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN
);

CREATE TABLE employee_tasks (
    task_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    estimated_hours INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON employee_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 75000.00, TRUE, 'D01');
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 82000.00, TRUE, 'D01');
INSERT INTO employees VALUES (3, 'Alice', 'Brown', 'alice.brown@corp.com', '2021-06-10', 68000.00, TRUE, 'D02');
INSERT INTO departments VALUES ('D01', 'Engineering', 1);
INSERT INTO departments VALUES ('D02', 'Marketing', 3);
INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000.00, 'IN_PROGRESS');
INSERT INTO projects VALUES (102, 'Brand Redesign', '2023-02-01', '2023-08-01', 150000.00, 'PLANNING');
INSERT INTO project_milestones VALUES (1, 101, 'Infrastructure Setup', '2023-03-31', TRUE);
INSERT INTO project_milestones VALUES (2, 101, 'Database Migration', '2023-06-30', FALSE);
INSERT INTO project_milestones VALUES (3, 102, 'Concept Finalization', '2023-04-15', FALSE);
INSERT INTO employee_tasks VALUES (501, 1, 101, 'Setup Kubernetes Cluster', 1, 40);
INSERT INTO employee_tasks VALUES (502, 2, 101, 'Migrate User Data', 2, 80);
INSERT INTO employee_tasks VALUES (503, 3, 102, 'Design Logo Concepts', 1, 20);
INSERT INTO project_assignments VALUES (1001, 101, 1, 'Lead Architect', '2023-01-02');
INSERT INTO project_assignments VALUES (1002, 101, 2, 'Data Engineer', '2023-01-02');
INSERT INTO project_assignments VALUES (1003, 102, 3, 'Lead Designer', '2023-02-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employee_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(1000);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN status TO current_status;
ALTER TABLE employee_tasks RENAME COLUMN estimated_hours TO projected_hours;
ALTER TABLE departments RENAME COLUMN department_name TO name;
ALTER TABLE project_milestones RENAME COLUMN due_date TO target_date;
ALTER TABLE project_assignments RENAME COLUMN assigned_date TO start_date;