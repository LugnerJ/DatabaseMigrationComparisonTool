DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority_rank INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_title VARCHAR(100),
    allocation_percentage REAL
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT ON TABLE departments TO app_reader;
GRANT SELECT ON TABLE employees TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE tasks TO app_reader;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (4, 'Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (5, 'Operations', 'Building E', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_level) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_level) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_level) VALUES (104, 'Diana', 'Evans', 'diana@company.com', 3, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_level) VALUES (105, 'Edward', 'Frank', 'edward@company.com', 4, 4);

INSERT INTO projects (project_id, project_name, manager_id, status, priority_rank) VALUES (1001, 'Cloud Migration', 101, 'active', 1);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_rank) VALUES (1002, 'Brand Refresh', 103, 'active', 2);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_rank) VALUES (1003, 'Audit Review', 105, 'pending', 3);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_rank) VALUES (1004, 'Workspace Reorg', 104, 'planning', 4);
INSERT INTO projects (project_id, project_name, manager_id, status, priority_rank) VALUES (1005, 'Efficiency Drive', 101, 'active', 1);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score, is_completed) VALUES (5001, 1001, 'Setup Database', 102, 8, TRUE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score, is_completed) VALUES (5002, 1001, 'Deploy Microservices', 101, 9, FALSE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score, is_completed) VALUES (5003, 1002, 'Design Logos', 103, 5, TRUE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score, is_completed) VALUES (5004, 1003, 'Collate Statements', 105, 7, FALSE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, complexity_score, is_completed) VALUES (5005, 1004, 'Coordinate Moves', 104, 6, FALSE);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5001, 'Completed on time', 101);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5002, 'Waiting for production access', 102);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5003, 'Client approved', 103);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5004, 'Missing Q3 data', 105);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5005, 'Need more boxes', 104);

INSERT INTO project_assignments (project_id, employee_id, role_title, allocation_percentage) VALUES (1001, 101, 'Lead', 100.0);
INSERT INTO project_assignments (project_id, employee_id, role_title, allocation_percentage) VALUES (1001, 102, 'Developer', 80.0);
INSERT INTO project_assignments (project_id, employee_id, role_title, allocation_percentage) VALUES (1002, 103, 'Designer', 100.0);
INSERT INTO project_assignments (project_id, employee_id, role_title, allocation_percentage) VALUES (1003, 105, 'Analyst', 50.0);
INSERT INTO project_assignments (project_id, employee_id, role_title, allocation_percentage) VALUES (1004, 104, 'Coordinator', 100.0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'FIN01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'OPS01' WHERE dept_id = 5;

UPDATE tasks SET severity_level = 'HIGH' WHERE complexity_score > 7;
UPDATE tasks SET severity_level = 'LOW' WHERE complexity_score <= 7;

UPDATE projects SET target_market = 'Domestic' WHERE project_id = 1001;
UPDATE projects SET target_market = 'Global' WHERE project_id = 1002;

UPDATE task_comments SET is_read = TRUE WHERE comment_id < 3;

UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id > 0;

UPDATE employees SET security_clearance_level = 1 WHERE emp_id = 101;
UPDATE employees SET security_clearance_level = 2 WHERE emp_id = 102;
UPDATE employees SET security_clearance_level = 3 WHERE emp_id = 103;
UPDATE employees SET security_clearance_level = 4 WHERE emp_id = 104;
UPDATE employees SET security_clearance_level = 5 WHERE emp_id = 105;

UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 1001;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1002;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 1003;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 1004;
UPDATE projects SET budget_estimate = 20000.00 WHERE project_id = 1005;

UPDATE departments SET head_of_dept_id = 101 WHERE dept_id = 1;
UPDATE departments SET head_of_dept_id = 103 WHERE dept_id = 2;
UPDATE departments SET head_of_dept_id = 104 WHERE dept_id = 3;
UPDATE departments SET head_of_dept_id = 105 WHERE dept_id = 4;
UPDATE departments SET head_of_dept_id = 102 WHERE dept_id = 5;

UPDATE tasks SET verification_status = 'PENDING' WHERE is_completed = FALSE;
UPDATE tasks SET verification_status = 'APPROVED' WHERE is_completed = TRUE;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_zone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN hours_spent REAL;
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;

UPDATE tasks SET hours_spent = 40.5 WHERE task_id = 5001;
UPDATE tasks SET hours_spent = 120.0 WHERE task_id = 5002;
UPDATE tasks SET hours_spent = 30.0 WHERE task_id = 5003;
UPDATE tasks SET hours_spent = 65.5 WHERE task_id = 5004;
UPDATE tasks SET hours_spent = 20.0 WHERE task_id = 5005;

UPDATE task_comments SET importance_rating = 5 WHERE comment_id = 1;
UPDATE task_comments SET importance_rating = 4 WHERE comment_id = 2;
UPDATE task_comments SET importance_rating = 3 WHERE comment_id = 3;
UPDATE task_comments SET importance_rating = 2 WHERE comment_id = 4;
UPDATE task_comments SET importance_rating = 1 WHERE comment_id = 5;

UPDATE projects SET technology_stack = 'Java, PostgreSQL, AWS' WHERE project_id = 1001;
UPDATE projects SET technology_stack = 'Adobe CC, React' WHERE project_id = 1002;
UPDATE projects SET technology_stack = 'Excel, SAP' WHERE project_id = 1003;
UPDATE projects SET technology_stack = 'Office365' WHERE project_id = 1004;
UPDATE projects SET technology_stack = 'Python, Tableau' WHERE project_id = 1005;

UPDATE departments SET audit_cycle_months = 12 WHERE dept_id = 1;
UPDATE departments SET audit_cycle_months = 6 WHERE dept_id = 2;
UPDATE departments SET audit_cycle_months = 12 WHERE dept_id = 3;
UPDATE departments SET audit_cycle_months = 3 WHERE dept_id = 4;
UPDATE departments SET audit_cycle_months = 24 WHERE dept_id = 5;

UPDATE tasks SET milestone_marker = TRUE WHERE task_id = 5002;
UPDATE tasks SET milestone_marker = TRUE WHERE task_id = 5004;