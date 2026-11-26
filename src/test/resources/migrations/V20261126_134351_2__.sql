DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_head_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50),
    office_floor INT,
    building_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    role_title VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255),
    is_full_time BOOLEAN,
    employment_status VARCHAR(50),
    performance_rating INT,
    last_review_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    estimated_budget NUMERIC(15, 2),
    actual_spent NUMERIC(15, 2),
    client_name VARCHAR(255),
    project_type VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE,
    completion_percentage INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    task_complexity INT,
    estimated_hours INT,
    actual_hours INT,
    feedback_notes TEXT,
    category VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    is_urgent BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    access_level INT,
    joined_date DATE,
    allocation_percentage INT,
    is_primary_contact BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS github_repo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_description TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_role_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'New York', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Human Resources', 'Chicago', 150000.00, 'HR-002');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'San Francisco', 300000.00, 'MKT-003');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Senior Engineer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000.00, 'Software Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, role_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000.00, 'HR Manager');

INSERT INTO projects (owner_id, title, description, start_date, status, estimated_budget) VALUES (1, 'Cloud Migration', 'Migrate on-premise to AWS', '2023-01-01', 'In Progress', 200000.00);
INSERT INTO projects (owner_id, title, description, start_date, status, estimated_budget) VALUES (1, 'Security Audit', 'Review of internal systems', '2023-03-15', 'Planning', 50000.00);

INSERT INTO project_tasks (project_id, assigned_to, title, details, task_complexity) VALUES (1, 2, 'Setup VPC', 'Configure subnets and gateways', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, details, task_complexity) VALUES (1, 2, 'Database Migration', 'Migrate PostgreSQL instances', 8);

INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (1, 1, 'Ensure security groups are locked down.', 'Internal');
INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (2, 1, 'Schedule downtime during weekend.', 'Public');

INSERT INTO project_assignments (project_id, emp_id, role_in_project, allocation_percentage) VALUES (1, 2, 'Lead Developer', 100);
INSERT INTO project_assignments (project_id, emp_id, role_in_project, allocation_percentage) VALUES (2, 2, 'Consultant', 20);

COMMENT ON TABLE departments IS 'Stores organizational unit data';
COMMENT ON TABLE employees IS 'Stores staff member information';
COMMENT ON TABLE projects IS 'Stores active and completed project metadata';
COMMENT ON TABLE project_tasks IS 'Tracks specific units of work for projects';
COMMENT ON TABLE task_comments IS 'Tracks historical discussions per task';
COMMENT ON TABLE project_assignments IS 'Links employees to projects with roles';

SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;