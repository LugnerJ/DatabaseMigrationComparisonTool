DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    status_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    team_id INTEGER PRIMARY KEY,
    member_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    joined_at DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage DECIMAL(5, 2),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON team_members TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'US-WEST', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation) VALUES (2, 'HR', 'US-EAST', 1000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_grade, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 3, 'Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, status_code) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1, 'IN_PROGRESS');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (9001, 5001, 'Setup environment', 102, '2023-06-01 09:00:00+00', 40.00, 35.50);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (1, 9001, 101, 'Good progress on the infrastructure.');
INSERT INTO team_members (team_id, member_id, role_name, joined_at) VALUES (1, 101, 'Team Lead', '2020-01-15');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, allocation_percentage, is_lead) VALUES (1, 5001, 102, 100.00, TRUE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE team_members ADD COLUMN skills_tag TEXT;
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE team_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE team_members ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_logged_total DECIMAL(10, 2);
ALTER TABLE project_assignments ADD COLUMN billing_rate DECIMAL(10, 2);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);