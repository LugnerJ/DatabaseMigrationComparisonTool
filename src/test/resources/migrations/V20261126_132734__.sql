DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    department_code CHAR(5) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    phone_number VARCHAR(20),
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    employment_status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    description TEXT,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    lead_employee_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments, employees, projects, tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_comments TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN logs_link TEXT;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN priority_score FLOAT;

ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN secondary_cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN authorized_personnel_list TEXT;
ALTER TABLE departments ADD COLUMN equipment_inventory_count INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN audit_notes TEXT;

ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate_override NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;

INSERT INTO departments (name, department_code) VALUES ('Engineering', 'ENG01'), ('Human Resources', 'HR001'), ('Finance', 'FIN01');