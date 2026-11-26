DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code CHAR(5),
    description TEXT,
    internal_ref_id INTEGER UNIQUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    performance_rating SMALLINT,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    address TEXT,
    city VARCHAR(50),
    zip_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    project_code VARCHAR(20) UNIQUE,
    technical_stack VARCHAR(500),
    documentation_url VARCHAR(1000)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level SMALLINT,
    assigned_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT manager_role TO developer_user;

INSERT INTO departments (name, budget, location, established_date, department_head, is_active, office_code, description, internal_ref_id)
VALUES ('Engineering', 500000.00, 'Building A', '2020-01-01', 'Alice Smith', TRUE, 'ENG01', 'Core software development', 101),
       ('Human Resources', 150000.00, 'Building B', '2020-02-01', 'Bob Jones', TRUE, 'HR001', 'People operations', 102),
       ('Marketing', 300000.00, 'Building C', '2020-03-01', 'Charlie Brown', TRUE, 'MKT01', 'Campaign management', 103),
       ('Sales', 400000.00, 'Building A', '2020-04-01', 'Diana Prince', TRUE, 'SAL01', 'Revenue generation', 104),
       ('Operations', 250000.00, 'Building B', '2020-05-01', 'Eve Adams', TRUE, 'OPS01', 'Supply chain logistics', 105);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title, performance_rating, phone_number, emergency_contact, address, city, zip_code)
VALUES ('John', 'Doe', 'j.doe@company.com', '2021-06-01', 85000, 1, 'Senior Developer', 5, '555-0101', 'Jane Doe', '123 Maple St', 'New York', '10001'),
       ('Jane', 'Smith', 'jane.s@company.com', '2021-07-15', 92000, 1, 'Tech Lead', 5, '555-0102', 'John Doe', '456 Oak Ave', 'New York', '10002'),
       ('Sam', 'Wilson', 's.wilson@company.com', '2022-01-10', 70000, 2, 'HR Specialist', 4, '555-0103', 'Mary Wilson', '789 Pine Rd', 'Chicago', '60601'),
       ('Linda', 'Carter', 'l.carter@company.com', '2022-03-20', 75000, 3, 'Marketing Manager', 4, '555-0104', 'Steve Rogers', '321 Elm St', 'Los Angeles', '90001'),
       ('Mike', 'Ross', 'm.ross@company.com', '2023-02-15', 65000, 4, 'Sales Associate', 3, '555-0105', 'Harvey Specter', '654 Birch Ln', 'Boston', '02108');

INSERT INTO projects (project_name, start_date, end_date, priority, budget_allocated, manager_id, status, project_code, technical_stack, documentation_url)
VALUES ('Project Alpha', '2023-01-01', '2023-12-31', 1, 100000, 2, 'In Progress', 'P-ALPHA', 'Java, Spring, PostgreSQL', 'https://wiki.dev/alpha'),
       ('Project Beta', '2023-02-01', '2023-11-30', 2, 80000, 2, 'Planning', 'P-BETA', 'Python, FastAPI, Redis', 'https://wiki.dev/beta'),
       ('Project Gamma', '2023-03-01', '2024-01-15', 3, 50000, 4, 'Active', 'P-GAMMA', 'JavaScript, React, Node', 'https://wiki.dev/gamma');

INSERT INTO project_tasks (project_id, task_name, description, estimated_hours, actual_hours, deadline, is_completed, complexity_level, assigned_by)
VALUES (1, 'Setup DB', 'Initialize schema', 20, 15, '2023-02-01', TRUE, 2, 2),
       (1, 'API Auth', 'Implement OAuth2', 40, 0, '2023-04-01', FALSE, 5, 2),
       (2, 'Scrape Data', 'Setup web scrapers', 60, 10, '2023-05-01', FALSE, 4, 2);

INSERT INTO project_assignments (project_id, emp_id, assigned_date, role_in_project, allocation_percentage, is_primary_lead, notes)
VALUES (1, 1, '2023-01-10', 'Backend Engineer', 100, FALSE, 'Primary contributor'),
       (1, 2, '2023-01-10', 'Lead', 50, TRUE, 'Overseeing technical architecture'),
       (2, 1, '2023-02-15', 'Lead', 50, TRUE, 'Research phase');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_assignment_role ON project_assignments(role_in_project);
CREATE INDEX idx_emp_salary ON employees(salary);
CREATE INDEX idx_project_priority ON projects(priority);
CREATE INDEX idx_task_is_completed ON project_tasks(is_completed);
CREATE INDEX idx_dept_head ON departments(department_head);
CREATE INDEX idx_emp_hire_date ON employees(hire_date);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_contact VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;