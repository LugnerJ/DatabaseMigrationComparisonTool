DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    head_id INT,
    office_location VARCHAR(100),
    budget NUMERIC(15,2),
    CONSTRAINT fk_head FOREIGN KEY (head_id) REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INT,
    priority_level INT DEFAULT 1,
    budget_allocated NUMERIC(15,2),
    status VARCHAR(20),
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description VARCHAR(100),
    joined_date DATE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    due_date DATE,
    assigned_to INT,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    author_id INT,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comment_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_comment_author FOREIGN KEY (author_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT,
    employee_id INT,
    allocation_percentage INT,
    assigned_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_assign_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_assign_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 82000.00);
INSERT INTO departments (dept_id, dept_name, head_id, office_location, budget) VALUES (101, 'Engineering', 1, 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, head_id, office_location, budget) VALUES (102, 'Marketing', 2, 'Building B', 300000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, budget_allocated, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 101, 150000.00, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to) VALUES (1, 1, 'Server Setup', 40, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, assigned_to) VALUES (2, 1, 'Database Migration', 80, 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 2, 'Initial setup complete');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 2, 1, 'Started schema conversion');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, allocation_percentage) VALUES (1, 1, 1, 100);
INSERT INTO project_assignments (assignment_id, task_id, employee_id, allocation_percentage) VALUES (2, 2, 2, 100);
INSERT INTO project_members (membership_id, project_id, employee_id, role_description, joined_date) VALUES (1, 1, 1, 'Lead Architect', '2023-01-05');
INSERT INTO project_members (membership_id, project_id, employee_id, role_description, joined_date) VALUES (2, 1, 2, 'Senior Developer', '2023-01-06');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE project_members ADD COLUMN designation VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year INT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN reports_to INT;
ALTER TABLE project_assignments ADD COLUMN verified_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN severity_rank INT;
ALTER TABLE project_members ADD COLUMN availability_percent INT;
ALTER TABLE project_assignments ADD COLUMN hours_logged NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_office VARCHAR(100);
ALTER TABLE projects ADD COLUMN theme_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN impact_score INT;
ALTER TABLE project_members ADD COLUMN vacation_balance INT;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN capacity_max INT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN meeting_room_count INT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN shift_id INT;
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parking_spaces INT;
ALTER TABLE projects ADD COLUMN total_value_estimated NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN display_order INT;
ALTER TABLE employees ADD COLUMN current_project_id INT;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN priority_sequence INT;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;