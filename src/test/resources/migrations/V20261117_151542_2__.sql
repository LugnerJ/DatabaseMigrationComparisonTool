DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'open',
    due_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER DEFAULT 0,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, UPDATE ON project_assignments TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Design', 'DES'), ('Marketing', 'MKT'), ('Human Resources', 'HR'), ('Finance', 'FIN');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 85000.00), ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-15', 75000.00), ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-06-20', 70000.00);

INSERT INTO projects (title, budget, start_date, department_id) VALUES ('Core System Upgrade', 500000.00, '2023-01-01', 1), ('Website Redesign', 150000.00, '2023-02-01', 2);

INSERT INTO project_tasks (project_id, title, description, due_date) VALUES (1, 'Database Migration', 'Migrate from legacy to PG', '2023-06-01'), (1, 'API Security', 'Implement OAuth2', '2023-07-01'), (2, 'Logo Creation', 'Design new branding', '2023-04-01');

INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40), (2, 2, 80), (3, 3, 20);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Starting the migration process.'), (2, 2, 'Researching best practices for OAuth2.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 100000.00;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER DEFAULT 50;
ALTER TABLE projects ADD COLUMN region VARCHAR(50) DEFAULT 'Global';
ALTER TABLE project_tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE projects ADD COLUMN storage_bucket_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN mailing_list_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_deadline DATE;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_subsidized BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(500)