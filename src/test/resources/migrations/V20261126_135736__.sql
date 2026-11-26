DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 82000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1, 1, 'Database Schema Design', 1, 101);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN foundation_year INT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN safety_rating INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN technical_debt_score INT;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly INT;
ALTER TABLE project_members ADD COLUMN start_date_on_project DATE;
ALTER TABLE project_members ADD COLUMN exit_reason TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN blocked_by_id INT;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (103, 'Alice', 'Brown', 'alice.brown@example.com', '2022-05-10', 90000.00, 'Marie', '555-0199');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (104, 'Bob', 'White', 'bob.white@example.com', '2023-02-14', 65000.00, 'James', '555-0188');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (105, 'Charlie', 'Green', 'charlie.green@example.com', '2023-06-20', 70000.00, 'Lee', '555-0177');
INSERT INTO departments (department_id, dept_name, location, budget, internal_code, manager_id) VALUES (3, 'HR', 'Chicago', 150000.00, 'HR-01', 103);
INSERT INTO departments (department_id, dept_name, location, budget, internal_code, manager_id) VALUES (4, 'Sales', 'Miami', 200000.00, 'SL-01', 104);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, progress_percentage, priority_level) VALUES (2, 'Beta', '2024-01-01', '2024-06-01', 2, 'Planned', 0, 'High');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, progress_percentage, priority_level) VALUES (3, 'Gamma', '2024-02-01', '2024-12-01', 3, 'In Progress', 25, 'Medium');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (2, 2, 'Market Research', 2, 104, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (3, 3, 'Policy Update', 3, 105, 20);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (4, 1, 'API Documentation', 2, 102, 30);
INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated_weekly) VALUES (2, 2, 104, 'Analyst', 20);
INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated_weekly) VALUES (3, 3, 105, 'Coordinator', 30);
INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated_weekly) VALUES (4, 1, 102, 'Developer', 40);

UPDATE employees SET remote_work_status = TRUE WHERE employee_id = 101;
UPDATE employees SET office_room_number = '101A' WHERE employee_id = 102;
UPDATE departments SET safety_rating = 9 WHERE department_id = 1;
UPDATE projects SET technical_debt_score = 5 WHERE project_id = 1;
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;