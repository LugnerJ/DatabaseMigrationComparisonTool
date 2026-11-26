DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    headcount_limit INTEGER
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20),
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES users_profiles(id),
    status VARCHAR(50),
    budget_allocated INTEGER,
    project_code VARCHAR(20) UNIQUE,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    category VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users_profiles(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE,
    edited_at TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_id INTEGER REFERENCES project_tasks(id),
    assigned_user_id INTEGER REFERENCES users_profiles(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    note TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, code, description, headcount_limit) VALUES ('Engineering', 'ENG', 'Core software development', 50);
INSERT INTO departments (name, code, description, headcount_limit) VALUES ('Marketing', 'MKT', 'Campaigns and outreach', 20);
INSERT INTO departments (name, code, description, headcount_limit) VALUES ('Human Resources', 'HR', 'Staffing and culture', 10);
INSERT INTO departments (name, code, description, headcount_limit) VALUES ('Operations', 'OPS', 'Day to day logistics', 30);
INSERT INTO departments (name, code, description, headcount_limit) VALUES ('Finance', 'FIN', 'Accounts and audit', 15);

INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('alice_eng', 'alice@company.com', 'Alice', 'Engineer', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('bob_mkt', 'bob@company.com', 'Bob', 'Marketer', 2);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('charlie_hr', 'charlie@company.com', 'Charlie', 'Recruiter', 3);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('dave_ops', 'dave@company.com', 'Dave', 'Operator', 4);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('eve_fin', 'eve@company.com', 'Eve', 'Accountant', 5);

INSERT INTO projects (name, project_code, owner_id, budget_allocated) VALUES ('Migration Project', 'MP-001', 1, 50000);
INSERT INTO projects (name, project_code, owner_id, budget_allocated) VALUES ('Marketing Blast', 'MB-002', 2, 20000);
INSERT INTO projects (name, project_code, owner_id, budget_allocated) VALUES ('Hiring Drive', 'HD-003', 3, 10000);
INSERT INTO projects (name, project_code, owner_id, budget_allocated) VALUES ('Infrastructure Update', 'IU-004', 4, 150000);
INSERT INTO projects (name, project_code, owner_id, budget_allocated) VALUES ('Q4 Financial Report', 'FR-005', 5, 5000);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20) DEFAULT 'production';
ALTER TABLE project_tasks ADD COLUMN priority_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN internal_phone_number VARCHAR(15);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_log TEXT;

CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_dept_code ON departments(code);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_assignment_user ON project_assignments(assigned_user_id);
CREATE INDEX idx_department_id ON users_profiles(department_id);