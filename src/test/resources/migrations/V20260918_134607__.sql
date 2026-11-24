DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_body TEXT,
    created_by INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(512);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;

INSERT INTO departments (department_name, office_location, budget, department_code) 
VALUES ('Engineering', 'New York', 500000.00, 'ENG');
INSERT INTO departments (department_name, office_location, budget, department_code) 
VALUES ('Marketing', 'San Francisco', 250000.00, 'MKT');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary)
VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary)
VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-05-22', 1, 95000);

INSERT INTO projects (project_name, start_date, department_id, status, progress_percentage)
VALUES ('Database Migration', '2023-01-01', 1, 'In Progress', 50);
INSERT INTO projects (project_name, start_date, department_id, status, progress_percentage)
VALUES ('Web Refresh', '2023-06-01', 2, 'Planning', 10);

INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date)
VALUES (1, 'Schema Design', 'Define table structures', 1, 1, '2023-12-31');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date)
VALUES (1, 'User Roles', 'Setup RBAC', 2, 2, '2023-12-31');

INSERT INTO task_comments (task_id, comment_body, created_by)
VALUES (1, 'Initial phase started.', 1);
INSERT INTO task_comments (task_id, comment_body, created_by)
VALUES (1, 'Good progress so far.', 2);

INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated)
VALUES (1, 1, 'Lead Developer', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated)
VALUES (1, 2, 'Architect', 120);

ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'Private';
ALTER TABLE employees ADD COLUMN office_desk_id INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE projects ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN feedback_score INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(512);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN deadline_extension_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN head_count_target INT;
ALTER TABLE tasks ADD COLUMN automated_test_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN task_template_id INT;
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_id INT;