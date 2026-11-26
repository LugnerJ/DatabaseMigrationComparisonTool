DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON employees TO developer_user;

GRANT manager_role TO developer_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 2);

INSERT INTO projects (project_id, project_name, department_id, project_status) VALUES (101, 'Migration Alpha', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, department_id, project_status) VALUES (102, 'Redesign Beta', 2, 'Planning');

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1001, 101, 'Setup DB', 1, '2023-12-31');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1002, 101, 'Write Queries', 2, '2023-12-31');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1003, 102, 'Mockups', 3, '2024-01-15');

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (1, 1001, 'Starting database setup', 1);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (2, 1001, 'Database setup nearing completion', 2);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (501, 101, 1, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (502, 101, 2, 'Developer', 80);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (503, 102, 3, 'Designer', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN technical_notes TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;