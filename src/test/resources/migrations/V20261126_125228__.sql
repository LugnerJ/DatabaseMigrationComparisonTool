DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS employee_roles;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    role_id INTEGER REFERENCES employee_roles(role_id)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(250) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 3,
    status VARCHAR(50) DEFAULT 'TODO'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employee_roles (role_name, access_level) VALUES ('Admin', 10), ('Manager', 5), ('Developer', 3), ('Intern', 1);

INSERT INTO employees (first_name, last_name, email, salary, role_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 2), ('Jane', 'Smith', 'jane.smith@corp.com', 95000, 1), ('Alice', 'Brown', 'alice.brown@corp.com', 75000, 3);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000), ('Marketing', 'Building B', 250000);

INSERT INTO projects (project_name, manager_id, dept_id) VALUES ('Alpha System', 1, 1), ('Beta Marketing', 2, 2);

INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Database Schema', 1), (1, 'API Integration', 2), (2, 'Ad Campaign', 1);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO read_only_user;

ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;
ALTER TABLE employee_roles ADD COLUMN permissions TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE employee_roles ADD COLUMN is_system_role BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE audit_logs ADD COLUMN system_version VARCHAR(20);
ALTER TABLE employee_roles ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employee_roles ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN contribution_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN seniority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reactions_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE employee_roles ADD COLUMN is_deprecated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE projects ADD COLUMN delivery_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE employee_roles ADD COLUMN alias VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_list VARCHAR(255);
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_cost_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_weight INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN delivery_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE employee_roles ADD COLUMN custom_metadata TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN last_modified_by INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN execution_env VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN created_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE task_comments ADD COLUMN sentiment_label VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN org_unit_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN original_text TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE employee_roles ADD COLUMN access_token_scope VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN enforcement_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN interaction_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE employee_roles ADD COLUMN visibility_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_capacity NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE task_comments ADD COLUMN text_signature VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE employee_roles ADD COLUMN protocol_version INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(50)