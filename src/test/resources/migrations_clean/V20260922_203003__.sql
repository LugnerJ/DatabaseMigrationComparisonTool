DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id BIGINT NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    department_description TEXT,
    department_budget NUMERIC(18,2) DEFAULT 0.00,
    department_is_active BOOLEAN DEFAULT TRUE,
    department_created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (department_code),
    CONSTRAINT chk_departments_budget_nonnegative CHECK (department_budget >= 0)
);

CREATE TABLE employees (
    employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    annual_salary NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email_address),
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE RESTRICT,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id) ON DELETE RESTRICT,
    CONSTRAINT chk_employees_salary_nonnegative CHECK (annual_salary >= 0),
    CONSTRAINT chk_employees_status_valid CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'TERMINATED', 'ON_LEAVE'))
);

CREATE TABLE projects (
    project_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL,
    project_description TEXT,
    project_start_date DATE NOT NULL,
    project_end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    project_budget NUMERIC(18,2) DEFAULT 0.00,
    lead_employee_id BIGINT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_projects PRIMARY KEY (project_id),
    CONSTRAINT uq_projects_code UNIQUE (project_code),
    CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE RESTRICT,
    CONSTRAINT fk_projects_lead_employee FOREIGN KEY (lead_employee_id) REFERENCES employees (employee_id) ON DELETE RESTRICT,
    CONSTRAINT chk_projects_status_valid CHECK (project_status IN ('PLANNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED', 'ON_HOLD')),
    CONSTRAINT chk_projects_dates_valid CHECK (project_end_date IS NULL OR project_end_date >= project_start_date)
);

CREATE TABLE tasks (
    task_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    assigned_employee_id BIGINT,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    task_status VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    estimated_hours NUMERIC(8,2) DEFAULT 0.00,
    actual_hours NUMERIC(8,2) DEFAULT 0.00,
    due_date DATE,
    completed_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_tasks PRIMARY KEY (task_id),
    CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE,
    CONSTRAINT fk_tasks_assigned_employee FOREIGN KEY (assigned_employee_id) REFERENCES employees (employee_id) ON DELETE RESTRICT,
    CONSTRAINT chk_tasks_priority_valid CHECK (task_priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    CONSTRAINT chk_tasks_status_valid CHECK (task_status IN ('OPEN', 'IN_PROGRESS', 'BLOCKED', 'COMPLETED', 'CANCELLED')),
    CONSTRAINT chk_tasks_hours_nonnegative CHECK (estimated_hours >= 0 AND actual_hours >= 0)
);

CREATE TABLE employee_projects (
    employee_project_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    removed_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_project_id),
    CONSTRAINT uq_employee_projects_pair UNIQUE (employee_id, project_id),
    CONSTRAINT fk_employee_projects_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_employee_projects_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE,
    CONSTRAINT chk_employee_projects_allocation_valid CHECK (allocation_percentage > 0 AND allocation_percentage <= 100)
);

CREATE TABLE audit_log (
    audit_id BIGINT NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action_performed VARCHAR(20) NOT NULL,
    performed_by VARCHAR(150) NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    CONSTRAINT pk_audit_log PRIMARY KEY (audit_id),
    CONSTRAINT chk_audit_log_action_valid CHECK (action_performed IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE tasks OWNER TO app_admin;
ALTER TABLE employee_projects OWNER TO app_admin;
ALTER TABLE audit_log OWNER TO app_admin;

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON tasks TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;

GRANT SELECT, INSERT ON audit_log TO app_auditor;
GRANT SELECT ON departments TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON projects TO app_auditor;
GRANT SELECT ON tasks TO app_auditor;
GRANT SELECT ON employee_projects TO app_auditor;

GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON tasks TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

INSERT INTO departments (department_id, department_name, department_code, department_description, department_budget)
VALUES
    (1, 'Engineering', 'ENG', 'Responsible for building and maintaining all software products', 1500000.00),
    (2, 'Human Resources', 'HR', 'Manages recruitment, onboarding, and employee relations', 350000.00),
    (3, 'Finance', 'FIN', 'Oversees budgeting, accounting, and financial reporting', 500000.00),
    (4, 'Marketing', 'MKT', 'Handles branding, advertising, and market research', 420000.00);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email_address, phone_number, job_title, annual_salary, manager_id, employment_status)
VALUES
    (1, 1, 'Alice', 'Johnson', 'alice.johnson@example.com', '555-0101', 'Chief Technology Officer', 195000.00, NULL, 'ACTIVE'),
    (2, 1, 'Bob', 'Smith', 'bob.smith@example.com', '555-0102', 'Senior Software Engineer', 145000.00, 1, 'ACTIVE'),
    (3, 2, 'Carol', 'Davis', 'carol.davis@example.com', '555-0103', 'HR Director', 130000.00, NULL, 'ACTIVE'),
    (4, 3, 'David', 'Miller', 'david.miller@example.com', '555-0104', 'Finance Manager', 125000.00, NULL, 'ACTIVE');

INSERT INTO projects (project_id, department_id, project_name, project_code, project_description, project_start_date, project_status, project_budget, lead_employee_id)
VALUES
    (1, 1, 'Customer Portal Redesign', 'PRJ-001', 'Complete overhaul of the customer facing web portal', '2024-01-15', 'IN_PROGRESS', 250000.00, 2),
    (2, 3, 'Financial Reporting Automation', 'PRJ-002', 'Automate quarterly and annual financial reports', '2024-03-01', 'PLANNED', 120000.00, 4);

INSERT INTO tasks (task_id, project_id, assigned_employee_id, task_title, task_description, task_priority, task_status, estimated_hours, due_date)
VALUES
    (1, 1, 2, 'Design new authentication flow', 'Create wireframes and technical specification for the new login and registration flow', 'HIGH', 'IN_PROGRESS', 40.00, '2024-04-15'),
    (2, 1, 2, 'Implement responsive UI components', 'Build reusable responsive UI components for the customer portal', 'MEDIUM', 'OPEN', 60.00, '2024-05-01'),
    (3, 2, 4, 'Gather reporting requirements', 'Interview stakeholders to gather requirements for automated reports', 'MEDIUM', 'OPEN', 20.00, '2024-03-20');

INSERT INTO employee_projects (employee_project_id, employee_id, project_id, role_on_project, allocation_percentage)
VALUES
    (1, 2, 1, 'LEAD_DEVELOPER', 80.00),
    (2, 4, 2, 'LEAD_ANALYST', 50.00);

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly, app_auditor;