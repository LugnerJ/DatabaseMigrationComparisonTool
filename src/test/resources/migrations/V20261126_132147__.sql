DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50),
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_name VARCHAR(100)
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 95000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 1, 105000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2021-03-10', 2, 80000, 'Marketing Specialist');
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Database Migration', 'Migrate to PostgreSQL', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, department_id, priority_level) VALUES ('Q3 Campaign', 'Summer marketing push', '2023-06-01', 2, 2);
INSERT INTO project_tasks (project_id, title, estimated_hours, status, due_date) VALUES (1, 'Schema Design', 20, 'Completed', '2023-02-01');
INSERT INTO project_tasks (project_id, title, estimated_hours, status, due_date) VALUES (1, 'Data Import', 40, 'In Progress', '2023-03-01');
INSERT INTO project_tasks (project_id, title, estimated_hours, status, due_date) VALUES (2, 'Copywriting', 15, 'Pending', '2023-07-01');
INSERT INTO project_assignments (employee_id, project_id, assigned_date, role_name) VALUES (1, 1, '2023-01-02', 'Lead');
INSERT INTO project_assignments (employee_id, project_id, assigned_date, role_name) VALUES (2, 1, '2023-01-02', 'Developer');
INSERT INTO project_assignments (employee_id, project_id, assigned_date, role_name) VALUES (3, 2, '2023-06-05', 'Coordinator');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees RENAME COLUMN job_title TO "role";
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE company_projects RENAME COLUMN title TO project_name;
ALTER TABLE company_projects RENAME TO projects;
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN secret_code VARCHAR(50);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT '';
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_hours INTEGER;
ALTER TABLE departments ALTER COLUMN region SET DEFAULT 'Global';
ALTER TABLE employees ALTER COLUMN address SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN budget_limit SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN reviewer_id SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN work_hours SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ALTER COLUMN active_flag SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN birth_date SET DEFAULT '1900-01-01';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE project_tasks ALTER COLUMN difficulty_level SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN audit_trail SET DEFAULT 'Initial';
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE departments ALTER COLUMN head_of_dept SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN emergency_contact SET DEFAULT 'None';
ALTER TABLE projects ALTER COLUMN sponsor_id SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN tags SET DEFAULT '';
ALTER TABLE project_assignments ALTER COLUMN skills_required SET DEFAULT 'Basic';
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN passport_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ALTER COLUMN floor_number SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN passport_id SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN client_ref SET DEFAULT 'Internal';
ALTER TABLE project_tasks ALTER COLUMN task_type SET DEFAULT 'Development';
ALTER TABLE project_assignments ALTER COLUMN access_level SET DEFAULT 'Read';
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE departments ALTER COLUMN operational_hours SET DEFAULT '9-5';
ALTER TABLE employees ALTER COLUMN language_skill SET DEFAULT 'English';
ALTER TABLE projects ALTER COLUMN risk_rating SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN sub_project_id SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN team_id SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_score INTEGER;
ALTER TABLE departments ALTER COLUMN legacy_system_id SET DEFAULT 'None';
ALTER TABLE employees ALTER COLUMN vacation_days SET DEFAULT 20;
ALTER TABLE projects ALTER COLUMN cost_center SET DEFAULT 'General';
ALTER TABLE project_tasks ALTER COLUMN milestone_date SET DEFAULT '2099-12-31';
ALTER TABLE project_assignments ALTER COLUMN performance_score SET DEFAULT 0