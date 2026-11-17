DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    email VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    last_updated TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(20)
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON department_staff TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

INSERT INTO employees (employee_id, first_name, last_name, hire_date, email) VALUES (1, 'John', 'Doe', '2020-01-01', 'john.doe@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, hire_date, email) VALUES (2, 'Jane', 'Smith', '2021-02-15', 'jane.smith@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, hire_date, email) VALUES (3, 'Alice', 'Johnson', '2019-05-20', 'alice.j@corp.com');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (10, 'Engineering', 'New York', 'ENG-001');
INSERT INTO department_staff (staff_id, dept_id, employee_id, role_title) VALUES (100, 10, 1, 'Lead Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, status, assigned_to) VALUES (9001, 500, 'Setup Server', '2023-02-01', 'COMPLETED', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, status, assigned_to) VALUES (9002, 500, 'Data Sync', '2023-03-01', 'IN-PROGRESS', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, status, assigned_to) VALUES (9003, 500, 'Testing', '2023-04-01', 'PENDING', 3);
INSERT INTO employees (employee_id, first_name, last_name, hire_date, email) VALUES (4, 'Robert', 'Brown', '2022-06-10', 'r.brown@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, hire_date, email) VALUES (5, 'Emily', 'Davis', '2021-11-11', 'e.davis@corp.com');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (20, 'Marketing', 'London', 'MKT-002');
INSERT INTO department_staff (staff_id, dept_id, employee_id, role_title) VALUES (101, 20, 2, 'Content Manager');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (501, 'Brand Refresh', '2023-06-01', '2023-12-01', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, status, assigned_to) VALUES (9004, 501, 'Draft Logo', '2023-07-01', 'COMPLETED', 4);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, status, assigned_to) VALUES (9005, 501, 'Social Media', '2023-08-01', 'IN-PROGRESS', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE department_staff ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN home_phone VARCHAR(20);