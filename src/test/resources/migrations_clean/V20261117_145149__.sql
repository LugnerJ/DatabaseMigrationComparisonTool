DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE,
    salary_grade INTEGER,
    security_clearance_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login_at TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES user_profiles(id),
    priority_score INTEGER DEFAULT 0,
    start_date DATE NOT NULL,
    deadline_date DATE,
    is_archived BOOLEAN DEFAULT FALSE,
    project_metadata TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_points INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_alpha;

GRANT SELECT ON departments TO service_user_beta;
GRANT SELECT ON user_profiles TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);

ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(100);

INSERT INTO departments (name, code, manager_name, budget) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00);
INSERT INTO departments (name, code, manager_name, budget) VALUES ('Marketing', 'MKT', 'Bob Jones', 250000.00);
INSERT INTO departments (name, code, manager_name, budget) VALUES ('Sales', 'SLS', 'Charlie Brown', 300000.00);

INSERT INTO user_profiles (username, email, department_id, first_name, last_name) VALUES ('jsmith', 'jsmith@company.com', 1, 'John', 'Smith');
INSERT INTO user_profiles (username, email, department_id, first_name, last_name) VALUES ('dlee', 'dlee@company.com', 2, 'David', 'Lee');
INSERT INTO user_profiles (username, email, department_id, first_name, last_name) VALUES ('ewhite', 'ewhite@company.com', 3, 'Emily', 'White');

INSERT INTO projects (title, owner_id, start_date, priority_score) VALUES ('Alpha Phase', 1, '2023-01-01', 10);
INSERT INTO projects (title, owner_id, start_date, priority_score) VALUES ('Beta Phase', 2, '2023-06-01', 8);

INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_points) VALUES (1, 1, 'Design DB Schema', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_points) VALUES (1, 1, 'Implement Auth', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, complexity_points) VALUES (2, 2, 'Create Campaigns', 3);

CREATE INDEX idx_user_dept ON user_profiles(department_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_dept_code ON departments(code);