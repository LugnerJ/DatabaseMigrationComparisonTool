DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_room VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    total_budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_date DATE,
    work_allocation_percent INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT,
    priority_weight INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_id INTEGER REFERENCES employees(emp_id),
    allocation_start DATE,
    allocation_end DATE,
    billing_rate NUMERIC(10, 2),
    contract_type VARCHAR(50),
    is_external BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(20)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO manager_user;
GRANT SELECT ON TABLE employees TO manager_user;
GRANT SELECT ON TABLE departments TO manager_user;

GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE project_milestones TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN visual_color_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN budget_impact NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN web_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);