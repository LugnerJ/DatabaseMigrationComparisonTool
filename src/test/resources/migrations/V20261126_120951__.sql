DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT ON employees TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;
GRANT SELECT, INSERT ON tasks TO junior_dev_user;
GRANT SELECT, INSERT ON task_comments TO junior_dev_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;

INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Engineering', 101, 500000.00, 'US-NY');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Marketing', 102, 250000.00, 'US-CA');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('HR', 103, 100000.00, 'US-TX');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Finance', 104, 300000.00, 'US-FL');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Research', 105, 750000.00, 'US-WA');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Sales', 106, 400000.00, 'US-IL');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Legal', 107, 150000.00, 'US-GA');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Operations', 108, 600000.00, 'US-CO');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('Design', 109, 200000.00, 'US-MA');
INSERT INTO departments (department_name, location_code, budget_allocation, regional_code) VALUES ('QA', 110, 180000.00, 'US-NC');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'j.smith@company.com', '2019-03-22', 72000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'b.johnson@company.com', '2021-06-10', 60000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Brown', 'a.brown@company.com', '2018-11-05', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Charlie', 'Davis', 'c.davis@company.com', '2022-02-28', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Eve', 'Wilson', 'e.wilson@company.com', '2020-09-12', 105000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (6, 'Frank', 'Miller', 'f.miller@company.com', '2017-04-19', 78000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (7, 'Grace', 'Taylor', 'g.taylor@company.com', '2023-01-05', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (8, 'Heidi', 'Anderson', 'h.anderson@company.com', '2019-08-30', 82000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (9, 'Ivan', 'Thomas', 'i.thomas@company.com', '2021-12-12', 70000);