DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, '2021-03-15', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@example.com', 2, '2019-11-20', 65000);

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Website Redesign', 'Updating corporate portal', '2023-06-01', '2023-09-01', 2, 'Planning');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');

INSERT INTO project_tasks (project_id, title, due_date, priority, completed) VALUES (1, 'Setup VPC', '2023-02-01', 1, TRUE);
INSERT INTO project_tasks (project_id, title, due_date, priority, completed) VALUES (1, 'Database Migration', '2023-03-01', 1, FALSE);
INSERT INTO project_tasks (project_id, title, due_date, priority, completed) VALUES (1, 'App Deployment', '2023-04-01', 2, FALSE);
INSERT INTO project_tasks (project_id, title, due_date, priority, completed) VALUES (2, 'Wireframes', '2023-06-15', 1, TRUE);
INSERT INTO project_tasks (project_id, title, due_date, priority, completed) VALUES (2, 'Frontend Coding', '2023-07-15', 2, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skill_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE projects ADD COLUMN website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_task BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_goal VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_log_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE departments ADD COLUMN conference_room_id INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_date DATE;
ALTER TABLE project_members ADD COLUMN offboarding_date DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN portal_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER DEFAULT 100;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_points INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN archiver_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN clearance_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN display_order INTEGER;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_signature VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP;