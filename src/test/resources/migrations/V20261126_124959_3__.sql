DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON tasks TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Finance', 'Building A', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Marketing', 'Building B', 150000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000, 'active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-05-10', 70000, 'active');
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-06-01', 95000, 'active');
INSERT INTO employees VALUES (105, 'Evan', 'Wright', 'evan@company.com', 3, '2023-01-10', 60000, 'active');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects VALUES (2, 'Website Redesign', '2023-02-01', '2023-08-01', 2, 102);
INSERT INTO projects VALUES (3, 'Sales Campaign', '2023-03-01', '2023-09-01', 3, 103);

INSERT INTO tasks VALUES (1, 1, 'Analyze Infrastructure', 'Deep dive into existing AWS setup', '2023-04-01 17:00:00', 101);
INSERT INTO tasks VALUES (2, 1, 'Configure Networking', 'Setup VPC and Subnets', '2023-05-01 17:00:00', 102);
INSERT INTO tasks VALUES (3, 2, 'Design Mockups', 'Create UI flow', '2023-06-01 17:00:00', 102);
INSERT INTO tasks VALUES (4, 3, 'Market Research', 'Analyze competitor spend', '2023-07-01 17:00:00', 103);
INSERT INTO tasks VALUES (5, 3, 'Launch Campaign', 'Execute email blast', '2023-08-01 17:00:00', 103);

INSERT INTO task_comments VALUES (1, 1, 101, 'Starting analysis phase.', '2023-03-20 09:00:00');
INSERT INTO task_comments VALUES (2, 1, 101, 'Found some legacy dependencies.', '2023-03-21 10:00:00');
INSERT INTO task_comments VALUES (3, 2, 102, 'Ready to configure subnets.', '2023-04-15 11:00:00');
INSERT INTO task_comments VALUES (4, 3, 103, 'Mockups are pending feedback.', '2023-05-20 12:00:00');
INSERT INTO task_comments VALUES (5, 4, 103, 'Research complete.', '2023-06-25 14:00:00');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 160);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Dev', 120);
INSERT INTO project_assignments VALUES (3, 2, 102, 'Lead', 100);
INSERT INTO project_assignments VALUES (4, 3, 103, 'Lead', 80);
INSERT INTO project_assignments VALUES (5, 3, 105, 'Support', 40);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(200);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE projects ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN est_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(200);
ALTER TABLE employees ADD COLUMN profile_pic_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN progress_pct INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN hierarchy_level INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurring_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN cert_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN hidden_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date DATE;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE task_comments ADD COLUMN media_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_update_ts TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN pinned_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN bonus_tier INTEGER;
ALTER TABLE tasks ADD COLUMN error_log TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN system_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN batch_id INTEGER;
ALTER TABLE projects ADD COLUMN strategic_align_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE tasks ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legal_ref_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN exit_date DATE;
ALTER TABLE tasks ADD COLUMN visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_team VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN response_time_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN sequence_order INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN auto_close_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN board_member_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20)