DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS readonly_user;
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO readonly_user;
GRANT CONNECT ON DATABASE complex_migration_db TO admin_user;

CREATE SCHEMA IF NOT EXISTS business_domain;

DROP TABLE IF EXISTS business_domain.organizations CASCADE;
CREATE TABLE business_domain.organizations (
    organization_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_email VARCHAR(255) NOT NULL,
    organization_phone VARCHAR(20),
    organization_address TEXT,
    organization_city VARCHAR(100),
    organization_state VARCHAR(100),
    organization_postal_code VARCHAR(20),
    organization_country VARCHAR(100),
    organization_website VARCHAR(500),
    organization_industry VARCHAR(100),
    organization_employee_count INTEGER,
    organization_founded_year INTEGER,
    organization_revenue NUMERIC(15, 2),
    organization_status VARCHAR(50) DEFAULT 'active',
    organization_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    organization_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    organization_deleted_at TIMESTAMP,
    organization_notes TEXT
);

DROP TABLE IF EXISTS business_domain.departments CASCADE;
CREATE TABLE business_domain.departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL,
    department_name VARCHAR(255) NOT NULL,
    department_description TEXT,
    department_budget NUMERIC(15, 2),
    department_head_email VARCHAR(255),
    department_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    department_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    department_status VARCHAR(50) DEFAULT 'active',
    CONSTRAINT fk_org_dept FOREIGN KEY (organization_id) REFERENCES business_domain.organizations (organization_id),
    UNIQUE(organization_id, department_name)
);

DROP TABLE IF EXISTS business_domain.employees CASCADE;
CREATE TABLE business_domain.employees (
    employee_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL,
    department_id INTEGER,
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_email VARCHAR(255) NOT NULL UNIQUE,
    employee_phone VARCHAR(20),
    employee_salary NUMERIC(12, 2),
    employee_hire_date DATE NOT NULL,
    employee_birth_date DATE,
    employee_position VARCHAR(100),
    employee_manager_id INTEGER,
    employee_status VARCHAR(50) DEFAULT 'active',
    employee_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    employee_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_org_emp FOREIGN KEY (organization_id) REFERENCES business_domain.organizations (organization_id),
    CONSTRAINT fk_dept_emp FOREIGN KEY (department_id) REFERENCES business_domain.departments (department_id),
    CONSTRAINT fk_manager_emp FOREIGN KEY (employee_manager_id) REFERENCES business_domain.employees (employee_id)
);

DROP TABLE IF EXISTS business_domain.projects CASCADE;
CREATE TABLE business_domain.projects (
    project_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    project_start_date DATE NOT NULL,
    project_end_date DATE,
    project_budget NUMERIC(15, 2),
    project_status VARCHAR(50) DEFAULT 'planning',
    project_manager_id INTEGER,
    project_priority VARCHAR(50) DEFAULT 'medium',
    project_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_org_proj FOREIGN KEY (organization_id) REFERENCES business_domain.organizations (organization_id),
    CONSTRAINT fk_manager_proj FOREIGN KEY (project_manager_id) REFERENCES business_domain.employees (employee_id)
);

DROP TABLE IF EXISTS business_domain.project_assignments CASCADE;
CREATE TABLE business_domain.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    assignment_role VARCHAR(100),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    assignment_allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assignment_status VARCHAR(50) DEFAULT 'active',
    assignment_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_proj_assign FOREIGN KEY (project_id) REFERENCES business_domain.projects (project_id),
    CONSTRAINT fk_emp_assign FOREIGN KEY (employee_id) REFERENCES business_domain.employees (employee_id),
    UNIQUE(project_id, employee_id)
);

DROP TABLE IF EXISTS business_domain.tasks CASCADE;
CREATE TABLE business_domain.tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_assigned_to INTEGER,
    task_status VARCHAR(50) DEFAULT 'todo',
    task_priority VARCHAR(50) DEFAULT 'medium',
    task_due_date DATE,
    task_estimated_hours NUMERIC(8, 2),
    task_actual_hours NUMERIC(8, 2),
    task_progress_percentage NUMERIC(5, 2) DEFAULT 0.00,
    task_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_proj_task FOREIGN KEY (project_id) REFERENCES business_domain.projects (project_id),
    CONSTRAINT fk_emp_task FOREIGN KEY (task_assigned_to) REFERENCES business_domain.employees (employee_id)
);

