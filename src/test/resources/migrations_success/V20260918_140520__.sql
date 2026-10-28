DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS staff_members;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE staff_members (
    employee_id SERIAL PRIMARY KEY,
    given_name VARCHAR(100) NOT NULL,
    family_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES staff_members(employee_id),
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES staff_members(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES staff_members(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    comments TEXT,
    created_by VARCHAR(100),
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 82000.00);
INSERT INTO departments (department_name, manager_id, location, budget) VALUES ('Engineering', 1, 'Building A', 500000.00);
INSERT INTO projects (title, start_date, department_id, status) VALUES ('Migration Alpha', '2023-01-01', 1, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level) VALUES (1, 'Setup Database', 2, 'High');
GRANT SELECT ON staff_members TO intern_user;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;
ALTER TABLE staff_members ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 60000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Bob', 'White', 'bob.w@corp.com', 65000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', 70000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('David', 'Black', 'david.b@corp.com', 72000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Eve', 'Blue', 'eve.b@corp.com', 78000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Frank', 'Gray', 'frank.g@corp.com', 55000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Grace', 'Gold', 'grace.g@corp.com', 90000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Henry', 'Silver', 'henry.s@corp.com', 45000.00);
INSERT INTO projects (title, start_date, department_id, status) VALUES ('Beta Release', '2023-06-01', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Documentation', 1, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'Design Review', 3, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'Backend Setup', 4, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Unit Testing', 5, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Code Review', 6, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'API Integration', 7, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'Frontend Build', 8, FALSE);
UPDATE staff_members SET salary = salary * 1.05 WHERE salary < 60000;
UPDATE projects SET status = 'completed' WHERE title = 'Migration Alpha' AND end_date IS NOT NULL;
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Ian', 'Iron', 'ian.i@corp.com', 50000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Jack', 'Jars', 'jack.j@corp.com', 51000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Karl', 'King', 'karl.k@corp.com', 52000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Liam', 'Love', 'liam.l@corp.com', 53000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Mike', 'Moor', 'mike.m@corp.com', 54000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Noah', 'Nile', 'noah.n@corp.com', 55000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Otto', 'Open', 'otto.o@corp.com', 56000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Paul', 'Post', 'paul.p@corp.com', 57000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Quinn', 'Quad', 'quinn.q@corp.com', 58000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Ryan', 'Rich', 'ryan.r@corp.com', 59000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Sara', 'Soft', 'sara.s@corp.com', 60000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Tom', 'Talk', 'tom.t@corp.com', 61000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Uma', 'Unit', 'uma.u@corp.com', 62000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Val', 'View', 'val.v@corp.com', 63000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Walt', 'Work', 'walt.w@corp.com', 64000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Xena', 'Xray', 'xena.x@corp.com', 65000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Yara', 'Yard', 'yara.y@corp.com', 66000.00);
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('Zoe', 'Zone', 'zoe.z@corp.com', 67000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Final Cleanup', 9, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Report Generation', 10, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Archive', 11, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'Testing Phase', 12, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'Fixing Bugs', 13, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (2, 'Deployment Prep', 14, FALSE);
UPDATE staff_members SET salary = salary * 1.1 WHERE family_name LIKE 'S%';
UPDATE projects SET priority = priority + 1 WHERE status = 'in-progress';
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE staff_members ADD COLUMN designation VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 5, 'QA');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 6, 'QA');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 7, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 8, 'Developer');
UPDATE project_tasks SET comments = 'Standard priority task' WHERE priority_level = 'High';
UPDATE project_tasks SET comments = 'Low priority overhead' WHERE priority_level != 'High';
UPDATE staff_members SET is_active = FALSE WHERE salary < 50000;
UPDATE departments SET budget = budget * 0.95 WHERE location = 'Building A';
INSERT INTO staff_members (given_name, family_name, email, salary) VALUES ('New', 'Hire', 'new.h@corp.com', 40000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (1, 'Onboarding', 26, FALSE);
INSERT INTO projects (title, start_date, department_id, status) VALUES ('Innovation Lab', '2024-01-01', 1, 'planned');
INSERT INTO project_tasks (project_id, task_name, assigned_to, is_completed) VALUES (3, 'Initial Brainstorming', 1, FALSE);
UPDATE projects SET description = 'Core migration of legacy systems to modern infra' WHERE title = 'Migration Alpha';
UPDATE projects SET description = 'Frontend overhaul and API migration' WHERE title = 'Beta Release';
UPDATE projects SET description = 'Sandbox for new technologies' WHERE title = 'Innovation Lab';
UPDATE staff_members SET designation = 'Senior Engineer' WHERE salary > 80000;
UPDATE staff_members SET designation = 'Junior Engineer' WHERE salary <= 60000;
UPDATE staff_members SET designation = 'Associate' WHERE salary > 60000 AND salary <= 80000;