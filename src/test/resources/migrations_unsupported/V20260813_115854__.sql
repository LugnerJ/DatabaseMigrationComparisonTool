DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (2, 'SEO Audit', '2023-06-01', '2023-09-01', 'Planning', 2);
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (2, 1, 102, 'Developer');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1, 1, 'Setup VPC', 'Configure network settings', 101, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (2, 1, 'Migrate DB', 'Export and import production data', 102, '2023-03-15');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
INSERT INTO departments (dept_id, name, budget, location, internal_code, tax_id) VALUES (3, 'HR', 100000.00, 'Chicago', 'HR-001', 'TAX-999');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, address) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-05-10', 70000, '555-0101', '123 Maple St');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
DELETE FROM project_tasks WHERE due_date < '2023-01-01';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
REVOKE ALL ON departments FROM analyst_user;
GRANT SELECT (dept_id, name, location) ON departments TO analyst_user;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_name) VALUES (3, 'AI Research', '2024-01-01', '2024-12-31', 'Started', 1, 'Dr. Aris');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 1, '2023-07-01', 120000);
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (3, 3, 104, 'Researcher');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (3, 3, 'Literature Review', 'Summarize papers', 104, '2024-02-01', 40);
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(emp_id);
UPDATE projects SET documentation_url = 'https://wiki.company.com/projects/1' WHERE project_id = 1;
UPDATE projects SET documentation_url = 'https://wiki.company.com/projects/2' WHERE project_id = 2;
UPDATE projects SET documentation_url = 'https://wiki.company.com/projects/3' WHERE project_id = 3;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(10);
UPDATE employees SET badge_number = 'B' || emp_id;
ALTER TABLE projects RENAME COLUMN documentation_url TO wiki_link;
INSERT INTO departments (dept_id, name, budget, location, internal_code, tax_id) VALUES (4, 'IT', 300000.00, 'Austin', 'IT-001', 'TAX-888');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, badge_number) VALUES (105, 'Eve', 'White', 'eve@company.com', 4, '2023-08-01', 90000, 'B105');
UPDATE departments SET active_status = FALSE WHERE dept_id = 2;
DELETE FROM project_members WHERE role = 'Intern';
UPDATE project_tasks SET complexity_score = 5 WHERE estimated_hours > 20;
UPDATE project_tasks SET complexity_score = 2 WHERE estimated_hours <= 20;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Developer' WHERE emp_id = 102;
UPDATE employees SET job_title = 'HR Specialist' WHERE emp_id = 103;
UPDATE employees SET job_title = 'Lead Researcher' WHERE emp_id = 104;
UPDATE employees SET job_title = 'IT Admin' WHERE emp_id = 105;
ALTER TABLE projects ADD COLUMN owner_dept INTEGER REFERENCES departments(dept_id);
UPDATE projects SET owner_dept = 1 WHERE project_id = 1;
UPDATE projects SET owner_dept = 2 WHERE project_id = 2;
UPDATE projects SET owner_dept = 4 WHERE project_id = 3;
INSERT INTO projects (project_id, project_name, start_date, status, priority, owner_dept) VALUES (4, 'Hardware Upgrade', '2024-05-01', 'New', 3, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, badge_number, job_title) VALUES (106, 'Frank', 'Castle', 'frank@company.com', 4, '2023-09-01', 75000, 'B106', 'Systems Tech');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (4, 4, 106, 'Lead');
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, estimated_hours, complexity_score) VALUES (4, 4, 'Server Rack Installation', 'Install 5 racks', 106, '2024-06-01', 120, 10);
UPDATE employees SET salary = salary * 1.10 WHERE job_title LIKE '%Lead%';
UPDATE departments SET budget = budget * 1.2 WHERE name = 'IT';
DELETE FROM project_members WHERE member_id = 999;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE projects SET status = 'Active' WHERE project_id = 2;
UPDATE project_tasks SET description = 'Updated task details' WHERE task_id = 2;
UPDATE departments SET location = 'Dallas' WHERE dept_id = 4;
UPDATE employees SET address = '456 Oak St' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0202' WHERE emp_id = 105;
UPDATE employees SET salary = 92000 WHERE emp_id = 105;
UPDATE projects SET wiki_link = 'https://wiki.company.com/projects/4' WHERE project_id = 4;
INSERT INTO departments (dept_id, name, budget, location, internal_code, tax_id, active_status) VALUES (5, 'Legal', 200000.00, 'Seattle', 'LEG-001', 'TAX-777', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, badge_number, job_title) VALUES (107, 'Grace', 'Hopper', 'grace@company.com', 5, '2023-10-01', 150000, 'B107', 'Legal Counsel');
UPDATE project_tasks SET estimated_hours = 50 WHERE task_id = 3;
UPDATE project_tasks SET complexity_score = 7 WHERE task_id = 3;
UPDATE employees SET active = FALSE WHERE emp_id = 102;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-002' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'IT-002' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'LEG-002' WHERE dept_id = 5;