DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INT DEFAULT 1,
    office_location VARCHAR(50)
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    emergency_contact VARCHAR(100),
    last_login TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    dept_code VARCHAR(10) NOT NULL,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_title VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT DEFAULT 3,
    deadline TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    record_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    status_code INT,
    progress_percentage INT DEFAULT 0,
    update_log TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO employees (employee_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@corp.com');
INSERT INTO employees (employee_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO departments (dept_id, dept_name, dept_code, manager_id) VALUES (10, 'Engineering', 'ENG', 1);
INSERT INTO projects (project_id, project_name, dept_id, budget) VALUES (100, 'Cloud Migration', 10, 50000.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to) VALUES (500, 100, 'Setup VPC', 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1000, 500, 1, 'Initial phase started');
INSERT INTO employee_profiles (profile_id, employee_id, bio) VALUES (1, 1, 'Senior Manager');
INSERT INTO employee_profiles (profile_id, employee_id, bio) VALUES (2, 2, 'Lead Developer');
INSERT INTO project_members (assignment_id, project_id, employee_id) VALUES (1, 100, 1);
INSERT INTO project_members (assignment_id, project_id, employee_id) VALUES (2, 100, 2);
INSERT INTO project_assignments (record_id, task_id, progress_percentage) VALUES (1, 500, 25);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INT;
ALTER TABLE employee_profiles ADD COLUMN performance_rating INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE project_assignments ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE departments ADD COLUMN remote_allowed BOOLEAN;