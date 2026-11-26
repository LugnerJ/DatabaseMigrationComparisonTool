DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT SELECT ON tasks TO intern_user;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Berlin');
INSERT INTO departments VALUES (2, 'Design', 200000, 'Munich');
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 80000);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 75000);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 60000);
INSERT INTO projects VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (51, 'UI Refresh', '2023-06-01', '2023-09-01', 2);
INSERT INTO tasks VALUES (1000, 50, 'Setup Server', 1, 'In Progress', 101);
INSERT INTO tasks VALUES (1001, 50, 'Migrate Database', 2, 'Pending', 102);
INSERT INTO tasks VALUES (1002, 51, 'Redesign Logo', 3, 'Completed', 103);
INSERT INTO task_comments VALUES (1, 1000, 'Started server provisioning', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 1001, 'Waiting for permissions', 102, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 101, 50, 'Lead', 160);
INSERT INTO project_assignments VALUES (2, 102, 50, 'Developer', 160);
INSERT INTO project_assignments VALUES (3, 103, 51, 'Designer', 120);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visible_to_client BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;