DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code CHAR(5),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_index INTEGER,
    assigned_to INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_id INTEGER,
    allocation_percentage INTEGER,
    notes TEXT
);
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user_01;
GRANT SELECT ON departments TO application_user_02;
GRANT SELECT ON employees TO application_user_02;
GRANT SELECT ON projects TO application_user_02;
GRANT SELECT ON project_members TO application_user_02;
GRANT SELECT ON project_tasks TO application_user_02;
GRANT SELECT ON task_comments TO application_user_02;
GRANT SELECT ON project_assignments TO application_user_02;
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Engineering', 'NYC01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Marketing', 'LON02', 250000.00);
INSERT INTO departments (dept_name, location_code, budget_allocation) VALUES ('Human Resources', 'SF003', 100000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_grade, job_title) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2023-01-15', 5, 'Senior Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_grade, job_title) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2023-02-20', 4, 'Lead Engineer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary_grade, job_title) VALUES (2, 'Alice', 'Brown', 'abrown@corp.com', '2022-11-10', 3, 'Marketing Lead');
INSERT INTO projects (dept_id, project_name, start_date, end_date, status, priority_level) VALUES (1, 'Migration Alpha', '2024-01-01', '2024-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (dept_id, project_name, start_date, end_date, status, priority_level) VALUES (2, 'Brand Refresh', '2024-03-01', '2024-06-01', 'PLANNED', 2);
INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (1, 1, 'Technical Lead', '2024-01-02');
INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (1, 2, 'Senior Reviewer', '2024-01-05');
INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (2, 3, 'Project Coordinator', '2024-03-02');
INSERT INTO project_tasks (project_id, task_name, deadline, is_completed, complexity_index, assigned_to) VALUES (1, 'Schema Design', '2024-02-01 17:00:00', TRUE, 8, 1);
INSERT INTO project_tasks (project_id, task_name, deadline, is_completed, complexity_index, assigned_to) VALUES (1, 'API Implementation', '2024-04-01 17:00:00', FALSE, 10, 2);
INSERT INTO project_tasks (project_id, task_name, deadline, is_completed, complexity_index, assigned_to) VALUES (2, 'Logo Design', '2024-03-15 17:00:00', FALSE, 3, 3);
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (1, 'Schema structure finalized successfully.', 1, '2024-01-30 10:00:00');
INSERT INTO task_comments (task_id, comment_text, author_id, created_at) VALUES (1, 'Needs further review on indexes.', 2, '2024-01-31 09:30:00');
INSERT INTO project_assignments (project_id, resource_id, allocation_percentage, notes) VALUES (1, 101, 100, 'Main server allocation');
INSERT INTO project_assignments (project_id, resource_id, allocation_percentage, notes) VALUES (1, 102, 50, 'Support server allocation');
INSERT INTO project_assignments (project_id, resource_id, allocation_percentage, notes) VALUES (2, 201, 80, 'Design assets storage');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(200);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(200);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_rate_of_return NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN cost_per_hour NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN department_override_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN status_flag VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approval_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN audit_trail_id VARCHAR(50)