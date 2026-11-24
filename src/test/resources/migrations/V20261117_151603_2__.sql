DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, office_location, budget_limit) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_limit) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget_limit) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 95000, 'Senior Dev');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 105000, 'Lead Architect');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_title) VALUES (2, 'Alice', 'Johnson', 'ajohnson@corp.com', '2019-07-10', 80000, 'Manager');

INSERT INTO projects (name, manager_id, start_date, deadline, status, priority_level) VALUES ('Cloud Migration', 2, '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (name, manager_id, start_date, deadline, status, priority_level) VALUES ('Website Redesign', 3, '2023-06-01', '2023-11-01', 'Planning', 2);

INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Database setup', 'Install Postgres', '2023-02-01', 40);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (1, 1, 'Schema design', 'Write tables', '2023-02-15', 20);
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, estimated_hours) VALUES (2, 3, 'Draft mockups', 'Use Figma', '2023-07-01', 80);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Ensure indexes are added');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Indexes are planned for stage 2');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN review_score NUMERIC(3, 2);

ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN feedback_note TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);

ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blockers_found BOOLEAN;
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN bug_id_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN code_review_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN deployment_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN performance_metric NUMERIC(10, 4);
ALTER TABLE tasks ADD COLUMN ticket_category VARCHAR(100);

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);