DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    department_code CHAR(5),
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    is_full_time BOOLEAN,
    skills TEXT[],
    rating INTEGER,
    office_room VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50),
    budget_allocated INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    category VARCHAR(100),
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT,
    sequence_order INTEGER,
    target_date TIMESTAMP,
    completion_date TIMESTAMP,
    approver_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER REFERENCES tasks(id),
    instruction_notes TEXT,
    priority_level VARCHAR(20),
    created_by VARCHAR(100)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_role VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocated_percentage INTEGER,
    is_primary_assignment BOOLEAN,
    notes TEXT,
    last_verified_by VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;

INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 5000000, 'New York', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('HR', 1000000, 'Chicago', '2019-05-15');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);

ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE employees ALTER COLUMN is_full_time SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN comment_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ALTER COLUMN created_by SET DEFAULT 'system_admin';
ALTER TABLE project_assignments ALTER COLUMN is_primary_assignment SET DEFAULT FALSE;