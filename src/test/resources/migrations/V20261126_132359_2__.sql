DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address VARCHAR(200)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20),
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    difficulty_rating INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_per_week INTEGER,
    is_primary BOOLEAN DEFAULT FALSE,
    comments TEXT,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    supervisor_id INTEGER REFERENCES employees(employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;

INSERT INTO departments (department_id, department_name, location, budget, manager_name) VALUES (1, 'Engineering', 'New York', 500000.00, 'Alice Smith');
INSERT INTO departments (department_id, department_name, location, budget, manager_name) VALUES (2, 'HR', 'Chicago', 150000.00, 'Bob Jones');
INSERT INTO departments (department_id, department_name, location, budget, manager_name) VALUES (3, 'Marketing', 'Austin', 200000.00, 'Charlie Brown');
INSERT INTO departments (department_id, department_name, location, budget, manager_name) VALUES (4, 'Sales', 'Seattle', 300000.00, 'Diana Prince');
INSERT INTO departments (department_id, department_name, location, budget, manager_name) VALUES (5, 'Research', 'Boston', 450000.00, 'Edward Nigma');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 95000, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 105000, '2019-05-20');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (103, 'Mike', 'Ross', 'mike.ross@corp.com', 2, 80000, '2021-03-10');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (104, 'Rachel', 'Zane', 'rachel.zane@corp.com', 2, 85000, '2021-04-12');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (105, 'Harvey', 'Specter', 'harvey.s@corp.com', 4, 150000, '2015-08-01');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level, department_id, owner_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000, 'Active', 1, 1, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level, department_id, owner_id) VALUES (5002, 'HR Portal', '2023-02-01', '2023-06-30', 50000, 'Planning', 2, 2, 103);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level, department_id, owner_id) VALUES (5003, 'Marketing Campaign', '2023-03-01', '2023-09-01', 75000, 'Active', 3, 3, 105);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, difficulty_rating) VALUES (9001, 5001, 'Setup AWS', 101, '2023-02-15', 40, 35, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, difficulty_rating) VALUES (9002, 5001, 'Database Migrate', 102, '2023-03-01', 80, 70, 8);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, difficulty_rating) VALUES (9003, 5002, 'Requirement Gathering', 104, '2023-02-15', 20, 15, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours, difficulty_rating) VALUES (9004, 5003, 'Social Media Setup', 104, '2023-03-15', 10, 8, 2);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_per_week) VALUES (1, 5001, 101, 'Dev', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_per_week) VALUES (2, 5001, 102, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_per_week) VALUES (3, 5002, 103, 'Analyst', 20);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_per_week) VALUES (4, 5002, 104, 'Designer', 30);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_per_week) VALUES (5, 5003, 105, 'Consultant', 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN kpi_target VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_string VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN meeting_frequency VARCHAR(20);