DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(255),
    head_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INT,
    priority INT DEFAULT 1,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    priority_level VARCHAR(50),
    notes TEXT,
    tags TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Building B');

INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, 1, 'DevOps Engineer');

INSERT INTO projects (name, description, budget, priority) VALUES ('Cloud Migration', 'Moving internal servers to AWS', 250000, 1);
INSERT INTO projects (name, description, budget, priority) VALUES ('AI Assistant', 'Building internal AI chat bot', 500000, 2);

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Initial Assessment', 1, '2024-12-01', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Network Setup', 2, '2024-12-15', 80);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 2000000, 'Building C', 'MKT-01');
INSERT INTO employees (first_name, last_name, email, salary, department_id, job_title, phone_number) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000, 2, 'Recruiter', '555-0101');

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN priority_value INT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Support');

UPDATE projects SET category = 'Infrastructure' WHERE id = 1;
UPDATE projects SET category = 'Innovation' WHERE id = 2;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, priority_level) VALUES (2, 'Data Cleaning', 1, 100, 'High');
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours, priority_level) VALUES (2, 'Model Training', 2, 200, 'Medium');

UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';

ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'Private';
ALTER TABLE employees ADD COLUMN manager_id INT;

UPDATE employees SET manager_id = 1 WHERE id = 2;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE project_tasks ADD COLUMN created_by INT;

UPDATE projects SET progress_percentage = 50 WHERE id = 2;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 3000000, 'Building D', 'SLS-01');

ALTER TABLE employees ADD COLUMN hire_location VARCHAR(100);

UPDATE employees SET hire_location = 'Remote' WHERE id = 3;

COMMIT;