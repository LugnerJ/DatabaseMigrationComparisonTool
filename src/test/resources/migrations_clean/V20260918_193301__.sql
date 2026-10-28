DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS task_tracking CASCADE;
DROP TABLE IF EXISTS performance_reviews CASCADE;
DROP TABLE IF EXISTS salary_history CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS reporting_user;
DROP SCHEMA IF EXISTS audit_schema CASCADE;
DROP SCHEMA IF EXISTS hr_schema CASCADE;
DROP SCHEMA IF EXISTS project_schema CASCADE;

CREATE SCHEMA audit_schema;
CREATE SCHEMA hr_schema;
CREATE SCHEMA project_schema;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE hr_schema.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00 CHECK (budget >= 0),
    manager_id INTEGER,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES hr_schema.departments(department_id),
    position_title VARCHAR(150),
    employment_status VARCHAR(50) DEFAULT 'active',
    salary NUMERIC(12, 2) CHECK (salary > 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.salary_history (
    salary_history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES hr_schema.employees(employee_id),
    previous_salary NUMERIC(12, 2),
    new_salary NUMERIC(12, 2) CHECK (new_salary > 0),
    change_reason VARCHAR(255),
    effective_date DATE NOT NULL,
    changed_by VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_schema.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    department_id INTEGER REFERENCES hr_schema.departments(department_id),
    project_status VARCHAR(50) DEFAULT 'planning',
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00 CHECK (budget >= 0),
    project_lead_id INTEGER REFERENCES hr_schema.employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_schema.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project_schema.projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES hr_schema.employees(employee_id),
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE project_schema.task_tracking (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project_schema.projects(project_id),
    assigned_to INTEGER REFERENCES hr_schema.employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(50) DEFAULT 'pending',
    priority_level VARCHAR(20) DEFAULT 'medium',
    estimated_hours NUMERIC(8, 2) CHECK (estimated_hours > 0),
    actual_hours NUMERIC(8, 2) CHECK (actual_hours >= 0),
    due_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES hr_schema.employees(employee_id),
    reviewer_id INTEGER REFERENCES hr_schema.employees(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    overall_rating NUMERIC(3, 2) CHECK (overall_rating >= 1.0 AND overall_rating <= 5.0),
    performance_summary TEXT,
    strengths TEXT,
    areas_for_improvement TEXT,
    goals_for_next_period TEXT,
    review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_schema.audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    affected_row_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

CREATE TABLE audit_schema.user_permissions (
    permission_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    can_read BOOLEAN DEFAULT FALSE,
    can_insert BOOLEAN DEFAULT FALSE,
    can_update BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    can_execute BOOLEAN DEFAULT FALSE,
    permission_granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_revoked_date TIMESTAMP,
    granted_by VARCHAR(100)
);

CREATE TABLE audit_schema.role_permissions (
    role_permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    schema_name VARCHAR(100) NOT NULL,
    can_read BOOLEAN DEFAULT FALSE,
    can_insert BOOLEAN DEFAULT FALSE,
    can_update BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_name, schema_name)
);

GRANT USAGE ON SCHEMA hr_schema TO app_user;
GRANT USAGE ON SCHEMA project_schema TO app_user;
GRANT USAGE ON SCHEMA audit_schema TO app_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA hr_schema TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA project_schema TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO app_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA hr_schema TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA project_schema TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA audit_schema TO app_user;

GRANT USAGE ON SCHEMA audit_schema TO audit_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA audit_schema TO audit_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA audit_schema TO audit_user;

GRANT USAGE ON SCHEMA hr_schema TO reporting_user;
GRANT USAGE ON SCHEMA project_schema TO reporting_user;
GRANT USAGE ON SCHEMA audit_schema TO reporting_user;

GRANT SELECT ON ALL TABLES IN SCHEMA hr_schema TO reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA project_schema TO reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO reporting_user;

CREATE INDEX idx_employees_department_id ON hr_schema.employees(department_id);
CREATE INDEX idx_employees_email ON hr_schema.employees(email);
CREATE INDEX idx_salary_history_employee_id ON hr_schema.salary_history(employee_id);
CREATE INDEX idx_projects_department_id ON project_schema.projects(department_id);
CREATE INDEX idx_projects_project_lead_id ON project_schema.projects(project_lead_id);
CREATE INDEX idx_project_assignments_project_id ON project_schema.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_schema.project_assignments(employee_id);
CREATE INDEX idx_task_tracking_project_id ON project_schema.task_tracking(project_id);
CREATE INDEX idx_task_tracking_assigned_to ON project_schema.task_tracking(assigned_to);
CREATE INDEX idx_performance_reviews_employee_id ON hr_schema.performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer_id ON hr_schema.performance_reviews(reviewer_id);
CREATE INDEX idx_audit_logs_table_name ON audit_schema.audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_schema.audit_logs(change_timestamp);

INSERT INTO audit_schema.role_permissions (role_name, schema_name, can_read, can_insert, can_update, can_delete) VALUES 
('app_user', 'hr_schema', TRUE, TRUE, TRUE, FALSE),
('app_user', 'project_schema', TRUE, TRUE, TRUE, FALSE),
('app_user', 'audit_schema', TRUE, FALSE, FALSE, FALSE),
('audit_user', 'audit_schema', TRUE, TRUE, FALSE, FALSE),
('reporting_user', 'hr_schema', TRUE, FALSE, FALSE, FALSE),
('reporting_user', 'project_schema', TRUE, FALSE, FALSE, FALSE),
('reporting_user', 'audit_schema', TRUE, FALSE, FALSE, FALSE);

INSERT INTO audit_schema.user_permissions (username, can_read, can_insert, can_update, can_delete, can_execute, granted_by) VALUES 
('app_user', TRUE, TRUE, TRUE, FALSE, FALSE, 'postgres'),
('audit_user', TRUE, TRUE, FALSE, FALSE, FALSE, 'postgres'),
('reporting_user', TRUE, FALSE, FALSE, FALSE, TRUE, 'postgres');