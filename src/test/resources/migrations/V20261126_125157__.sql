DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    budget INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    estimated_hours INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    task_id INT REFERENCES project_tasks(task_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO dev_user;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN national_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN office_capacity INT;
ALTER TABLE departments ADD COLUMN head_of_department_id INT;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 50000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-02-15', 60000);
INSERT INTO departments (dept_id, dept_name, location) VALUES (10, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (20, 'Sales', 'Building B');
INSERT INTO projects (project_id, project_name, dept_id, start_date, budget) VALUES (100, 'Migration X', 10, '2023-01-01', 100000);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (500, 100, 'Database Cleanup', 1);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, role_name) VALUES (1000, 1, 500, 'Lead');
INSERT INTO employee_details (detail_id, employee_id, city) VALUES (1, 1, 'New York');
INSERT INTO employee_details (detail_id, employee_id, city) VALUES (2, 2, 'Chicago');