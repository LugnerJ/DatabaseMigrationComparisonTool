DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_status_history;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    salary INTEGER,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) UNIQUE,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_limit NUMERIC(15, 2),
    project_owner_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status_code VARCHAR(20),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_status_history (
    history_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    status_label VARCHAR(50),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by_user VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_type VARCHAR(50),
    allocation_percentage INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_status_history TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_status_history TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building B', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building D', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 'Manager', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 'Developer', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 'Recruiter', 60000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 'Analyst', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Evan', 'Wright', 'evan@company.com', 4, 'Accountant', 75000);

INSERT INTO projects (project_name, project_code, budget_limit, project_owner_id) VALUES ('Apollo', 'PRJ-001', 100000, 1);
INSERT INTO projects (project_name, project_code, budget_limit, project_owner_id) VALUES ('Zeus', 'PRJ-002', 200000, 2);
INSERT INTO projects (project_name, project_code, budget_limit, project_owner_id) VALUES ('Hera', 'PRJ-003', 150000, 3);
INSERT INTO projects (project_name, project_code, budget_limit, project_owner_id) VALUES ('Poseidon', 'PRJ-004', 300000, 1);
INSERT INTO projects (project_name, project_code, budget_limit, project_owner_id) VALUES ('Ares', 'PRJ-005', 50000, 4);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, priority) VALUES (1, 'Design DB', 2, 'OPEN', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, priority) VALUES (1, 'Write API', 2, 'IN_PROGRESS', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, priority) VALUES (2, 'Market Research', 4, 'OPEN', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, priority) VALUES (3, 'Interview Candidates', 3, 'COMPLETED', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status_code, priority) VALUES (4, 'Budget Analysis', 5, 'IN_PROGRESS', 1);