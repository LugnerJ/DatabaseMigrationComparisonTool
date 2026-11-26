DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(200) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER NOT NULL REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    record_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    allocation_percentage INTEGER DEFAULT 100,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO projects (project_name, budget_allocated) VALUES ('Migration Alpha', 50000.00);
INSERT INTO company_departments (department_name, manager_id) VALUES ('Engineering', 1);
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Initial Setup');
INSERT INTO project_tasks (milestone_id, task_description) VALUES (1, 'Database Schema Design');

ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_milestones ADD COLUMN documentation_url TEXT;
ALTER TABLE project_milestones ADD COLUMN risk_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN;
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);