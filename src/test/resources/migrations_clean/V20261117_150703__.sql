DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_documents;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS project_viewer_user;
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES company_departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    name VARCHAR(100) NOT NULL,
    sequence_order INT,
    phase_start_date DATE,
    phase_end_date DATE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_documents (
    document_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    filename VARCHAR(500) NOT NULL,
    file_path TEXT NOT NULL,
    mime_type VARCHAR(100),
    file_size_bytes BIGINT,
    uploaded_by VARCHAR(100),
    upload_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_title VARCHAR(100),
    is_internal BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    phase_id INT REFERENCES project_phases(phase_id),
    assigned_member_id INT REFERENCES project_members(member_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    completion_percentage INT DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer_user;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS difficulty_score INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS requires_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_ids INT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contact_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skill_level INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_id INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE project_documents ADD COLUMN IF NOT EXISTS checksum_hash VARCHAR(256);
ALTER TABLE project_documents ADD COLUMN IF NOT EXISTS access_level INT DEFAULT 1;
ALTER TABLE project_documents ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE project_documents ADD COLUMN IF NOT EXISTS version_number INT DEFAULT 1;
ALTER TABLE project_documents ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO company_departments (name, location, budget_limit) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (name, location, budget_limit) VALUES ('Research', 'Building B', 750000.00);
INSERT INTO company_departments (name, location, budget_limit) VALUES ('Human Resources', 'Building C', 200000.00);
INSERT INTO projects (title, description, start_date, status, priority, is_active) VALUES ('System Migration', 'Migrate legacy infrastructure', '2023-01-01', 'in-progress', 5, TRUE);
INSERT INTO projects (title, description, start_date, status, priority, is_active) VALUES ('Cloud Expansion', 'Setup new cloud regions', '2023-06-01', 'planned', 3, TRUE);
INSERT INTO project_phases (project_id, name, sequence_order) VALUES (1, 'Discovery', 1);
INSERT INTO project_phases (project_id, name, sequence_order) VALUES (1, 'Implementation', 2);
INSERT INTO project_members (project_id, full_name, email, role_title) VALUES (1, 'Alice Smith', 'alice@company.com', 'Lead Developer');
INSERT INTO project_members (project_id, full_name, email, role_title) VALUES (1, 'Bob Jones', 'bob@company.com', 'Systems Architect');
INSERT INTO project_tasks (phase_id, assigned_member_id, task_name, task_details, deadline) VALUES (1, 1, 'Data Backup', 'Perform full database backup', '2023-02-01 17:00:00+00');
INSERT INTO project_tasks (phase_id, assigned_member_id, task_name, task_details, deadline) VALUES (1, 2, 'Schema Audit', 'Review existing schema constraints', '2023-02-05 17:00:00+00');
INSERT INTO project_documents (project_id, filename, file_path, file_size_bytes) VALUES (1, 'architecture_plan.pdf', '/docs/arch.pdf', 102456);
INSERT INTO project_documents (project_id, filename, file_path, file_size_bytes) VALUES (1, 'risk_assessment.docx', '/docs/risk.docx', 56789);