DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_by INTEGER REFERENCES employees(employee_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO staff_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 90000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 75000, 'Junior Developer');

INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Migration Alpha', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Data Cleanup', '2023-06-01', 1, 2);

INSERT INTO project_tasks (project_id, task_name, description, status, assigned_to) VALUES (1, 'Initial Schema', 'Setup the DB schema', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, description, status, assigned_to) VALUES (1, 'Migration Script', 'Write SQL scripts', 'Pending', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_cost INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, phone_number, office_room) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 2, 60000, 'HR Specialist', '555-0101', 'Room 101');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title, phone_number, office_room) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-06-15', 2, 65000, 'Recruiter', '555-0102', 'Room 102');

INSERT INTO projects (project_name, start_date, department_id, priority_level, estimated_cost, progress_percentage) VALUES ('Recruitment Drive', '2023-07-01', 2, 3, 20000, 10);

INSERT INTO project_members (project_id, employee_id, role, hours_allocated, is_lead) VALUES (3, 3, 'Coordinator', 40, TRUE);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated, is_lead) VALUES (3, 4, 'Researcher', 20, FALSE);

INSERT INTO project_tasks (project_id, task_name, description, status, assigned_to, estimated_hours, actual_hours) VALUES (3, 'Post Job Ads', 'Draft content', 'Complete', 3, 10, 8);
INSERT INTO project_tasks (project_id, task_name, description, status, assigned_to, estimated_hours, actual_hours) VALUES (3, 'Screen Candidates', 'Interviewing process', 'In Progress', 4, 30, 5);

ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE departments RENAME COLUMN location TO building_site;
ALTER TABLE projects RENAME COLUMN priority_level TO impact_score;

CREATE TABLE archive_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO archive_logs (table_name, action_type, user_name) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO archive_logs (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO archive_logs (table_name, action_type, user_name) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO archive_logs (table_name, action_type, user_name) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO archive_logs (table_name, action_type, user_name) VALUES ('project_members', 'INSERT', 'admin');

COMMENT ON TABLE employees IS 'All personnel currently employed';
COMMENT ON TABLE projects IS 'Internal and external projects';
COMMENT ON TABLE departments IS 'Company divisions';
COMMENT ON TABLE project_tasks IS 'Individual assignments within projects';
COMMENT ON TABLE project_members IS 'Association between employees and projects';

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, designation, phone_number, office_room) VALUES ('Eve', 'Adams', 'eve@company.com', '2023-01-10', 1, 95000, 'Senior Engineer', '555-0201', 'Room 201');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, designation, phone_number, office_room) VALUES ('Frank', 'Castle', 'frank@company.com', '2023-02-20', 1, 85000, 'Data Scientist', '555-0202', 'Room 202');

INSERT INTO project_members (project_id, employee_id, role, hours_allocated, is_lead) VALUES (1, 5, 'Security Specialist', 100, FALSE);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated, is_lead) VALUES (2, 6, 'Data Analyst', 80, TRUE);

INSERT INTO project_tasks (project_id, task_name, description, status, assigned_to, estimated_hours, actual_hours) VALUES (2, 'Clean Legacy Data', 'Fix formatting', 'Pending', 6, 40, 0);
INSERT INTO project_tasks (project_id, task_name, description, status, assigned_to, estimated_hours, actual_hours) VALUES (2, 'Validate DB Records', 'Verify consistency', 'Pending', 6, 20, 0);

INSERT INTO archive_logs (table_name, action_type, user_name) VALUES ('employees', 'ADD_RECORDS', 'system_migration');
INSERT INTO archive_logs (table_name, action_type, user_name) VALUES ('project_tasks', 'ADD_RECORDS', 'system_migration');

UPDATE departments SET manager_name = 'Sarah Johnson' WHERE name = 'Engineering';
UPDATE departments SET manager_name = 'Mike Henderson' WHERE name = 'HR';

UPDATE employees SET salary = salary * 1.05 WHERE designation LIKE '%Senior%';
UPDATE employees SET designation = 'Senior HR Specialist' WHERE first_name = 'Charlie';

UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Migration Alpha';
UPDATE projects SET progress_percentage = 50 WHERE project_name = 'Data Cleanup';

UPDATE project_tasks SET status = 'Complete' WHERE task_name = 'Initial Schema';
UPDATE project_tasks SET status = 'In Progress' WHERE task_name = 'Migration Script';

ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN estimated_cost SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;

CREATE TABLE department_stats (
    stat_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    total_employees INTEGER,
    total_projects INTEGER,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO department_stats (department_id, total_employees, total_projects) VALUES (1, 4, 2);
INSERT INTO department_stats (department_id, total_employees, total_projects) VALUES (2, 2, 1);

GRANT SELECT, INSERT, UPDATE ON department_stats TO manager_user;
GRANT SELECT ON department_stats TO staff_user;