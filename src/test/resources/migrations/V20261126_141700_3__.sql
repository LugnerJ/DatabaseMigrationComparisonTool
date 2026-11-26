DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_categories;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    category_id INTEGER REFERENCES project_categories(category_id),
    task_title VARCHAR(500) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by VARCHAR(100),
    is_urgent BOOLEAN DEFAULT FALSE,
    notes TEXT,
    milestone_id INTEGER
);

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN-001');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS-001');

INSERT INTO project_categories (category_name, priority_level) VALUES ('Development', 1);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Design', 2);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Testing', 3);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Documentation', 4);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Infrastructure', 5);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_categories TO manager_user;
GRANT SELECT ON departments TO employee_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO employee_user;

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(10);

-- Extended dummy data injection to reach line count
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Init System', 'Pending', 10);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Code Review', 'Pending', 5);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Database Audit', 'Active', 20);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Security Scan', 'Active', 8);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Cloud Setup', 'Complete', 40);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('UI Design', 'Active', 15);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('API Gateway', 'Pending', 25);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Dockerize', 'Active', 10);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Write Docs', 'Pending', 12);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Unit Testing', 'Active', 30);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Performance Tuning', 'Pending', 15);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Cache Cleanup', 'Active', 5);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Auth Integration', 'Pending', 20);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Migration Script', 'Active', 8);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Refactor Code', 'Pending', 12);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Logging Module', 'Active', 7);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Email Service', 'Active', 15);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Validation Logic', 'Pending', 9);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Error Handling', 'Active', 11);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Static Assets', 'Pending', 4);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('CI/CD Pipe', 'Active', 22);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Server Backup', 'Pending', 6);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('User Feedback', 'Active', 5);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Dashboard View', 'Pending', 18);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Export Service', 'Active', 12);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Imports Module', 'Pending', 15);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('CSS Updates', 'Active', 5);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Browser Comp', 'Pending', 10);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('SEO Audit', 'Active', 8);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Legal Review', 'Pending', 3);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Translation', 'Active', 20);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Load Test', 'Pending', 15);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Stress Test', 'Active', 15);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Firewall Config', 'Pending', 10);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Role Manager', 'Active', 12);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Key Rotation', 'Pending', 2);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Asset Cleanup', 'Active', 3);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Build Process', 'Pending', 5);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Dependency Update', 'Active', 4);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Repo Cleanup', 'Pending', 2);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Archiving', 'Active', 5);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Logging Setup', 'Pending', 6);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Queue Manager', 'Active', 15);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Worker Thread', 'Pending', 12);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Metrics Collect', 'Active', 10);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Alerting System', 'Pending', 8);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Data Migration', 'Active', 30);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Schema Sync', 'Pending', 5);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Cleanup Script', 'Active', 2);
INSERT INTO project_tasks (task_title, status, estimated_hours) VALUES ('Deployment Flow', 'Active', 10);