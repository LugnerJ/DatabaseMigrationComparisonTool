DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(50),
    status VARCHAR(50),
    client_name VARCHAR(255),
    budget_approved NUMERIC(15, 2)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INT,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    employee_id INT REFERENCES employees(id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date) VALUES ('John', 'Doe', 1, 'john.doe@corp.com', '2020-01-15');
INSERT INTO employees (first_name, last_name, department_id, email, hire_date) VALUES ('Jane', 'Smith', 1, 'jane.smith@corp.com', '2021-03-22');
INSERT INTO employees (first_name, last_name, department_id, email, hire_date) VALUES ('Robert', 'Brown', 2, 'robert.brown@corp.com', '2019-11-05');
INSERT INTO projects (project_name, start_date, status, budget_approved) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 100000.00);
INSERT INTO projects (project_name, start_date, status, budget_approved) VALUES ('HR Portal', '2023-06-01', 'Planning', 50000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Database Schema', 'Design the new schema', 1, '2023-12-01 17:00:00');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'API Setup', 'Setup rest endpoints', 2, '2023-12-15 17:00:00');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Login Page', 'Create UI for login', 3, '2024-01-10 17:00:00');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Schema initial draft ready');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Looks good to me');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Waiting for backend confirmation');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Project Manager');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN priority INT;
ALTER TABLE task_comments ADD COLUMN importance_score INT;
ALTER TABLE employees ALTER COLUMN salary_grade SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN budget_approved SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME TO team_members;
ALTER TABLE departments SET (fillfactor = 90);
ALTER TABLE employees SET (fillfactor = 90);
ALTER TABLE projects SET (fillfactor = 90);
ALTER TABLE tasks SET (fillfactor = 90);
ALTER TABLE task_comments SET (fillfactor = 90);
ALTER TABLE team_members SET (fillfactor = 90);
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE team_members ADD COLUMN performance_rating INT;
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN review_period_months INT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE team_members ADD COLUMN weekly_capacity INT;
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE team_members ADD COLUMN vacation_days_available INT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN ssn_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE team_members ADD COLUMN secondary_role VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN vendor_id INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE team_members ADD COLUMN status_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN confidentiality_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE task_comments ADD COLUMN likes_count INT;
ALTER TABLE team_members ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE task_comments ADD COLUMN flags_count INT;
ALTER TABLE team_members ADD COLUMN assignment_type VARCHAR(50)