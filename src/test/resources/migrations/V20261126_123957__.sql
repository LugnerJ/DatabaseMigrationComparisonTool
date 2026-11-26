DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS read_only_analyst;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO read_only_analyst;
GRANT SELECT ON employees TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON project_tasks TO read_only_analyst;
GRANT SELECT ON task_comments TO read_only_analyst;
GRANT SELECT ON project_assignments TO read_only_analyst;
GRANT ALL PRIVILEGES ON TABLE departments TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO project_manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', 95000, '2020-01-15');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@example.com', 105000, '2019-03-22');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 'Active');
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup DB', 'Initialize primary instance', 1, '2023-02-01 09:00:00');
INSERT INTO project_tasks VALUES (9002, 5001, 'Migration Script', 'Write SQL scripts', 2, '2023-03-01 17:00:00');
INSERT INTO task_comments VALUES (1, 9001, 101, 'Database initialization complete.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 9001, 102, 'Great work on the setup.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 5001, 101, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 5001, 102, 'Manager', CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN performance_score INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN office_desk VARCHAR(10);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN local_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_req VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN shadow_mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_preferences VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reported_issue_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_requirement VARCHAR(100)