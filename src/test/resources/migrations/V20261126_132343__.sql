DROP VIEW IF EXISTS active_projects;
DROP VIEW IF EXISTS engineering_staff;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS audit_log;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(10),
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    parent_dept_id INTEGER,
    is_internal BOOLEAN DEFAULT TRUE,
    head_count_limit INTEGER DEFAULT 100,
    active_flag BOOLEAN DEFAULT TRUE,
    internal_notes TEXT,
    office_building VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    contact_email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    status VARCHAR(50) DEFAULT 'Active',
    phone_number VARCHAR(20) DEFAULT '000-000-0000',
    emergency_contact VARCHAR(255),
    last_login TIMESTAMP,
    password_hash VARCHAR(255),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    preferred_name VARCHAR(100),
    work_hours_per_week INTEGER DEFAULT 40,
    remote_enabled BOOLEAN DEFAULT FALSE,
    active_flag BOOLEAN DEFAULT TRUE,
    internal_notes TEXT,
    last_comment TEXT,
    last_performance_review DATE,
    salary_grade INTEGER,
    last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    priority INTEGER DEFAULT 3,
    status VARCHAR(50) DEFAULT 'Planning',
    manager_id INTEGER,
    category VARCHAR(100) DEFAULT 'General',
    is_confidential BOOLEAN DEFAULT FALSE,
    budget_currency VARCHAR(3) DEFAULT 'USD',
    owner_dept_id INTEGER REFERENCES departments(department_id),
    created_by VARCHAR(100) DEFAULT 'system',
    updated_by VARCHAR(100) DEFAULT 'system',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_tags TEXT[],
    color_code VARCHAR(7) DEFAULT '#FFFFFF',
    budget_owner_id INTEGER NOT NULL REFERENCES employees(employee_id),
    last_audit_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active_flag BOOLEAN DEFAULT TRUE,
    internal_notes TEXT,
    last_comment TEXT,
    launch_date TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE,
    entry_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    active_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    priority_level INTEGER DEFAULT 3,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    is_urgent BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    category_id INTEGER,
    risk_factor INTEGER DEFAULT 1,
    last_updated_by VARCHAR(100) DEFAULT 'system',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    milestone_name VARCHAR(100),
    color_code VARCHAR(7) DEFAULT '#FFFFFF',
    blocker_task_id INTEGER,
    active_flag BOOLEAN DEFAULT TRUE,
    internal_notes TEXT,
    last_comment TEXT,
    complexity_score INTEGER DEFAULT 1
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100),
    ip_address VARCHAR(50),
    detail_text TEXT,
    active_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE notifications (
    notification_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level VARCHAR(20),
    link_url VARCHAR(500),
    active_flag BOOLEAN DEFAULT TRUE,
    notification_type VARCHAR(50) DEFAULT 'info'
);

CREATE ROLE manager_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO intern_user;
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT (project_id, project_name, status) ON projects TO intern_user;
GRANT SELECT ON audit_log TO intern_user;
GRANT SELECT, UPDATE ON notifications TO intern_user;

GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON project_members TO manager_role;
GRANT ALL PRIVILEGES ON notifications TO manager_role;
GRANT SELECT, INSERT ON audit_log TO manager_role;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_employee_email ON employees(contact_email);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

INSERT INTO audit_log (action_type, table_name, record_id, user_name) VALUES ('MIGRATION', 'SYSTEM', 0, 'admin')