DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hired_on DATE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1, '2020-01-15');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000, 1, '2021-03-22');
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2023-09-01', 101, 'Planning');
INSERT INTO project_tasks VALUES (1001, 501, 'Setup Kubernetes Cluster', 1, '2023-05-01 17:00:00');
INSERT INTO project_tasks VALUES (1002, 501, 'Migrate User DB', 2, '2023-06-15 17:00:00');
INSERT INTO task_comments VALUES (5001, 1001, 'Initial setup complete', 102, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (5002, 1001, 'Review pending', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9001, 501, 102, 'Backend Lead', 40);
INSERT INTO project_assignments VALUES (9002, 502, 101, 'Manager', 20);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE employees RENAME COLUMN hired_on TO join_date;
ALTER TABLE projects RENAME COLUMN status TO state;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_tasks RENAME COLUMN task_description TO description;
ALTER TABLE departments RENAME COLUMN office_location TO location;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN progress_pct SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN importance_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT false;
ALTER TABLE departments ALTER COLUMN dept_id SET DATA TYPE INTEGER;
ALTER TABLE employees ALTER COLUMN emp_id SET DATA TYPE INTEGER;
ALTER TABLE projects ALTER COLUMN proj_id SET DATA TYPE INTEGER;
ALTER TABLE project_tasks ALTER COLUMN task_id SET DATA TYPE INTEGER;
ALTER TABLE task_comments ALTER COLUMN comment_id SET DATA TYPE INTEGER;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DATA TYPE INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE projects ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE project_tasks ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE task_comments ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reactions VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);