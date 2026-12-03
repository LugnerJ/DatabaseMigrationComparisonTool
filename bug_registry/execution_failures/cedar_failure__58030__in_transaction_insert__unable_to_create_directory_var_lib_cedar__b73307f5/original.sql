DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_read_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    task_name VARCHAR(500),
    priority INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    deadline TIMESTAMP WITH TIME ZONE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON employee_details TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON project_milestones TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON project_members TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location_region VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;

INSERT INTO departments (dept_id, dept_name, budget, internal_code, location_region) VALUES (1, 'Engineering', 500000.00, 'ENG-001', 'North');
INSERT INTO departments (dept_id, dept_name, budget, internal_code, location_region) VALUES (2, 'Design', 200000.00, 'DSN-001', 'South');
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary_level, phone_number, emergency_contact) VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 5, '555-0101', 'Jane Doe');
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary_level, phone_number, emergency_contact) VALUES (102, 2, 'Alice', 'Smith', 'alice.smith@example.com', '2021-03-22', 4, '555-0102', 'Bob Smith');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_rank, budget_allocation) VALUES (1, 'Migration Alpha', '2023-01-01', '2023-12-31', 'Active', 101, 1, 50000.00);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, target_date, is_completed, description) VALUES (5001, 1, 'Phase One', '2023-06-01', TRUE, 'Initial setup');
INSERT INTO project_members (member_id, project_id, emp_id, role_description, assignment_date, hours_allocated) VALUES (1, 1, 102, 'Lead Designer', '2023-01-10', 120.50);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, estimated_hours, actual_hours, deadline, is_flagged, documentation_link) VALUES (1001, 1, 101, 'Cleanup DB', 1, 40.00, 35.50, '2023-05-01 17:00:00+00', FALSE, 'http://docs.internal');

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employee_details ALTER COLUMN salary_level SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN priority_rank SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0.00;