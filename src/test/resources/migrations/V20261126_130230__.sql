DROP VIEW IF EXISTS active_tasks;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS corporate_projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS app_user_new;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    location VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    status VARCHAR(40) DEFAULT 'active' NOT NULL,
    contact_number VARCHAR(30)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE NOT NULL REFERENCES employees(emp_id),
    bio TEXT NOT NULL,
    skills TEXT[],
    linkedin_url VARCHAR(300)
);

CREATE TABLE corporate_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(300) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1 NOT NULL,
    description TEXT,
    completion_rate INTEGER DEFAULT 0 NOT NULL
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES corporate_projects(project_id),
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES corporate_projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to INTEGER NOT NULL REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE NOT NULL,
    estimated_hours INTEGER NOT NULL
);

CREATE VIEW active_tasks AS SELECT task_name, due_date FROM project_tasks WHERE is_completed = FALSE;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_new WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT INSERT, UPDATE ON project_tasks TO developer_role;
GRANT manager_role TO app_user_new;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1);
INSERT INTO corporate_projects (project_name, priority, description) VALUES ('Cloud Migration', 2, 'Migrating on-prem servers to AWS');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Configure RDS', 2, 24);
INSERT INTO employee_profiles (emp_id, bio, skills) VALUES (1, 'Senior Cloud Architect', ARRAY['AWS', 'Terraform', 'PostgreSQL']);
INSERT INTO employee_profiles (emp_id, bio, skills) VALUES (2, 'Backend Developer', ARRAY['Python', 'Go', 'Docker']);

COMMENT ON TABLE employees IS 'Table storing core employee data';
COMMENT ON TABLE corporate_projects IS 'Table tracking project timelines';
COMMENT ON COLUMN employees.email IS 'Primary contact email';
COMMENT ON COLUMN corporate_projects.completion_rate IS 'Completion status in percent';

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to)