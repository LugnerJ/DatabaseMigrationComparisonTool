DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 0,
    metadata_info TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    established_date DATE,
    department_code CHAR(5) UNIQUE,
    internal_ref VARCHAR(100)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20),
    personal_bio TEXT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    category_id INTEGER REFERENCES categories(category_id),
    priority VARCHAR(20),
    goals TEXT,
    deliverables TEXT,
    risk_assessment TEXT,
    compliance_standard VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_rating INTEGER,
    tags TEXT,
    dependency_task_id INTEGER REFERENCES tasks(task_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    mention_list TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    access_level VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;

GRANT SELECT ON TABLE categories TO data_analyst;
GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE tasks TO data_analyst;
GRANT SELECT ON TABLE task_comments TO data_analyst;
GRANT SELECT ON TABLE project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN workload_allocation_percentage INTEGER;

INSERT INTO departments (name, location, budget, department_code) VALUES ('Engineering', 'Building A', 5000000.00, 'ENG01');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Marketing', 'Building B', 2000000.00, 'MKT01');

INSERT INTO categories (name, description, priority_level) VALUES ('Software Development', 'Internal tooling projects', 1);
INSERT INTO categories (name, description, priority_level) VALUES ('Infrastructure', 'Server and Network maintenance', 2);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 2, 'Marketing Lead');

INSERT INTO projects (title, status, owner_id, category_id, priority) VALUES ('Database Migration', 'In Progress', 1, 1, 'High');
INSERT INTO projects (title, status, owner_id, category_id, priority) VALUES ('Q3 Marketing Campaign', 'Planned', 2, 2, 'Medium');

INSERT INTO tasks (project_id, title, status, assigned_to, severity_score) VALUES (1, 'Initial Schema Analysis', 'Done', 1, 5);
INSERT INTO tasks (project_id, title, status, assigned_to, severity_score) VALUES (1, 'Data Integrity Script', 'In Progress', 1, 8);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Analyzed the schema, looks good.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 1, 'Drafting the integrity checks now.');

INSERT INTO project_assignments (project_id, employee_id, role_description, access_level) VALUES (1, 1, 'Lead Architect', 'Admin');
INSERT INTO project_assignments (project_id, employee_id, role_description, access_level) VALUES (2, 2, 'Campaign Manager', 'Write');

SELECT COUNT(*) FROM employees;
SELECT * FROM projects WHERE priority = 'High';
SELECT * FROM departments WHERE budget > 1000000;
SELECT * FROM tasks WHERE severity_score >= 5;
SELECT * FROM task_comments WHERE is_private = FALSE;