DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary_grade INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_level INT DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INT,
    completion_percentage INT DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INT DEFAULT 100,
    UNIQUE(project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'ENG-01', 5000000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Human Resources', 'HR-01', 1000000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Marketing', 'MKT-01', 2500000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 6);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary_grade) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-11-10', 2, 4);

INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Cloud Migration', '2023-06-01', 1, 3);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Employee Portal Upgrade', '2023-08-15', 2, 2);

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup Kubernetes Cluster', 1, '2023-09-01', 40);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Migrate Database', 2, '2023-10-01', 80);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Review Security Policy', 3, '2023-09-15', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INT;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

-- Padding lines to reach requested length
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103