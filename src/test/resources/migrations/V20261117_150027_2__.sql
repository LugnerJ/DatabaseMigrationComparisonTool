DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE junior_dev;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INT,
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    dept_id INT,
    description TEXT,
    allocated_hours INT,
    actual_hours INT,
    CONSTRAINT fk_proj_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INT,
    complexity INT,
    milestone_id INT,
    CONSTRAINT fk_task_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_emp FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE TABLE task_logs (
    log_id INT PRIMARY KEY,
    task_id INT,
    log_entry TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(100),
    CONSTRAINT fk_log_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    emp_id INT,
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INT,
    CONSTRAINT fk_assign_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assign_emp FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;
GRANT SELECT, INSERT ON task_logs TO junior_dev;

GRANT manager_role TO admin_user;
GRANT junior_dev TO staff_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN technical_skills TEXT;
ALTER TABLE employees ADD COLUMN soft_skills TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(1000);
ALTER TABLE projects ADD COLUMN sla_details TEXT;
ALTER TABLE projects ADD COLUMN risks_identified TEXT;
ALTER TABLE projects ADD COLUMN mitigation_plan TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN delivery_lead INT;
ALTER TABLE projects ADD COLUMN qa_lead INT;
ALTER TABLE projects ADD COLUMN product_owner INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE projects ADD COLUMN feedback_score INT;
ALTER TABLE projects ADD COLUMN project_manager_comments TEXT;
ALTER TABLE projects ADD COLUMN vendor_references TEXT;

ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN affected_component VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN resolution_status VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN estimated_impact_time INT;
ALTER TABLE task_logs ADD COLUMN actual_impact_time INT;
ALTER TABLE task_logs ADD COLUMN external_reference_id VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN debug_mode_enabled BOOLEAN;
ALTER TABLE task_logs ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE task_logs ADD COLUMN environment_info VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN build_number VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN reviewer_id INT;
ALTER TABLE task_logs ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE task_logs ADD COLUMN is_billable BOOLEAN;
ALTER TABLE task_logs ADD COLUMN client_notified BOOLEAN;
ALTER TABLE task_logs ADD COLUMN log_category VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN archival_status BOOLEAN;