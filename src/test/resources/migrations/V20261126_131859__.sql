DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 75000);

INSERT INTO projects (proj_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (501, 'Alpha Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects (proj_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (502, 'Beta Platform', '2023-06-01', '2024-06-01', 2, 102);

INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, status, deadline, estimated_hours) VALUES (1001, 501, 'Database Schema', 101, 'Completed', '2023-02-01', 40);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, status, deadline, estimated_hours) VALUES (1002, 501, 'API Design', 102, 'In Progress', '2023-03-01', 80);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, status, deadline, estimated_hours) VALUES (1003, 502, 'Frontend Layout', 103, 'Pending', '2023-08-01', 60);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

COMMENT ON TABLE departments IS 'Organization department structure';
COMMENT ON TABLE employees IS 'Full employee roster';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE project_tasks IS 'Granular task items';