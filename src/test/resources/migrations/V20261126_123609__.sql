DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_code VARCHAR(10)
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);

INSERT INTO departments VALUES (1, 'Engineering', 'NYC', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'SF', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'CHI', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Finance', 'NYC', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Operations', 'SEA', 400000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 'Active', '555-0101', '123 Main St', TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 1, 'Active', '555-0102', '456 Oak St', TRUE);
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 'robert.b@example.com', '2019-11-10', 2, 'Active', '555-0103', '789 Pine St', TRUE);
INSERT INTO employees VALUES (104, 'Emily', 'Davis', 'emily.d@example.com', '2022-05-05', 3, 'Active', '555-0104', '321 Elm St', TRUE);
INSERT INTO employees VALUES (105, 'Michael', 'Wilson', 'mike.w@example.com', '2020-08-30', 4, 'Active', '555-0105', '654 Cedar St', TRUE);

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON employee_assignments TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_assignment_project ON employee_assignments(project_id);
CREATE INDEX idx_milestone_deadline ON project_milestones(deadline);
CREATE INDEX idx_dept_location ON departments(location_code);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_priority ON project_tasks(priority_code);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_dept_name ON departments(dept_name);