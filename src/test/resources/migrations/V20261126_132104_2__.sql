DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_start_date DATE,
    assignment_end_date DATE
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000, 'Developer');
INSERT INTO projects (project_code, project_name, start_date, status) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', 'In Progress');
INSERT INTO projects (project_code, project_name, start_date, status) VALUES ('PRJ-002', 'Marketing Campaign', '2023-02-01', 'Planning');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Refactor Database Schema', 1, 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Update API Documentation', 2, 20);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting the schema migration process today.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'I will assist with the table definitions.');
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start_date) VALUES (1, 1, 'Project Lead', '2023-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start_date) VALUES (1, 2, 'Backend Developer', '2023-01-01');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assignment_start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN emp_id TO id;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO family_name;
ALTER TABLE staff RENAME COLUMN email TO contact_email;
ALTER TABLE staff RENAME COLUMN hire_date TO joined_on;
ALTER TABLE staff RENAME COLUMN salary TO annual_pay;
ALTER TABLE staff RENAME COLUMN job_title TO designation;
ALTER TABLE projects RENAME TO initiative;
ALTER TABLE initiative RENAME COLUMN project_id TO id;
ALTER TABLE initiative RENAME COLUMN project_code TO code;
ALTER TABLE initiative RENAME COLUMN project_name TO title;
ALTER TABLE initiative RENAME COLUMN start_date TO commenced_on;
ALTER TABLE initiative RENAME COLUMN end_date TO deadline;
ALTER TABLE initiative RENAME COLUMN status TO state;
ALTER TABLE project_tasks RENAME TO work_items;
ALTER TABLE work_items RENAME COLUMN task_id TO id;
ALTER TABLE work_items RENAME COLUMN project_id TO initiative_id;
ALTER TABLE work_items RENAME COLUMN task_description TO summary;
ALTER TABLE work_items RENAME COLUMN assigned_to TO assignee_id;
ALTER TABLE work_items RENAME COLUMN due_date TO target_date;
ALTER TABLE work_items RENAME COLUMN estimated_hours TO time_budget;
ALTER TABLE task_comments RENAME TO item_feedback;
ALTER TABLE item_feedback RENAME COLUMN comment_id TO id;
ALTER TABLE item_feedback RENAME COLUMN task_id TO item_id;
ALTER TABLE item_feedback RENAME COLUMN author_id TO user_id;
ALTER TABLE item_feedback RENAME COLUMN comment_body TO content;
ALTER TABLE project_assignments RENAME TO team_memberships;
ALTER TABLE team_memberships RENAME COLUMN assignment_id TO id;
ALTER TABLE team_memberships RENAME COLUMN project_id TO initiative_id;
ALTER TABLE team_memberships RENAME COLUMN emp_id TO member_id;
ALTER TABLE team_memberships RENAME COLUMN role_description TO task_role;
ALTER TABLE departments RENAME COLUMN dept_id TO id;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE departments RENAME COLUMN office_location TO location;
ALTER TABLE departments RENAME COLUMN budget_allocation TO funds;
ALTER TABLE departments RENAME COLUMN is_active TO status_active;