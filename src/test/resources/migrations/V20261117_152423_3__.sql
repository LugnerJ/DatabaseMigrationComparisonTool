DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW(), TRUE);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, NOW(), TRUE);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 80000, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-15', 70000, 'Designer');
INSERT INTO projects VALUES (1, 'Alpha Project', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 101);
INSERT INTO tasks VALUES (1001, 1, 'Database Migration', 'Perform complex migration', 1, '2023-10-01 17:00:00');
INSERT INTO task_comments VALUES (5001, 1001, 101, 'Initial setup complete', NOW());
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Contributor', '2023-01-05');

INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, NOW(), TRUE);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, NOW(), TRUE);
INSERT INTO departments VALUES (5, 'Marketing', 'Building E', 150000.00, NOW(), TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-01-10', 60000, 'HR Manager');
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@company.com', 4, '2022-02-20', 90000, 'Sales Lead');
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@company.com', 5, '2022-03-30', 55000, 'Marketing Specialist');
INSERT INTO projects VALUES (2, 'Beta Project', '2023-02-01', '2023-11-01', 'PLANNED', 104);
INSERT INTO tasks VALUES (1002, 2, 'Marketing Campaign', 'Start social media ads', 2, '2023-09-01 09:00:00');
INSERT INTO tasks VALUES (1003, 2, 'Sales Forecast', 'Quarterly sales projections', 3, '2023-09-15 12:00:00');
INSERT INTO task_comments VALUES (5002, 1002, 105, 'Ad design ready', NOW());
INSERT INTO task_comments VALUES (5003, 1003, 104, 'Data collected', NOW());
INSERT INTO project_assignments VALUES (3, 2, 104, 'Lead', '2023-02-01');
INSERT INTO project_assignments VALUES (4, 2, 105, 'Member', '2023-02-10');

INSERT INTO departments VALUES (6, 'Operations', 'Building F', 400000.00, NOW(), TRUE);
INSERT INTO departments VALUES (7, 'Support', 'Building G', 120000.00, NOW(), TRUE);
INSERT INTO departments VALUES (8, 'Finance', 'Building H', 250000.00, NOW(), TRUE);
INSERT INTO employees VALUES (106, 'Frank', 'Fletcher', 'frank@company.com', 6, '2021-06-01', 75000, 'Ops Manager');
INSERT INTO employees VALUES (107, 'Grace', 'Green', 'grace@company.com', 7, '2022-07-01', 50000, 'Support Lead');
INSERT INTO employees VALUES (108, 'Henry', 'Hill', 'henry@company.com', 8, '2020-09-01', 95000, 'CFO');
INSERT INTO projects VALUES (3, 'Gamma Project', '2023-04-01', '2023-12-01', 'ACTIVE', 106);
INSERT INTO tasks VALUES (1004, 3, 'Inventory Audit', 'Verify stock levels', 1, '2023-08-01 10:00:00');
INSERT INTO tasks VALUES (1005, 3, 'Supplier Review', 'Assess vendors', 2, '2023-08-15 14:00:00');
INSERT INTO task_comments VALUES (5004, 1004, 106, 'Audit in progress', NOW());
INSERT INTO task_comments VALUES (5005, 1005, 106, 'Vendor list updated', NOW());
INSERT INTO project_assignments VALUES (5, 3, 106, 'Owner', '2023-04-01');
INSERT INTO project_assignments VALUES (6, 3, 107, 'Assessor', '2023-04-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_time TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_load INTEGER;