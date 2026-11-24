DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    joined_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    priority_level INTEGER,
    total_estimated_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_member_id INTEGER,
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags VARCHAR(255)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON team_members TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(200);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(20);
ALTER TABLE team_members ADD COLUMN bio TEXT;
ALTER TABLE team_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE team_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE team_members ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE team_members ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_effort_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Sales', 'Building E', 400000.00, CURRENT_TIMESTAMP);
INSERT INTO team_members VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', TRUE, 'Lead Engineer', 5);
INSERT INTO team_members VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', TRUE, 'Junior Developer', 2);
INSERT INTO team_members VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-01', TRUE, 'UX Designer', 4);
INSERT INTO team_members VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-05-10', TRUE, 'Marketing Specialist', 3);
INSERT INTO team_members VALUES (105, 'Evan', 'Wright', 'evan@company.com', 5, '2023-01-20', TRUE, 'Sales Manager', 6);
INSERT INTO projects VALUES (1, 'Migration V2', '2023-06-01', '2024-06-01', 101, 1, 2000, 'In Progress');
INSERT INTO projects VALUES (2, 'Rebranding', '2023-09-01', '2024-01-01', 103, 2, 800, 'Planning');
INSERT INTO projects VALUES (3, 'Q4 Sales Drive', '2023-10-01', '2023-12-31', 105, 3, 500, 'Active');
INSERT INTO project_tasks VALUES (1001, 1, 102, 'Setup Schema', '2023-06-15 17:00:00', TRUE, 3, 'Backend');
INSERT INTO project_tasks VALUES (1002, 1, 101, 'Migrate Data', '2023-07-01 17:00:00', FALSE, 5, 'Backend');
INSERT INTO project_tasks VALUES (1003, 2, 103, 'Logo Redesign', '2023-09-15 17:00:00', FALSE, 2, 'Design');
INSERT INTO project_tasks VALUES (1004, 3, 104, 'Email Campaign', '2023-10-15 17:00:00', FALSE, 4, 'Marketing');
INSERT INTO project_tasks VALUES (1005, 3, 105, 'Lead Qualification', '2023-11-01 17:00:00', FALSE, 2, 'Sales');
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE team_members ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE team_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE team_members ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE team_members ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_factor FLOAT;
ALTER TABLE projects ADD COLUMN owner_division VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_hours_remaining INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_reference VARCHAR(50);