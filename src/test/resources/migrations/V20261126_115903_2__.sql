DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role_description VARCHAR(100),
    hours_allocated NUMERIC(5, 2),
    assigned_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Chicago', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2022-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2022-02-20', 92000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, dept_id) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1);
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed) VALUES (1001, 50, 'Setup Server', 'Configure AWS environment', 101, '2023-03-01', TRUE);
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed) VALUES (1002, 50, 'Database Migration', 'Migrate production DB', 102, '2023-04-01', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (50, 101, 'Lead Engineer', 40.00);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (50, 102, 'Database Admin', 35.00);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'HR', 'San Francisco', 150000.00, 'HR-SF-001');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (103, 'Alice', 'Brown', 'alice.b@company.com', 3, '2023-05-10', 70000.00, '555-0101');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, dept_id, manager_id) VALUES (51, 'Q3 Recruiting', '2023-07-01', '2023-09-30', 'Planned', 2, 3, 103);
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level) VALUES (1003, 51, 'Post Job Ads', 'Publish to LinkedIn', 103, '2023-07-15', FALSE, 2);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, is_remote) VALUES (51, 103, 'Recruiter', 20.00, TRUE);

ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;

UPDATE departments SET head_of_department = 'Mark Johnson' WHERE dept_id = 1;
UPDATE employees SET office_building = 'Building A' WHERE emp_id = 101;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 50;
UPDATE tasks SET review_status = 'Pending' WHERE task_id = 1002;
UPDATE project_assignments SET comments = 'Assigned for critical path' WHERE assignment_id = 1;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, head_of_department) VALUES (4, 'Legal', 'London', 400000.00, 'LG-LDN-001', 'Sarah Connor');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_building) VALUES (104, 'Bob', 'White', 'bob.w@company.com', 4, '2021-11-01', 95000.00, '555-0202', 'Building B');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, dept_id, manager_id, budget_estimate) VALUES (52, 'Audit 2023', '2023-10-01', '2023-12-01', 'Planning', 3, 4, 104, 50000.00);
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level, review_status) VALUES (1004, 52, 'Document Review', 'Verify all contracts', 104, '2023-11-15', FALSE, 5, 'None');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, is_remote, comments) VALUES (52, 104, 'Lead Auditor', 40.00, FALSE, 'High priority');

ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;

UPDATE departments SET active_status = TRUE WHERE dept_id = 4;
UPDATE employees SET emergency_contact = 'Jane Doe' WHERE emp_id = 101;
UPDATE projects SET progress_percentage = 15.50 WHERE project_id = 52;
UPDATE tasks SET category = 'Legal' WHERE task_id = 1004;
UPDATE project_assignments SET approval_date = '2023-09-01' WHERE assignment_id = 3;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, head_of_department, active_status) VALUES (5, 'Research', 'Tokyo', 750000.00, 'RS-TOK-001', 'Kenji Sato', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_building, emergency_contact) VALUES (105, 'Yuki', 'Tanaka', 'yuki.t@company.com', 5, '2023-06-01', 110000.00, '555-0303', 'Building C', 'Hiroshi Tanaka');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, dept_id, manager_id, budget_estimate, progress_percentage) VALUES (53, 'AI Prototype', '2023-08-01', '2024-08-01', 'Active', 1, 5, 105, 500000.00, 5.00);
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level, review_status, category) VALUES (1005, 53, 'Model Training', 'Train neural network', 105, '2024-01-01', FALSE, 10, 'Pending', 'Tech');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, is_remote, comments, approval_date) VALUES (53, 105, 'Lead Researcher', 50.00, TRUE, 'Critical research', '2023-08-15');

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);

UPDATE departments SET region = 'North America' WHERE dept_id = 1;
UPDATE employees SET skill_set = 'Java, SQL, AWS' WHERE emp_id = 101;
UPDATE projects SET tags = 'Infrastructure, Migration' WHERE project_id = 50;
UPDATE tasks SET effort_estimate_days = 10 WHERE task_id = 1001;
UPDATE project_assignments SET cost_center = 'CC-100' WHERE assignment_id = 1;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, head_of_department, active_status, region) VALUES (6, 'Operations', 'Berlin', 200000.00, 'OP-BER-001', 'Hans Mueller', TRUE, 'Europe');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_building, emergency_contact, skill_set) VALUES (106, 'Lina', 'Schmidt', 'lina.s@company.com', 6, '2023-02-01', 65000.00, '555-0404', 'Building D', 'Otto Schmidt', 'SAP, Logistics');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, dept_id, manager_id, budget_estimate, progress_percentage, tags) VALUES (54, 'Facility Upgrade', '2023-09-01', '2023-11-01', 'Active', 2, 6, 106, 100000.00, 20.00, 'Logistics, Safety');
INSERT INTO tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed, complexity_level, review_status, category, effort_estimate_days) VALUES (1006, 54, 'Safety Audit', 'Check fire escapes', 106, '2023-10-15', FALSE, 3, 'Pending', 'Facility', 5);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, is_remote, comments, approval_date, cost_center) VALUES (54, 106, 'Project Manager', 30.00, FALSE, 'Facility safety', '2023-09-05', 'CC-600');