DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS report_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE report_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON project_tasks TO developer_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id) VALUES (501, 'Brand Refresh', '2023-06-01', '2023-09-01', 103);
INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (1, 500, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (2, 500, 102, 'Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role_name) VALUES (3, 501, 103, 'Designer');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority) VALUES (1000, 500, 'Setup Server', 102, '2023-02-01', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority) VALUES (1001, 500, 'Data Migration', 102, '2023-03-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority) VALUES (1002, 501, 'Design Logo', 103, '2023-07-01', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN leave_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN completion_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN dept_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reminder_date DATE;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_members ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE employees ADD COLUMN allergy_info TEXT;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN equipment_list TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN migration_date DATE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vpn_access BOOLEAN;