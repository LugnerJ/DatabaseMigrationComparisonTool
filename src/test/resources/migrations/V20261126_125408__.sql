DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    joined_date DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;

INSERT INTO departments (department_id, department_name, location, budget_limit) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget_limit) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (department_id, department_name, location, budget_limit) VALUES (3, 'HR', 'San Francisco', 150000.00);
INSERT INTO departments (department_id, department_name, location, budget_limit) VALUES (4, 'Sales', 'Berlin', 300000.00);
INSERT INTO departments (department_id, department_name, location, budget_limit) VALUES (5, 'Legal', 'Paris', 200000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@example.com', 2, '2019-11-05', 70000.00);
INSERT INTO projects (project_id, project_name, department_id, status, priority) VALUES (1, 'Cloud Migration', 1, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, department_id, status, priority) VALUES (2, 'Brand Refresh', 2, 'Planning', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 1, 'Database Schema Update', 'Open', 10);
INSERT INTO tasks (task_id, project_id, assigned_to, title, status, estimated_hours) VALUES (2, 1, 2, 'API Implementation', 'Open', 20);
INSERT INTO tasks (task_id, project_id, assigned_to, title, status, estimated_hours) VALUES (3, 2, 3, 'Design Asset Creation', 'In Progress', 40);
INSERT INTO project_members (member_id, project_id, employee_id, role_name, joined_date) VALUES (1, 1, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_name, joined_date) VALUES (2, 1, 2, 'Developer', '2023-01-01');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (1, 1, 1, 'Started working on the migration');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (2, 1, 2, 'Looks good so far');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage, start_date) VALUES (1, 1, 1, 50, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage, start_date) VALUES (2, 1, 2, 100, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage, start_date) VALUES (3, 2, 3, 100, '2023-02-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE employees RENAME COLUMN notes TO personal_info;
ALTER TABLE projects RENAME COLUMN status TO project_state;
ALTER TABLE departments RENAME COLUMN location TO office_location;
ALTER TABLE project_members RENAME COLUMN role_name TO job_function;
ALTER TABLE project_assignments RENAME COLUMN allocation_percentage TO effort_percent;
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN reports_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN audit_info TEXT;
ALTER TABLE projects ADD COLUMN audit_info TEXT;
ALTER TABLE departments ADD COLUMN audit_info TEXT;
ALTER TABLE employees ADD COLUMN audit_info TEXT;
ALTER TABLE project_members ADD COLUMN audit_info TEXT;
ALTER TABLE task_comments ADD COLUMN audit_info TEXT;
ALTER TABLE project_assignments ADD COLUMN audit_info TEXT;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_level INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_website TEXT;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE tasks ADD COLUMN reference_link TEXT;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN security_access_level INTEGER;
ALTER TABLE tasks ADD COLUMN work_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN reception_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE employees ADD COLUMN favorite_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleanup_crew_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN theme_color VARCHAR(10);
ALTER TABLE employees ADD COLUMN coffee_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN visitor_access_allowed BOOLEAN;
ALTER TABLE tasks ADD COLUMN final_report_attached BOOLEAN;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE tasks ADD COLUMN effort_log_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN hobby_info TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN board_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE departments ADD COLUMN emergency_contact_ext VARCHAR(10);
ALTER TABLE tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN cleaning_schedule TEXT;
ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20)