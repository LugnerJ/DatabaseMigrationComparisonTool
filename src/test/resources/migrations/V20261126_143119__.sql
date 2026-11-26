DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority SMALLINT DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(emp_id),
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_manager;

GRANT SELECT ON departments TO app_user_analyst;
GRANT SELECT ON employees TO app_user_analyst;
GRANT SELECT ON projects TO app_user_analyst;
GRANT SELECT ON tasks TO app_user_analyst;
GRANT SELECT ON task_comments TO app_user_analyst;
GRANT SELECT ON project_assignments TO app_user_analyst;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building C', 150000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Johnson', 'bob@example.com', 88000);
INSERT INTO employees (dept_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 72000);

INSERT INTO projects (project_name, start_date) VALUES ('Database Migration', '2023-01-01');
INSERT INTO projects (project_name, start_date) VALUES ('Cloud Integration', '2023-06-01');

INSERT INTO tasks (proj_id, assigned_to, task_description, priority, status) VALUES (1, 1, 'Analyze legacy schema', 5, 'In Progress');
INSERT INTO tasks (proj_id, assigned_to, task_description, priority, status) VALUES (1, 2, 'Write migration scripts', 4, 'Pending');
INSERT INTO tasks (proj_id, assigned_to, task_description, priority, status) VALUES (2, 3, 'Deploy load balancer', 3, 'Open');

INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Initial analysis complete.', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Wait for stakeholder approval.', 2);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (2, 'Started writing SQL files.', 2);

INSERT INTO project_assignments (proj_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (proj_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Developer', 120);
INSERT INTO project_assignments (proj_id, emp_id, role_description, hours_allocated) VALUES (2, 3, 'Marketing Lead', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN status_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN emergency_procedure TEXT;
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN editor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN mailing_list VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_reproducible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50)