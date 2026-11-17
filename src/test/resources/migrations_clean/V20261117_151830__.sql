DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget_limit NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INT,
    status VARCHAR(50),
    is_remote BOOLEAN,
    clearance_level INT DEFAULT 1,
    contact_phone VARCHAR(20),
    emergency_contact_name VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    priority_score INT,
    is_public BOOLEAN DEFAULT FALSE,
    project_lead_id INT REFERENCES employees(id),
    status VARCHAR(50),
    resource_allocation_ratio FLOAT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INT,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN profile_biography TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;

INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Engineering', 'ENG', 'Building A', 5000000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Marketing', 'MKT', 'Building B', 2500000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Human Resources', 'HR', 'Building C', 1000000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Finance', 'FIN', 'Building A', 3000000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Research', 'RND', 'Building D', 7500000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', '2019-03-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Robert', 'Brown', 'rbrown@corp.com', '2021-06-10', 78000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'White', 'awhite@corp.com', '2022-09-01', 65000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Black', 'cblack@corp.com', '2018-11-12', 98000, 4);

INSERT INTO projects (title, description, department_id, status, priority_score) VALUES ('Alpha Refactor', 'Rewrite core module', 1, 'In Progress', 9);
INSERT INTO projects (title, description, department_id, status, priority_score) VALUES ('Beta Launch', 'Global market release', 2, 'Planning', 8);
INSERT INTO projects (title, description, department_id, status, priority_score) VALUES ('Gamma Audit', 'Financial regulatory review', 4, 'On Hold', 10);
INSERT INTO projects (title, description, department_id, status, priority_score) VALUES ('Delta Study', 'New material research', 5, 'Active', 7);
INSERT INTO projects (title, description, department_id, status, priority_score) VALUES ('Epsilon Hiring', 'Talent acquisition drive', 3, 'Active', 6);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level, estimated_hours) VALUES (1, 'Setup DB', 1, '2023-12-01', 5, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level, estimated_hours) VALUES (1, 'API Design', 2, '2023-12-15', 8, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level, estimated_hours) VALUES (2, 'Market Research', 3, '2024-01-10', 4, 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level, estimated_hours) VALUES (3, 'Policy Review', 5, '2024-02-01', 9, 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_level, estimated_hours) VALUES (4, 'Lab Testing', 1, '2024-03-05', 7, 50);

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN complexity_level SET DEFAULT 1;

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE project_tasks;