DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    owner_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_dependencies (
    task_id INTEGER REFERENCES tasks(task_id),
    depends_on_task_id INTEGER REFERENCES tasks(task_id),
    dependency_type VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE
);
INSERT INTO departments VALUES (1, 'Engineering', 101, 500000.00, CURRENT_TIMESTAMP, 'Alice Smith');
INSERT INTO departments VALUES (2, 'Marketing', 102, 250000.00, CURRENT_TIMESTAMP, 'Bob Jones');
INSERT INTO employees VALUES (1001, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, TRUE, 'Lead Developer');
INSERT INTO employees VALUES (1002, 1, 'Jane', 'Roe', 'jane.roe@corp.com', '2021-03-22', 78000.00, TRUE, 'Backend Developer');
INSERT INTO projects VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active', 100000.00, 1001);
INSERT INTO tasks VALUES (9001, 50, 1002, 'Setup AWS', 'Configure VPC and subnets', '2023-02-01 17:00:00', 40, 35, FALSE);
INSERT INTO task_comments VALUES (1, 9001, 1001, 'Ensure security groups are locked down.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 50, 1002, 'Developer', '2023-01-05');
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE projects ADD COLUMN description_short VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN confidentiality_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_headquarters_id INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN qa_verified_by INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_sponsor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN last_modified_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN impact_area VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_budget_impact NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50)