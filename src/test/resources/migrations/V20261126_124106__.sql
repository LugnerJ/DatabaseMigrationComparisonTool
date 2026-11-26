DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    head_of_department VARCHAR(100),
    budget DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated DECIMAL(15, 2),
    owner_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON user_profiles TO employee_role;
GRANT SELECT, UPDATE ON projects TO employee_role;
GRANT SELECT, INSERT ON project_members TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_code, department_name, head_of_department, budget) VALUES ('HR', 'Human Resources', 'Alice Smith', 50000.00);
INSERT INTO departments (department_code, department_name, head_of_department, budget) VALUES ('IT', 'Information Technology', 'Bob Jones', 250000.00);
INSERT INTO departments (department_code, department_name, head_of_department, budget) VALUES ('FIN', 'Finance', 'Charlie Brown', 150000.00);
INSERT INTO departments (department_code, department_name, head_of_department, budget) VALUES ('MKT', 'Marketing', 'Diana Prince', 100000.00);
INSERT INTO departments (department_code, department_name, head_of_department, budget) VALUES ('RND', 'Research and Development', 'Edward Nigma', 300000.00);

INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'alice@company.com', 'Alice', 'Smith', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('bjones', 'bob@company.com', 'Bob', 'Jones', 2);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('cbrown', 'charlie@company.com', 'Charlie', 'Brown', 3);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('dprince', 'diana@company.com', 'Diana', 'Prince', 4);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('enigma', 'edward@company.com', 'Edward', 'Nigma', 5);

INSERT INTO projects (project_name, status, budget_allocated, owner_id) VALUES ('Cloud Migration', 'In Progress', 100000.00, 2);
INSERT INTO projects (project_name, status, budget_allocated, owner_id) VALUES ('Annual Audit', 'Planning', 20000.00, 3);
INSERT INTO projects (project_name, status, budget_allocated, owner_id) VALUES ('New Product Launch', 'Not Started', 50000.00, 4);
INSERT INTO projects (project_name, status, budget_allocated, owner_id) VALUES ('Legacy System Upgrade', 'In Progress', 75000.00, 2);
INSERT INTO projects (project_name, status, budget_allocated, owner_id) VALUES ('Diversity Initiative', 'Active', 10000.00, 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Design Architecture', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 5, 'Implement Security', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (2, 3, 'Collect Statements', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (3, 4, 'Market Research', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (4, 5, 'Migrate Databases', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (5, 1, 'Draft Policy', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Prepare Infrastructure', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (2, 3, 'Audit Review', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (3, 4, 'Launch Campaign', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (4, 5, 'Patch Application', 3);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_worked_weekly INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);