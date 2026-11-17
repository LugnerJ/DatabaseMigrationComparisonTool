DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    comment_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    hours_allocated INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(description) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 80000, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-05-15', 75000, 'Developer');
INSERT INTO projects VALUES (500, 'Database Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO tasks VALUES (1000, 500, 'Setup Schema', 'Define tables', 1, 101, '2023-02-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN author_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocked_by_task_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN office_desk_id INT;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN progress_percentage INT;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_days INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_number INT;
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE departments ADD COLUMN max_capacity INT;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_left INT;
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN confidential_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_status_change_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN;
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN testing_coverage_percentage INT;
ALTER TABLE task_comments ADD COLUMN upvote_count INT;
ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN architecture_diagram_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sprint_start_date DATE;
ALTER TABLE task_comments ADD COLUMN downvote_count INT;
ALTER TABLE departments ADD COLUMN business_unit_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address_zipcode VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN acceptance_criteria_met BOOLEAN;
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN archival_status BOOLEAN;