DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT,
    hire_date DATE,
    salary INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT,
    status VARCHAR(50),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    title VARCHAR(255),
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    employee_id INT,
    comment_text TEXT,
    created_at TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description TEXT,
    hours_allocated INT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 'London', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2022-01-15', 85000);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 2, '2023-03-22', 78000);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'In Progress');
INSERT INTO tasks VALUES (500, 1, 101, 'Database Setup', 'Initialize the primary postgres cluster', 1, '2024-02-01 09:00:00');
INSERT INTO task_comments VALUES (1000, 500, 101, 'Initial setup complete', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (10, 1, 101, 'Lead Architect', 160);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_manager_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN client_reference_id INT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN payroll_id INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE project_assignments ADD COLUMN hourly_billing_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN primary_contact_employee_id INT;
ALTER TABLE employees ADD COLUMN skills_tags TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INT;
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_center_id INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN team_lead_assignment BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN hq_id INT;
ALTER TABLE employees ADD COLUMN hobbies_text TEXT;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE tasks ADD COLUMN testing_environment_url VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INT;