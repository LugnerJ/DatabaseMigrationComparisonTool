DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_rank INTEGER,
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT INSERT, UPDATE ON project_tasks, task_comments, project_assignments TO developer_user;

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'North Wing', 101);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Design', 'South Wing', 102);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Marketing', 'East Wing', 103);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('HR', 'West Wing', 104);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Finance', 'Central Wing', 105);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2020-02-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2020-03-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('David', 'Davis', 'david@company.com', 3, '2020-04-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Eve', 'Evans', 'eve@company.com', 4, '2020-05-01');

INSERT INTO projects (project_name, start_date, priority_rank) VALUES ('Alpha Platform', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, priority_rank) VALUES ('Beta Mobile', '2023-02-01', 2);
INSERT INTO projects (project_name, start_date, priority_rank) VALUES ('Gamma Web', '2023-03-01', 3);
INSERT INTO projects (project_name, start_date, priority_rank) VALUES ('Delta Cloud', '2023-04-01', 4);
INSERT INTO projects (project_name, start_date, priority_rank) VALUES ('Epsilon Data', '2023-05-01', 5);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Initial Setup', 1, 10.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 2, 20.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (2, 'Frontend Layout', 3, 15.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (3, 'API Integration', 1, 25.00);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (4, 'Cloud Scaling', 2, 30.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(150);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN description_text TEXT;
ALTER TABLE projects ADD COLUMN deadline_date DATE;
ALTER TABLE projects ADD COLUMN tags_list TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(150);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN end_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN note_attachment TEXT;