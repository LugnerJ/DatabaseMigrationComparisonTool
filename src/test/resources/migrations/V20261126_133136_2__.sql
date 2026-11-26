DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    contract_status VARCHAR(50),
    years_of_experience INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    assigned_lead INT REFERENCES employees(emp_id),
    priority_level INT,
    project_category VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    documentation_url VARCHAR(500),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    difficulty_rank INT,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN national_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_id INT;

ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repo_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_branch VARCHAR(100);
ALTER TABLE projects ADD COLUMN ci_cd_pipeline_id INT;
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN audit_log_id INT;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_file_path VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN reviewed_by INT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN iteration_number INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(100);

ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN cost_allocation_percent INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_restricted_access BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_software_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN meeting_room_count INT;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN;
ALTER TABLE departments ADD COLUMN server_room_id INT;
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(20);

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO projects (project_id, project_name, assigned_lead) VALUES (101, 'Migration Pro', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description) VALUES (1001, 101, 1, 'Initial Database Setup');