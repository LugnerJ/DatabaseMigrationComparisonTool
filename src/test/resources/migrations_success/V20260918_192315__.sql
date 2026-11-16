DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS time_tracking CASCADE;
DROP TABLE IF EXISTS performance_reviews CASCADE;
DROP TABLE IF EXISTS salary_records CASCADE;
DROP TABLE IF EXISTS leave_requests CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    budget_allocation NUMERIC(15, 2) CHECK (budget_allocation >= 0),
    manager_contact VARCHAR(255),
    established_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    job_title VARCHAR(150) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    salary_base NUMERIC(12, 2) CHECK (salary_base > 0),
    is_manager BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    expected_end_date DATE,
    actual_end_date DATE,
    project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    budget_allocated NUMERIC(15, 2) CHECK (budget_allocated > 0),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    estimated_hours NUMERIC(8, 2) CHECK (estimated_hours > 0),
    actual_hours NUMERIC(8, 2),
    role_on_project VARCHAR(100),
    allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id)
);

CREATE TABLE time_tracking (
    tracking_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) CHECK (hours_worked > 0 AND hours_worked <= 24),
    work_description TEXT,
    billable BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id, work_date)
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    reviewer_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_rating NUMERIC(3, 1) CHECK (performance_rating >= 1 AND performance_rating <= 5),
    communication_rating NUMERIC(3, 1) CHECK (communication_rating >= 1 AND communication_rating <= 5),
    teamwork_rating NUMERIC(3, 1) CHECK (teamwork_rating >= 1 AND teamwork_rating <= 5),
    technical_rating NUMERIC(3, 1) CHECK (technical_rating >= 1 AND technical_rating <= 5),
    overall_comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_records (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    salary_amount NUMERIC(12, 2) NOT NULL CHECK (salary_amount > 0),
    bonus_amount NUMERIC(12, 2) DEFAULT 0 CHECK (bonus_amount >= 0),
    deductions NUMERIC(12, 2) DEFAULT 0 CHECK (deductions >= 0),
    salary_period_start DATE NOT NULL,
    salary_period_end DATE NOT NULL,
    payment_date DATE NOT NULL,
    is_paid BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE leave_requests (
    leave_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    leave_start_date DATE NOT NULL,
    leave_end_date DATE NOT NULL,
    leave_type VARCHAR(50) NOT NULL CHECK (leave_type IN ('VACATION', 'SICK', 'PERSONAL', 'SABBATICAL', 'UNPAID')),
    leave_reason TEXT,
    approval_status VARCHAR(50) DEFAULT 'PENDING' CHECK (approval_status IN ('PENDING', 'APPROVED', 'REJECTED', 'CANCELLED')),
    approved_by_employee_id INTEGER REFERENCES employees(employee_id),
    approval_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    can_select BOOLEAN DEFAULT false,
    can_insert BOOLEAN DEFAULT false,
    can_update BOOLEAN DEFAULT false,
    can_delete BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_name, table_name)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_time_tracking_employee ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_project ON time_tracking(project_id);
CREATE INDEX idx_time_tracking_date ON time_tracking(work_date);
CREATE INDEX idx_reviews_employee ON performance_reviews(employee_id);
CREATE INDEX idx_reviews_reviewer ON performance_reviews(reviewer_employee_id);
CREATE INDEX idx_salary_employee ON salary_records(employee_id);
CREATE INDEX idx_salary_period ON salary_records(salary_period_start, salary_period_end);
CREATE INDEX idx_leave_employee ON leave_requests(employee_id);
CREATE INDEX idx_leave_status ON leave_requests(approval_status);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_operation ON audit_logs(operation_type);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO admin_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO admin_user;

INSERT INTO user_permissions (user_name, table_name, can_select, can_insert, can_update, can_delete) VALUES
('app_user', 'departments', true, true, true, true),
('app_user', 'employees', true, true, true, true),
('app_user', 'projects', true, true, true, true),
('app_user', 'project_assignments', true, true, true, true),
('app_user', 'time_tracking', true, true, true, true),
('app_user', 'performance_reviews', true, true, true, true),
('app_user', 'salary_records', true, true, true, false),
('app_user', 'leave_requests', true, true, true, false),
('app_user', 'user_permissions', false, false, false, false),
('app_user', 'audit_logs', true, false, false, false),
('readonly_user', 'departments', true, false, false, false),
('readonly_user', 'employees', true, false, false, false),
('readonly_user', 'projects', true, false, false, false),
('readonly_user', 'project_assignments', true, false, false, false),
('readonly_user', 'time_tracking', true, false, false, false),
('readonly_user', 'performance_reviews', true, false, false, false),
('readonly_user', 'salary_records', true, false, false, false),
('readonly_user', 'leave_requests', true, false, false, false),
('readonly_user', 'user_permissions', false, false, false, false),
('readonly_user', 'audit_logs', true, false, false, false),
('admin_user', 'departments', true, true, true, true),
('admin_user', 'employees', true, true, true, true),
('admin_user', 'projects', true, true, true, true),
('admin_user', 'project_assignments', true, true, true, true),
('admin_user', 'time_tracking', true, true, true, true),
('admin_user', 'performance_reviews', true, true, true, true),
('admin_user', 'salary_records', true, true, true, true),
('admin_user', 'leave_requests', true, true, true, true),
('admin_user', 'user_permissions', true, true, true, true),
('admin_user', 'audit_logs', true, true, true, true);