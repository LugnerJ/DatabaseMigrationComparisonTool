DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code VARCHAR(20),
    head_of_department VARCHAR(100),
    established_date DATE DEFAULT CURRENT_DATE,
    internal_phone_extension INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    tax_identifier VARCHAR(20),
    office_desk_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER,
    client_name VARCHAR(100),
    allocated_budget NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    documentation_path TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    phase_name VARCHAR(50),
    last_updated_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_webpage TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_website TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;

INSERT INTO departments (department_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (department_name, office_location) VALUES ('Marketing', 'Building B');
INSERT INTO departments (department_name, office_location) VALUES ('HR', 'Building C');
INSERT INTO departments (department_name, office_location) VALUES ('Sales', 'Building D');
INSERT INTO departments (department_name, office_location) VALUES ('Support', 'Building E');

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2023-02-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2023-03-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'White', 'bob.white@corp.com', '2023-04-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', '2023-05-01');

INSERT INTO projects (project_name, start_date, status) VALUES ('Migration Alpha', '2024-01-01', 'active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Beta Release', '2024-02-01', 'planned');
INSERT INTO projects (project_name, start_date, status) VALUES ('Gamma Analytics', '2024-03-01', 'completed');
INSERT INTO projects (project_name, start_date, status) VALUES ('Delta Infrastructure', '2024-04-01', 'active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Epsilon Security', '2024-05-01', 'planned');