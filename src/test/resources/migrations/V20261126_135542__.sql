DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    performance_rating INT,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    lead_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    description TEXT,
    FOREIGN KEY (lead_id) REFERENCES employees(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT,
    assigned_employee_id INT,
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (assigned_employee_id) REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT,
    comment_text TEXT,
    author_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(id)
);

CREATE TABLE project_assignments (
    employee_id INT,
    project_id INT,
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000.00, 102);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 103);
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 300000.00, 104);
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 400000.00, 105);

INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary, performance_rating) 
VALUES ('Alice', 'Smith', 1, 'alice.smith@corp.com', '2020-01-15', 95000, 5);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary, performance_rating) 
VALUES ('Bob', 'Jones', 1, 'bob.jones@corp.com', '2021-03-22', 85000, 4);
INSERT INTO employees (first_name, last_name, department_id, email, hire_date, salary, performance_rating) 
VALUES ('Charlie', 'Brown', 2, 'charlie.brown@corp.com', '2019-11-05', 70000, 3);

INSERT INTO projects (name, lead_id, start_date, status, priority_level) VALUES ('Alpha', 1, '2023-01-01', 'In Progress', 1);
INSERT INTO projects (name, lead_id, start_date, status, priority_level) VALUES ('Beta', 2, '2023-02-01', 'Planning', 2);

INSERT INTO tasks (project_id, assigned_employee_id, task_name, estimated_hours, actual_hours, complexity_score) 
VALUES (1, 1, 'Database Schema Design', 40, 35, 8);
INSERT INTO tasks (project_id, assigned_employee_id, task_name, estimated_hours, actual_hours, complexity_score) 
VALUES (1, 2, 'API Integration', 60, 55, 7);

INSERT INTO task_comments (task_id, comment_text, author_name) VALUES (1, 'Initial draft complete', 'Alice Smith');
INSERT INTO task_comments (task_id, comment_text, author_name) VALUES (2, 'Waiting for external access', 'Bob Jones');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;