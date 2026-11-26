DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    tags VARCHAR(500),
    notes TEXT,
    milestone_count INTEGER,
    risk_level VARCHAR(20),
    documentation_url VARCHAR(500)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    is_billable BOOLEAN,
    description TEXT,
    feedback TEXT,
    last_updated TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    joined_date DATE,
    assignment_type VARCHAR(50),
    is_primary BOOLEAN,
    notes TEXT,
    review_cycle VARCHAR(50),
    performance_rating INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (1, 'Engineering', 'New York', 500000.00, 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (2, 'HR', 'London', 200000.00, 'HR-002');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'Marketing', 'Berlin', 350000.00, 'MKT-003');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (4, 'Sales', 'Paris', 450000.00, 'SLS-004');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (5, 'Finance', 'Tokyo', 600000.00, 'FIN-005');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-02', 2, 'HR Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-05-10', 3, 'Marketing Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title) VALUES (105, 'Evan', 'Wright', 'evan@company.com', '2023-08-14', 4, 'Sales Associate');

INSERT INTO projects (project_id, project_name, start_date, status, owner_id, department_id, risk_level) VALUES (1, 'Cloud Migration', '2023-01-01', 'In Progress', 101, 1, 'Low');
INSERT INTO projects (project_id, project_name, start_date, status, owner_id, department_id, risk_level) VALUES (2, 'HR System Update', '2023-02-15', 'Planning', 103, 2, 'Medium');
INSERT INTO projects (project_id, project_name, start_date, status, owner_id, department_id, risk_level) VALUES (3, 'Brand Revamp', '2023-04-01', 'Active', 104, 3, 'High');

INSERT INTO tasks (task_id, project_id, task_name, assigned_to, status, complexity_score) VALUES (501, 1, 'API Refactoring', 102, 'Ongoing', 8);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, status, complexity_score) VALUES (502, 1, 'DB Schema Update', 101, 'Completed', 5);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, status, complexity_score) VALUES (503, 2, 'Compliance Review', 103, 'Not Started', 3);

INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (1, 101, 'Lead', 100);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (1, 102, 'Developer', 80);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (2, 103, 'Coordinator', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary_band INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_tasks_planned INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;

UPDATE departments SET description = 'Main engineering operations hub' WHERE dept_id = 1;
UPDATE employees SET salary = 95000 WHERE emp_id = 101;
UPDATE projects SET tags = 'Infrastructure, Cloud, Core' WHERE project_id = 1;
UPDATE tasks SET description = 'Clean up legacy code' WHERE task_id = 501;
UPDATE project_assignments SET notes = 'Primary resource' WHERE project_id = 1 AND emp_id = 101;

SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM tasks WHERE complexity_score > 5;
SELECT * FROM project_assignments WHERE allocation_percentage >= 50;

-- End of migration logic --