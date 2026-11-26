DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(512) NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2023-01-01', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2023-02-01', 1);
INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Database migration project', 'active');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Schema Design', 1, 'in_progress');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on the tables.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Looks good so far.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Documentation', 'todo');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (1, 'schema.sql', '/docs/schema.sql');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Builder', 'bob@company.com', '2023-03-01', 2);
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Testing', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Deployment', 'todo');
INSERT INTO projects (name, description, status) VALUES ('Research', 'Market analysis', 'planning');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Initial Report', 'todo');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Pending review');
INSERT INTO projects (name, description, status) VALUES ('Maintenance', 'Server updates', 'active');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Patching', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Verification', 'todo');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 1, 'SysAdmin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_attachments ADD COLUMN file_size INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_attachments ADD COLUMN upload_by INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_attachments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN urgency VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_by INTEGER REFERENCES employees(id);
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN website VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN language VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_attachments ADD COLUMN original_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimation_method VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mood_tag VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN server_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN iso_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER REFERENCES task_comments(id);
ALTER TABLE task_attachments ADD COLUMN storage_bucket VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN office_desk VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE task_attachments ADD COLUMN encryption_key VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50)