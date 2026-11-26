DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    department_code VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_employees (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    department_code VARCHAR(10) REFERENCES departments(department_code),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated INT
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_manager;

GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO departments (department_code, department_name, budget, location) VALUES ('HR', 'Human Resources', 50000.00, 'Building A');
INSERT INTO departments (department_code, department_name, budget, location) VALUES ('ENG', 'Engineering', 500000.00, 'Building B');
INSERT INTO departments (department_code, department_name, budget, location) VALUES ('MKT', 'Marketing', 150000.00, 'Building C');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2020-02-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Bob', 'Brown', 'bob.brown@corp.com', '2021-03-10', 60000.00, 'HR');

INSERT INTO projects (project_id, project_name, start_date, end_date, total_budget) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, total_budget) VALUES (102, 'Brand Refresh', '2023-06-01', '2023-09-01', 50000.00);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (501, 101, 'Setup Kubernetes', 1, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (502, 101, 'Data Migration', 2, '2023-06-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (503, 102, 'Design Logo', 1, '2023-07-01');

INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (501, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (502, 2, 80);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (503, 3, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN department_owner VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_open_office BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN meeting_link TEXT;
ALTER TABLE project_tasks ADD COLUMN repository_url TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN DEFAULT FALSE;