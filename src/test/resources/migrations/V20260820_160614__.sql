DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP TABLE IF EXISTS performance_reviews CASCADE;
DROP TABLE IF EXISTS attendance_records CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    manager_id INTEGER,
    establishment_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    date_of_birth DATE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    job_title VARCHAR(150) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    salary NUMERIC(12, 2) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    address_line_one VARCHAR(255),
    address_line_two VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    ssn_number VARCHAR(50),
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    priority_level VARCHAR(20) DEFAULT 'MEDIUM' CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(50) DEFAULT 'PENDING' CHECK (task_status IN ('PENDING', 'IN_PROGRESS', 'REVIEW', 'COMPLETED', 'BLOCKED')),
    priority_level VARCHAR(20) DEFAULT 'MEDIUM' CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    start_date DATE,
    due_date DATE NOT NULL,
    completed_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_percentage NUMERIC(5, 2) DEFAULT 0.00 CHECK (completion_percentage >= 0.00 AND completion_percentage <= 100.00),
    assignment_status VARCHAR(50) DEFAULT 'ASSIGNED' CHECK (assignment_status IN ('ASSIGNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED')),
    notes TEXT,
    UNIQUE (task_id, employee_id)
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_rating NUMERIC(3, 1) NOT NULL CHECK (performance_rating >= 1.0 AND performance_rating <= 5.0),
    technical_skills_rating NUMERIC(3, 1) CHECK (technical_skills_rating >= 1.0 AND technical_skills_rating <= 5.0),
    communication_rating NUMERIC(3, 1) CHECK (communication_rating >= 1.0 AND communication_rating <= 5.0),
    teamwork_rating NUMERIC(3, 1) CHECK (teamwork_rating >= 1.0 AND teamwork_rating <= 5.0),
    leadership_rating NUMERIC(3, 1) CHECK (leadership_rating >= 1.0 AND leadership_rating <= 5.0),
    review_comments TEXT,
    improvement_areas TEXT,
    strengths_identified TEXT,
    recommended_actions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE attendance_records (
    attendance_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    attendance_date DATE NOT NULL,
    check_in_time TIME,
    check_out_time TIME,
    hours_worked NUMERIC(6, 2),
    attendance_status VARCHAR(50) DEFAULT 'PRESENT' CHECK (attendance_status IN ('PRESENT', 'ABSENT', 'LATE', 'EARLY_LEAVE', 'HALF_DAY', 'PAID_LEAVE', 'UNPAID_LEAVE')),
    leave_type VARCHAR(50),
    remarks TEXT,
    UNIQUE (employee_id, attendance_date),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    expiry_date DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    permission_name VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    action_allowed VARCHAR(50) NOT NULL CHECK (action_allowed IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE', 'EXECUTE')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (role_name, permission_name, resource_type, action_allowed)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(255),
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id INTEGER,
    old_values JSON,
    new_values JSON,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(100)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_status ON project_tasks(task_status);
CREATE INDEX idx_assignments_employee ON task_assignments(employee_id);
CREATE INDEX idx_assignments_task ON task_assignments(task_id);
CREATE INDEX idx_reviews_employee ON performance_reviews(employee_id);
CREATE INDEX idx_reviews_reviewer ON performance_reviews(reviewer_id);
CREATE INDEX idx_attendance_employee ON attendance_records(employee_id);
CREATE INDEX idx_attendance_date ON attendance_records(attendance_date);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);

GRANT USAGE ON SCHEMA public TO migration_admin, data_analyst, project_manager, employee_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON departments, employees, projects, project_tasks, task_assignments, performance_reviews, attendance_records, role_assignments TO data_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_assignments TO project_manager;
GRANT SELECT ON departments, employees, performance_reviews, attendance_records, role_assignments TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;

GRANT SELECT ON employees, departments, attendance_records TO employee_viewer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO employee_viewer;

REVOKE ALL ON audit_logs FROM data_analyst, project_manager, employee_viewer;
GRANT SELECT ON audit_logs TO migration_admin;

COMMIT;