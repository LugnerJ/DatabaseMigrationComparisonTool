DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SLS', 'Building D');
INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Junior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 'Manager');

INSERT INTO projects (title, start_date, status, priority_level) VALUES ('Database Migration', '2023-01-01', 'in-progress', 5);
INSERT INTO projects (title, start_date, status, priority_level) VALUES ('UI Overhaul', '2023-02-01', 'planned', 3);
INSERT INTO projects (title, start_date, status, priority_level) VALUES ('Security Audit', '2023-03-01', 'planned', 4);

INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Setup Schema', 10);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Data Migration Script', 20);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 1, 'Refactor Components', 40);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Implementer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Lead Dev');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN start_time TIMESTAMP;
ALTER TABLE tasks ADD COLUMN end_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN quarterly_goal_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN requires_qa_review BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN block_reason VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN operational_capacity INTEGER;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN sub_unit_count INTEGER;