DROP TABLE IF EXISTS business_domain.time_tracking CASCADE;
CREATE TABLE business_domain.time_tracking (
    time_entry_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    task_id INTEGER,
    project_id INTEGER,
    time_entry_date DATE NOT NULL,
    time_entry_hours NUMERIC(8, 2) NOT NULL,
    time_entry_description TEXT,
    time_entry_type VARCHAR(50) DEFAULT 'work',
    time_entry_status VARCHAR(50) DEFAULT 'pending',
    time_entry_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    time_entry_approved_at TIMESTAMP,
    CONSTRAINT fk_emp_time FOREIGN KEY (employee_id) REFERENCES business_domain.employees (employee_id),
    CONSTRAINT fk_task_time FOREIGN KEY (task_id) REFERENCES business_domain.tasks (task_id),
    CONSTRAINT fk_proj_time FOREIGN KEY (project_id) REFERENCES business_domain.projects (project_id)
);

DROP TABLE IF EXISTS business_domain.audit_logs CASCADE;
CREATE TABLE business_domain.audit_logs (
    audit_id SERIAL PRIMARY KEY,
    audit_table_name VARCHAR(100) NOT NULL,
    audit_operation VARCHAR(10) NOT NULL,
    audit_record_id INTEGER,
    audit_user_name VARCHAR(255),
    audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    audit_changes_before TEXT,
    audit_changes_after TEXT,
    audit_ip_address VARCHAR(45)
);

DROP TABLE IF EXISTS business_domain.notifications CASCADE;
CREATE TABLE business_domain.notifications (
    notification_id SERIAL PRIMARY KEY,
    recipient_employee_id INTEGER NOT NULL,
    notification_type VARCHAR(100) NOT NULL,
    notification_subject VARCHAR(255),
    notification_message TEXT,
    notification_is_read BOOLEAN DEFAULT FALSE,
    notification_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notification_read_at TIMESTAMP,
    notification_expires_at TIMESTAMP,
    CONSTRAINT fk_emp_notif FOREIGN KEY (recipient_employee_id) REFERENCES business_domain.employees (employee_id)
);

DROP TABLE IF EXISTS business_domain.performance_reviews CASCADE;
CREATE TABLE business_domain.performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    reviewer_id INTEGER,
    organization_id INTEGER NOT NULL,
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    review_rating NUMERIC(3, 1),
    review_comments TEXT,
    review_strengths TEXT,
    review_areas_for_improvement TEXT,
    review_goals TEXT,
    review_status VARCHAR(50) DEFAULT 'draft',
    review_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    review_submitted_at TIMESTAMP,
    CONSTRAINT fk_emp_review FOREIGN KEY (employee_id) REFERENCES business_domain.employees (employee_id),
    CONSTRAINT fk_reviewer_review FOREIGN KEY (reviewer_id) REFERENCES business_domain.employees (employee_id),
    CONSTRAINT fk_org_review FOREIGN KEY (organization_id) REFERENCES business_domain.organizations (organization_id)
);

CREATE INDEX idx_org_name ON business_domain.organizations (organization_name);
CREATE INDEX idx_emp_org ON business_domain.employees (organization_id);
CREATE INDEX idx_emp_dept ON business_domain.employees (department_id);
CREATE INDEX idx_emp_email ON business_domain.employees (employee_email);
CREATE INDEX idx_proj_org ON business_domain.projects (organization_id);
CREATE INDEX idx_task_proj ON business_domain.tasks (project_id);
CREATE INDEX idx_task_status ON business_domain.tasks (task_status);
CREATE INDEX idx_time_emp ON business_domain.time_tracking (employee_id);
CREATE INDEX idx_time_date ON business_domain.time_tracking (time_entry_date);
CREATE INDEX idx_audit_table ON business_domain.audit_logs (audit_table_name);
CREATE INDEX idx_audit_time ON business_domain.audit_logs (audit_timestamp);
CREATE INDEX idx_notif_emp ON business_domain.notifications (recipient_employee_id);
CREATE INDEX idx_review_emp ON business_domain.performance_reviews (employee_id);

GRANT USAGE ON SCHEMA business_domain TO app_user;
GRANT USAGE ON SCHEMA business_domain TO readonly_user;
GRANT USAGE ON SCHEMA business_domain TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA business_domain TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA business_domain TO readonly_user;
GRANT ALL ON ALL TABLES IN SCHEMA business_domain TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA business_domain TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA business_domain TO admin_user;