DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE NOT NULL,
    salary_grade INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_manager_id INTEGER REFERENCES employee_details(employee_id),
    status VARCHAR(20) DEFAULT 'PLANNED'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_id INTEGER REFERENCES employee_details(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT NOT NULL,
    author_id INTEGER REFERENCES employee_details(employee_id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_details TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;

GRANT SELECT ON TABLE departments TO staff_user;
GRANT SELECT, UPDATE ON TABLE tasks TO staff_user;
GRANT SELECT, INSERT ON TABLE task_comments TO staff_user;
GRANT SELECT ON TABLE projects TO staff_user;

INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'NYC', 500000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Human Resources', 'SF', 150000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Marketing', 'LON', 250000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Sales', 'NYC', 300000.00);
INSERT INTO departments (department_name, location_code, budget_allocation) VALUES ('Research', 'BER', 800000.00);

INSERT INTO employee_details (first_name, last_name, email_address, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employee_details (first_name, last_name, email_address, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employee_details (first_name, last_name, email_address, hire_date, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 2);
INSERT INTO employee_details (first_name, last_name, email_address, hire_date, department_id) VALUES ('Diana', 'Evans', 'diana@company.com', '2022-06-10', 3);
INSERT INTO employee_details (first_name, last_name, email_address, hire_date, department_id) VALUES ('Edward', 'Frank', 'edward@company.com', '2018-09-30', 4);

INSERT INTO projects (project_name, start_date, project_manager_id) VALUES ('Apollo Phase 1', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, project_manager_id) VALUES ('Marketing Reach', '2023-02-15', 4);
INSERT INTO projects (project_name, start_date, project_manager_id) VALUES ('Hiring Sprint', '2023-03-01', 3);

INSERT INTO tasks (project_id, task_description, assigned_to_id, due_date, estimated_hours) VALUES (1, 'Design DB Schema', 1, '2023-04-01', 20);
INSERT INTO tasks (project_id, task_description, assigned_to_id, due_date, estimated_hours) VALUES (1, 'Implement API', 2, '2023-04-15', 40);
INSERT INTO tasks (project_id, task_description, assigned_to_id, due_date, estimated_hours) VALUES (2, 'Social Media Campaign', 4, '2023-05-01', 15);
INSERT INTO tasks (project_id, task_description, assigned_to_id, due_date, estimated_hours) VALUES (3, 'Interview Candidates', 3, '2023-05-15', 30);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Need more time for normalization', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Reviewing implementation details', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Design assets ready', 4);

ALTER TABLE projects ADD COLUMN progress_indicator INTEGER DEFAULT 0;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10) DEFAULT 'LOW';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;