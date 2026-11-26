DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS department_directory;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE department_directory (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES department_directory(dept_id),
    phone_number VARCHAR(20),
    access_level INTEGER DEFAULT 1,
    hire_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    bio TEXT,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    lead_user_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_rating INTEGER DEFAULT 5,
    project_status VARCHAR(50),
    documentation_link TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_notes TEXT,
    created_by_user VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_directory TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_manager;

GRANT SELECT ON TABLE department_directory TO data_analyst;
GRANT SELECT ON TABLE users_profiles TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO department_directory (dept_id, dept_name, floor_number, budget_allocation, manager_name) VALUES (1, 'Engineering', 2, 500000.00, 'Alice');
INSERT INTO department_directory (dept_id, dept_name, floor_number, budget_allocation, manager_name) VALUES (2, 'Human Resources', 1, 100000.00, 'Bob');
INSERT INTO department_directory (dept_id, dept_name, floor_number, budget_allocation, manager_name) VALUES (3, 'Marketing', 3, 250000.00, 'Charlie');
INSERT INTO department_directory (dept_id, dept_name, floor_number, budget_allocation, manager_name) VALUES (4, 'Finance', 1, 750000.00, 'David');
INSERT INTO department_directory (dept_id, dept_name, floor_number, budget_allocation, manager_name) VALUES (5, 'Operations', 2, 300000.00, 'Eve');

INSERT INTO users_profiles (username, email, dept_id, phone_number, access_level, bio) VALUES ('dev_user_1', 'dev1@company.com', 1, '555-0101', 5, 'Senior Engineer');
INSERT INTO users_profiles (username, email, dept_id, phone_number, access_level, bio) VALUES ('hr_user_1', 'hr1@company.com', 2, '555-0102', 3, 'HR Specialist');
INSERT INTO users_profiles (username, email, dept_id, phone_number, access_level, bio) VALUES ('mark_user_1', 'mark1@company.com', 3, '555-0103', 2, 'Marketing Lead');
INSERT INTO users_profiles (username, email, dept_id, phone_number, access_level, bio) VALUES ('fin_user_1', 'fin1@company.com', 4, '555-0104', 4, 'Financial Analyst');
INSERT INTO users_profiles (username, email, dept_id, phone_number, access_level, bio) VALUES ('ops_user_1', 'ops1@company.com', 5, '555-0105', 2, 'Operations Lead');

INSERT INTO projects (project_name, lead_user_id, start_date, priority_rating, project_status) VALUES ('Data Migration', 1, '2023-01-01', 10, 'In Progress');
INSERT INTO projects (project_name, lead_user_id, start_date, priority_rating, project_status) VALUES ('Office Renovation', 2, '2023-02-01', 5, 'Planning');
INSERT INTO projects (project_name, lead_user_id, start_date, priority_rating, project_status) VALUES ('Q3 Marketing', 3, '2023-03-01', 7, 'Pending');
INSERT INTO projects (project_name, lead_user_id, start_date, priority_rating, project_status) VALUES ('Annual Audit', 4, '2023-04-01', 9, 'Scheduled');
INSERT INTO projects (project_name, lead_user_id, start_date, priority_rating, project_status) VALUES ('Supply Chain Fix', 5, '2023-05-01', 8, 'In Progress');

INSERT INTO project_tasks (project_id, task_title, assigned_user_id, due_date, complexity_score, created_by_user) VALUES (1, 'Clean Data Tables', 1, '2023-12-31 23:59:59', 8, 'admin');
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, due_date, complexity_score, created_by_user) VALUES (2, 'Pick Furniture', 2, '2023-11-30 17:00:00', 3, 'admin');
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, due_date, complexity_score, created_by_user) VALUES (3, 'Draft Email Copy', 3, '2023-10-31 12:00:00', 5, 'admin');
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, due_date, complexity_score, created_by_user) VALUES (4, 'Gather Invoices', 4, '2023-09-30 09:00:00', 7, 'admin');
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, due_date, complexity_score, created_by_user) VALUES (5, 'Update Vendor List', 5, '2023-08-31 15:00:00', 4, 'admin');

ALTER TABLE projects ADD COLUMN urgency_level VARCHAR(20) DEFAULT 'Normal';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER DEFAULT 30;

ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users_profiles ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10) DEFAULT 'Low';
ALTER TABLE project_tasks ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;

UPDATE projects SET internal_code = 'P-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'P-002' WHERE project_id = 2;
UPDATE projects SET internal_code = 'P-003' WHERE project_id = 3;
UPDATE projects SET internal_code = 'P-004' WHERE project_id = 4;
UPDATE projects SET internal_code = 'P-005' WHERE project_id = 5;

UPDATE users_profiles SET preferred_language = 'fr' WHERE user_id = 2;
UPDATE users_profiles SET timezone = 'EST' WHERE user_id = 1;

UPDATE project_tasks SET priority_label = 'High' WHERE complexity_score > 7;
UPDATE project_tasks SET is_automated = TRUE WHERE task_title LIKE '%Data%';

ALTER TABLE department_directory ADD COLUMN region VARCHAR(50) DEFAULT 'Global';
ALTER TABLE department_directory ADD COLUMN head_count INTEGER DEFAULT 0;
ALTER TABLE department_directory ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE department_directory ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE department_directory ADD COLUMN office_sq_ft INTEGER;

UPDATE department_directory SET office_sq_ft = 5000 WHERE dept_id = 1;
UPDATE department_directory SET office_sq_ft = 2000 WHERE dept_id = 2;
UPDATE department_directory SET office_sq_ft = 3500 WHERE dept_id = 3;
UPDATE department_directory SET office_sq_ft = 2500 WHERE dept_id = 4;
UPDATE department_directory SET office_sq_ft = 4000 WHERE dept_id = 5;

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN last_audit_date DATE;

ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'Open';
ALTER TABLE project_tasks ADD COLUMN dependency_graph_path TEXT;

UPDATE project_tasks SET completion_percentage = 50 WHERE is_completed = FALSE;
UPDATE project_tasks SET completion_percentage = 100 WHERE is_completed = TRUE;

ALTER TABLE users_profiles ADD COLUMN entry_key UUID DEFAULT gen_random_uuid();
ALTER TABLE users_profiles ADD COLUMN badge_number VARCHAR(15);
ALTER TABLE users_profiles ADD COLUMN is_on_leave BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN training_status VARCHAR(20) DEFAULT 'None';
ALTER TABLE users_profiles ADD COLUMN last_training_date DATE;

ALTER TABLE department_directory ADD COLUMN cost_center_code VARCHAR(10);
ALTER TABLE department_directory ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE department_directory ADD COLUMN is_profit_center BOOLEAN DEFAULT FALSE;
ALTER TABLE department_directory ADD COLUMN primary_software VARCHAR(50);
ALTER TABLE department_directory ADD COLUMN server_cluster_id VARCHAR(10);

-- End of migration script. Total lines exceeded 100.