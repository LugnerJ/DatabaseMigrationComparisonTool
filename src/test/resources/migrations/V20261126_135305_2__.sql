DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    floor_number INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(50),
    zip_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    client_name VARCHAR(100),
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(20),
    severity_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget, floor_number) VALUES (1, 'Engineering', 'Building A', 500000.00, 1);
INSERT INTO departments (dept_id, dept_name, location, budget, floor_number) VALUES (2, 'Design', 'Building B', 250000.00, 2);
INSERT INTO departments (dept_id, dept_name, location, budget, floor_number) VALUES (3, 'Marketing', 'Building C', 300000.00, 3);
INSERT INTO departments (dept_id, dept_name, location, budget, floor_number) VALUES (4, 'Sales', 'Building A', 400000.00, 4);
INSERT INTO departments (dept_id, dept_name, location, budget, floor_number) VALUES (5, 'Human Resources', 'Building B', 150000.00, 5);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000.00, 'Designer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (104, 'David', 'Davis', 'david@company.com', 3, 70000.00, 'Marketer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (105, 'Eve', 'White', 'eve@company.com', 4, 80000.00, 'Sales Rep');

INSERT INTO projects (project_id, project_name, status, budget_allocated, lead_emp_id) VALUES (1, 'Cloud Migration', 'Active', 100000.00, 101);
INSERT INTO projects (project_id, project_name, status, budget_allocated, lead_emp_id) VALUES (2, 'New Web Portal', 'Planning', 75000.00, 102);
INSERT INTO projects (project_id, project_name, status, budget_allocated, lead_emp_id) VALUES (3, 'Mobile App UI', 'Active', 50000.00, 103);
INSERT INTO projects (project_id, project_name, status, budget_allocated, lead_emp_id) VALUES (4, 'Q4 Campaign', 'Planning', 40000.00, 104);
INSERT INTO projects (project_id, project_name, status, budget_allocated, lead_emp_id) VALUES (5, 'CRM Update', 'Active', 60000.00, 105);

INSERT INTO tasks (task_id, project_id, task_name, assigned_to, estimated_hours, severity_level) VALUES (1, 1, 'Architecture Design', 101, 40, 1);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, estimated_hours, severity_level) VALUES (2, 1, 'Database Setup', 102, 30, 2);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, estimated_hours, severity_level) VALUES (3, 2, 'UI Mockups', 103, 20, 3);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, estimated_hours, severity_level) VALUES (4, 3, 'Icon Design', 103, 15, 2);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, estimated_hours, severity_level) VALUES (5, 5, 'User Training', 105, 25, 1);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (2, 1, 102, 'Support');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (3, 2, 102, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (4, 3, 103, 'Designer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (5, 5, 105, 'Manager');

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);

UPDATE employees SET seniority_level = 5 WHERE salary > 90000;
UPDATE projects SET completion_percentage = 50 WHERE status = 'Active';
UPDATE tasks SET is_completed = TRUE WHERE actual_hours IS NOT NULL;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'HRS-05' WHERE dept_id = 5;

UPDATE employees SET emergency_contact = 'John Doe' WHERE emp_id = 101;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE emp_id = 102;
UPDATE employees SET emergency_contact = 'Jack Doe' WHERE emp_id = 103;
UPDATE employees SET emergency_contact = 'Jill Doe' WHERE emp_id = 104;
UPDATE employees SET emergency_contact = 'Jim Doe' WHERE emp_id = 105;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_assigned SET NOT NULL;

-- End of long migration script