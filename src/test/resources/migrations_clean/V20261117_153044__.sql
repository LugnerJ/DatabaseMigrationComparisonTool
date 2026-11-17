DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_code CHAR(5)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE TABLE employee_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP,
    deadline TIMESTAMP,
    is_critical BOOLEAN,
    complexity_score INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT ON employees TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON employee_assignments TO developer_user;

ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employee_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

INSERT INTO departments (department_id, name, budget, location, established_date, department_code, active, internal_id) VALUES (1, 'Engineering', 500000, 'Building A', '2020-01-01', 'ENG01', TRUE, 'DEP-ENG-01');
INSERT INTO departments (department_id, name, budget, location, established_date, department_code, active, internal_id) VALUES (2, 'Marketing', 200000, 'Building B', '2021-05-15', 'MKT01', TRUE, 'DEP-MKT-01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title, phone_number, address) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2022-02-10', 1, 85000, 'Senior Engineer', '555-0101', '123 Maple St');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title, phone_number, address) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2022-03-20', 1, 90000, 'Lead Architect', '555-0102', '456 Oak Ave');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, department_id, status, description, category, budget_estimate) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 2, 1, 'In Progress', 'Migrating servers to cloud', 'Infrastructure', 100000);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, completed, details, weight) VALUES (1, 1, 'Phase 1 Complete', '2023-06-30', TRUE, 'Infrastructure audit', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, created_at, deadline, is_critical, complexity_score, notes, priority_level, reviewer_id) VALUES (1, 1, 'Refactor Auth', 1, '2023-02-01 09:00:00', '2023-03-01 17:00:00', TRUE, 8, 'Focus on OAuth2', 'High', 2);
INSERT INTO employee_assignments (assignment_id, employee_id, project_id, role, hours_allocated, start_date, performance_rating, is_remote) VALUES (1, 1, 1, 'Backend Dev', 40, '2023-01-01', 5, TRUE);

COMMIT;