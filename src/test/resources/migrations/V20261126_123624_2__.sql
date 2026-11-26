DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS worker_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    rank_level INTEGER DEFAULT 1,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    profile_id INTEGER REFERENCES profiles(id),
    role_assignment VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES profiles(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES profiles(id),
    comment_text TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    assigned_date DATE,
    notes TEXT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT, UPDATE(bio) ON profiles TO worker_user;
GRANT SELECT ON projects TO worker_user;
GRANT SELECT ON project_members TO worker_user;
GRANT SELECT, UPDATE(is_completed) ON project_assignments TO worker_user;
GRANT SELECT, INSERT ON task_comments TO worker_user;

INSERT INTO departments (name, internal_code) VALUES ('Engineering', 'ENG-001'), ('Design', 'DSN-002'), ('Marketing', 'MKT-003'), ('HR', 'HRS-004'), ('Sales', 'SLS-005');

INSERT INTO profiles (username, email, department_id, rank_level) VALUES ('alice_eng', 'alice@company.com', 1, 5), ('bob_dsn', 'bob@company.com', 2, 3), ('charlie_mkt', 'charlie@company.com', 3, 2);

INSERT INTO projects (title, description, budget, status) VALUES ('Database Migration', 'Migrate to Postgres 16', 50000.00, 'in-progress'), ('UI Refresh', 'Update dashboard styles', 25000.00, 'planned');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup schemas', 1, 10), (1, 'Migrate data', 2, 20), (2, 'Design wireframes', 3, 15);

INSERT INTO project_assignments (task_id, assigned_date, notes) VALUES (1, '2023-10-01', 'High priority'), (2, '2023-10-02', 'Requires downtime'), (3, '2023-10-03', 'Initial draft');

ALTER TABLE profiles ALTER COLUMN bio TYPE TEXT;
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(60);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN internal_code TYPE VARCHAR(60);
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE profiles ALTER COLUMN is_verified SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_of_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS deadline DATE;
ALTER TABLE profiles ALTER COLUMN rank_level SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN role_assignment SET DEFAULT 'member';
ALTER TABLE task_comments ALTER COLUMN comment_text SET DEFAULT '';
ALTER TABLE project_assignments ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE profiles ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE project_members ALTER COLUMN role_assignment TYPE VARCHAR(200);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN notes TYPE VARCHAR(1000)