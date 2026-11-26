DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO staff_user;
GRANT SELECT, INSERT, UPDATE ON employees TO staff_user;
GRANT SELECT, INSERT, UPDATE ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO staff_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO staff_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO staff_user;

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT SELECT ON task_comments TO report_user;
GRANT SELECT ON project_assignments TO report_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (500, 'Cloud Migration', '2023-01-01', 101, 'active');
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (501, 'Brand Revamp', '2023-02-01', 103, 'planned');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1000, 500, 'Setup Server', 3, 20, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1001, 500, 'Database Migration', 3, 40, 101);

INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2000, 1000, 'Initial phase completed', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2001, 1000, 'Waiting for network approval', 101);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (3000, 500, 101, 'Lead Architect', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (3001, 500, 102, 'Backend Developer', 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN report_to_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_days_per_week INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN signature_hash VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100)