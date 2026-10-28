DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT,
    office_floor INT,
    region_code VARCHAR(5),
    cost_center_id VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE,
    job_title VARCHAR(100),
    salary INT,
    dept_id INT REFERENCES departments(dept_id),
    is_contractor BOOLEAN DEFAULT FALSE,
    date_of_birth DATE,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(20),
    years_of_experience INT,
    skills_list TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INT,
    status VARCHAR(50),
    priority_level INT,
    owner_emp_id INT REFERENCES employees(emp_id),
    client_name VARCHAR(255),
    is_internal BOOLEAN,
    target_market VARCHAR(100),
    project_phase VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INT,
    join_date DATE,
    assignment_type VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    task_details TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    estimated_hours INT,
    actual_hours INT,
    review_required BOOLEAN,
    category_label VARCHAR(100),
    created_by_user VARCHAR(100),
    last_modified_by VARCHAR(100)
);

ALTER TABLE departments ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN archive_date DATE;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_id INT;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN version_number INT;
ALTER TABLE projects ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE projects ADD COLUMN reporting_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_user_alpha;

GRANT SELECT ON TABLE departments TO service_user_beta;
GRANT SELECT ON TABLE employees TO service_user_beta;
GRANT SELECT ON TABLE projects TO service_user_beta;
GRANT SELECT ON TABLE project_members TO service_user_beta;
GRANT SELECT ON TABLE project_tasks TO service_user_beta;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_owner ON projects(owner_emp_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_member_emp ON project_members(emp_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);