DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code CHAR(5)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_rank INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    difficulty_level INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (2, 'Marketing', 'Building B', 250000.00, 'MKT01');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (3, 'Human Resources', 'Building C', 150000.00, 'HR001');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (4, 'Sales', 'Building D', 300000.00, 'SLS01');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (5, 'Finance', 'Building E', 200000.00, 'FIN01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_level) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2019-03-22', 72000.00, 2, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_level) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 65000.00, 1, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_level) VALUES (104, 'David', 'Davis', 'david@company.com', '2018-11-05', 95000.00, 5, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_level) VALUES (105, 'Eve', 'Evans', 'eve@company.com', '2022-02-20', 55000.00, 3, 1);
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, priority_rank, description) VALUES (1, 'Cloud Migration', '2023-01-01', 100000.00, 1, 'Migrating core services to AWS');
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, priority_rank, description) VALUES (2, 'Website Redesign', '2023-03-01', 50000.00, 2, 'Updating company landing page');
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, priority_rank, description) VALUES (3, 'Annual Audit', '2023-04-01', 20000.00, 3, 'External audit for FY2023');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, difficulty_level) VALUES (1001, 1, 101, 'Setup VPC environment', 40, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, difficulty_level) VALUES (1002, 1, 103, 'Migrate database schemas', 80, 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, difficulty_level) VALUES (1003, 2, 102, 'Design new UI components', 60, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, difficulty_level) VALUES (1004, 3, 104, 'Prepare financial statements', 120, 5);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'VPC configuration completed successfully');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1003, 102, 'Waiting for design assets');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1004, 104, 'Audit is ongoing');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (1, 1, 101, 'Project Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (2, 1, 103, 'Engineer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (3, 2, 102, 'Designer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (4, 3, 104, 'Financial Advisor');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'PLANNING';
ALTER TABLE projects ADD COLUMN department_owner INTEGER;
ALTER TABLE projects ADD COLUMN deadline TIMESTAMP;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN start_time TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN original_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN has_attachment BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;