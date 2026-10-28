DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_developer_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    salary_grade VARCHAR(10)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employee_profiles(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employee_profiles(id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employee_profiles(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    department_id INTEGER REFERENCES departments(id),
    allocation_percentage INTEGER DEFAULT 100,
    is_primary BOOLEAN DEFAULT TRUE
);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Design', 'DSG'), ('Operations', 'OPS');

INSERT INTO employee_profiles (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1), ('Bob', 'Jones', 'bob@company.com', 2);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO junior_developer_user;
GRANT SELECT, INSERT ON task_comments TO junior_developer_user;

ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;

ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN address TEXT;
ALTER TABLE employee_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN skills TEXT;
ALTER TABLE employee_profiles ADD COLUMN bio TEXT;
ALTER TABLE employee_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN headcount_limit INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN audit_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(3);

ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN internal_flag BOOLEAN DEFAULT FALSE;