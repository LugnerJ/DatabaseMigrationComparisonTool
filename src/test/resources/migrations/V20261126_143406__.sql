DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP SEQUENCE IF EXISTS departments_department_id_seq;
DROP SEQUENCE IF EXISTS employees_employee_id_seq;
DROP SEQUENCE IF EXISTS projects_project_id_seq;
DROP SEQUENCE IF EXISTS project_tasks_task_id_seq;
DROP SEQUENCE IF EXISTS project_members_member_id_seq;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE SEQUENCE departments_department_id_seq;
CREATE SEQUENCE employees_employee_id_seq;
CREATE SEQUENCE projects_project_id_seq;
CREATE SEQUENCE project_tasks_task_id_seq;
CREATE SEQUENCE project_members_member_id_seq;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY DEFAULT nextval('departments_department_id_seq'),
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY DEFAULT nextval('employees_employee_id_seq'),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY DEFAULT nextval('projects_project_id_seq'),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    status VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY DEFAULT nextval('project_members_member_id_seq'),
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY DEFAULT nextval('project_tasks_task_id_seq'),
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1, 'Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title, manager_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-10', 70000, 1, 'Developer', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (101, 'Alpha Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status) VALUES (102, 'Beta Refactor', '2023-06-01', '2024-06-01', 1, 2, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1001, 101, 'Setup DB', 2, '2023-02-01', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1002, 101, 'Write Queries', 2, '2023-03-01', 40);
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (2, 101, 2, 'Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blockers_reason TEXT;
ALTER TABLE departments RENAME COLUMN internal_code TO dept_code;
ALTER TABLE projects ADD COLUMN metadata_notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP