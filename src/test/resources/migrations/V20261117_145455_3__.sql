DROP TABLE IF EXISTS project_audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    assignment_start_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name TEXT NOT NULL,
    due_date DATE,
    status TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_title TEXT NOT NULL,
    priority INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_audit_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    action_type TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_email TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 2000000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Building C', 1500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Building A', 800000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Building D', 1200000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-03-10', 70000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'White', 'bob.white@example.com', '2018-11-05', 75000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Green', 'charlie.green@example.com', '2022-07-22', 60000, 4);

INSERT INTO projects (project_name, description, start_date, end_date, department_id) VALUES ('Cloud Migration', 'Migrate legacy infrastructure', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, description, start_date, end_date, department_id) VALUES ('Mobile App', 'Launch new mobile interface', '2023-06-01', '2024-06-01', 1);
INSERT INTO projects (project_name, description, start_date, end_date, department_id) VALUES ('Q4 Campaign', 'Global marketing initiative', '2023-09-01', '2023-12-31', 2);

INSERT INTO project_milestones (project_id, milestone_name, due_date, status) VALUES (1, 'Initial Audit', '2023-03-01', 'Completed');
INSERT INTO project_milestones (project_id, milestone_name, due_date, status) VALUES (1, 'Phase 1 Rollout', '2023-06-01', 'In Progress');
INSERT INTO project_milestones (project_id, milestone_name, due_date, status) VALUES (2, 'Design Review', '2023-08-15', 'Pending');

INSERT INTO project_tasks (milestone_id, task_title, priority, assigned_employee_id) VALUES (1, 'Analyze database schemas', 1, 1);
INSERT INTO project_tasks (milestone_id, task_title, priority, assigned_employee_id) VALUES (1, 'Security compliance check', 2, 2);
INSERT INTO project_tasks (milestone_id, task_title, priority, assigned_employee_id) VALUES (2, 'Configure load balancers', 1, 1);
INSERT INTO project_tasks (milestone_id, task_title, priority, assigned_employee_id) VALUES (3, 'UI Mockups', 2, 3);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Engineer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'UX Designer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 4, 'Sales Lead');

INSERT INTO project_audit_logs (project_id, action_type, actor_email) VALUES (1, 'CREATE_PROJECT', 'admin@example.com');
INSERT INTO project_audit_logs (project_id, action_type, actor_email) VALUES (1, 'UPDATE_MILESTONE', 'john.doe@example.com');
INSERT INTO project_audit_logs (project_id, action_type, actor_email) VALUES (2, 'ASSIGN_MEMBER', 'admin@example.com');

UPDATE departments SET budget = budget + 100000.00 WHERE department_name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE salary < 80000;
UPDATE project_milestones SET status = 'Completed' WHERE due_date < CURRENT_DATE;

INSERT INTO department_assignments (employee_id, department_id, assignment_start_date) SELECT employee_id, department_id, hire_date FROM employees;

COMMIT;