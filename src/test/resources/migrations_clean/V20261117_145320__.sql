DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;
GRANT SELECT ON task_comments TO project_viewer;
GRANT SELECT ON project_assignments TO project_viewer;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Building A', 100000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (101, 'Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (102, 'Beta', '2023-06-01', '2024-06-01', 2, 1);

INSERT INTO project_tasks (task_id, project_id, task_name, description, status, assigned_to, deadline) VALUES (1001, 101, 'Setup DB', 'Initialize migration', 'Done', 2, '2023-02-01 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, description, status, assigned_to, deadline) VALUES (1002, 101, 'Design UI', 'Create Wireframes', 'In Progress', 2, '2023-03-01 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, description, status, assigned_to, deadline) VALUES (1003, 102, 'Market Analysis', 'Research trends', 'Pending', 3, '2023-07-01 12:00:00');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 101, 1, 'Lead', 1000);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 101, 2, 'Developer', 2000);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 102, 3, 'Specialist', 500);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER DEFAULT 1;

UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 1;
UPDATE employees SET middle_name = 'James' WHERE employee_id = 2;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 3;

UPDATE projects SET status = 'Completed' WHERE project_id = 101;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, urgency_level) VALUES (1, 1001, 'Completed on time', 1, 1);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, urgency_level) VALUES (2, 1002, 'Delayed due to requirements', 2, 2);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, urgency_level) VALUES (3, 1003, 'Waiting for budget approval', 3, 3);

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_project_manager ON projects(manager_id);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 40;
ALTER TABLE task_comments ALTER COLUMN urgency_level SET DEFAULT 1;

ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN creation_log TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 5;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 3 WHERE department_id = 2;
UPDATE departments SET manager_id = 1 WHERE department_id = 3;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET job_title = 'Lead Developer' WHERE employee_id = 1;
UPDATE employees SET job_title = 'Junior Developer' WHERE employee_id = 2;
UPDATE employees SET job_title = 'Marketing Lead' WHERE employee_id = 3;

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN hidden_from_client BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;

UPDATE projects SET category = 'Internal' WHERE project_id = 101;
UPDATE projects SET category = 'External' WHERE project_id = 102;
UPDATE departments SET description = 'Core engineering teams' WHERE department_id = 1;
UPDATE departments SET description = 'All marketing activities' WHERE department_id = 2;
UPDATE departments SET description = 'Administrative work' WHERE department_id = 3;

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN tags TEXT;

UPDATE employees SET office_building = 'Building A' WHERE department_id = 1;
UPDATE employees SET office_building = 'Building B' WHERE department_id = 2;
UPDATE employees SET office_building = 'Building A' WHERE department_id = 3;

ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20) DEFAULT 'Pending';

UPDATE projects SET contract_id = 'C-001' WHERE project_id = 101;
UPDATE projects SET contract_id = 'C-002' WHERE project_id = 102;
UPDATE project_tasks SET phase_name = 'Sprint 1' WHERE task_id = 1001;
UPDATE project_tasks SET phase_name = 'Sprint 2' WHERE task_id = 1002;
UPDATE project_tasks SET phase_name = 'Preparation' WHERE task_id = 1003;