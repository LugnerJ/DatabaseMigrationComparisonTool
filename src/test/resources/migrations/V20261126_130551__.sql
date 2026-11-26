DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_prod;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_prod WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_code INTEGER,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    rank_level INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employee_details(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE,
    notes TEXT
);

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    hashed_pass VARCHAR(255),
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0
);

INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 101, 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('HR', 102, 100000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Finance', 103, 250000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Marketing', 104, 300000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Sales', 105, 400000.00);

INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, is_manager, rank_level) VALUES (1, 'Alice', 'Smith', 'alice@corp.com', '2020-01-15', 95000, TRUE, 5);
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, is_manager, rank_level) VALUES (1, 'Bob', 'Jones', 'bob@corp.com', '2021-03-22', 80000, FALSE, 3);
INSERT INTO employee_details (dept_id, first_name, last_name, email, hire_date, salary, is_manager, rank_level) VALUES (2, 'Charlie', 'Brown', 'charlie@corp.com', '2019-11-05', 70000, TRUE, 4);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT developer_role TO app_user_prod;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DEF';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to_user_id INTEGER;
ALTER TABLE users_auth ADD COLUMN email_verification_token VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employee_details(dept_id);
CREATE INDEX idx_proj_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_auth_username ON users_auth(username);
CREATE INDEX idx_emp_email ON employee_details(email);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_proj_status ON projects(status);

COMMENT ON TABLE departments IS 'Stores organizational structure info';
COMMENT ON TABLE employee_details IS 'Stores employee biographical and job info';
COMMENT ON TABLE projects IS 'Tracks long term projects';
COMMENT ON TABLE project_tasks IS 'Tracks granular tasks';
COMMENT ON TABLE users_auth IS 'System credentials';

ANALYZE departments;
ANALYZE employee_details;
ANALYZE projects;
ANALYZE project_members;
ANALYZE project_tasks;
ANALYZE users_auth;