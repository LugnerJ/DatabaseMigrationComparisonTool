DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_base;
DROP USER IF EXISTS application_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location_city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE users_base (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    office_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_base(user_id),
    priority_rank INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_base(user_id),
    assigned_role VARCHAR(50),
    allocation_percentage INTEGER,
    entry_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_base(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    priority_level INTEGER,
    category_label VARCHAR(30)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_base TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;

INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_limit) VALUES (1, 'Engineering', 'ENG', 'Berlin', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_limit) VALUES (2, 'Marketing', 'MKT', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_limit) VALUES (3, 'Sales', 'SLS', 'New York', 300000.00);

INSERT INTO users_base (username, email, first_name, last_name, role_level, office_id) VALUES ('alice_dev', 'alice@company.com', 'Alice', 'Smith', 5, 1);
INSERT INTO users_base (username, email, first_name, last_name, role_level, office_id) VALUES ('bob_mkt', 'bob@company.com', 'Bob', 'Jones', 3, 2);

INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_rank, status_code) VALUES ('Global Expansion', '2024-01-01', '2024-12-31', 1, 1, 'ACTIVE');
INSERT INTO projects (project_name, start_date, end_date, manager_id, priority_rank, status_code) VALUES ('Website Redesign', '2024-03-15', '2024-09-30', 1, 2, 'PLANNED');

INSERT INTO project_members (project_id, user_id, assigned_role, allocation_percentage) VALUES (1, 1, 'Lead Developer', 100);
INSERT INTO project_members (project_id, user_id, assigned_role, allocation_percentage) VALUES (1, 2, 'Content Strategist', 50);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, complexity_score, priority_level) VALUES (1, 'Database Schema Setup', 1, '2024-02-01 17:00:00', 40, 8, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, complexity_score, priority_level) VALUES (1, 'API Documentation', 1, '2024-02-15 17:00:00', 20, 5, 2);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE users_base ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_base ADD COLUMN date_of_birth DATE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE users_base ADD COLUMN skills_summary TEXT;
ALTER TABLE users_base ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users_base ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_base ADD COLUMN display_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags_array VARCHAR(50)[];
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE departments ADD COLUMN founding_year INTEGER;
ALTER TABLE project_members ADD COLUMN work_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);