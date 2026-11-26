DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO employee_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (title, manager_id, start_date, priority) VALUES ('Database Migration', 1, '2023-01-01', 3);
INSERT INTO projects (title, manager_id, start_date, priority) VALUES ('Cloud Transition', 2, '2023-02-01', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, description, status, assigned_to) VALUES (1, 'Setup Schema', 'Completed', 1);
INSERT INTO project_tasks (project_id, description, status, assigned_to) VALUES (1, 'Migrate Data', 'Pending', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level SMALLINT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number SMALLINT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN penalty_clause BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_count INTEGER;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_impact INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE departments ADD COLUMN min_headcount INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE projects ADD COLUMN revenue_projection INTEGER;
ALTER TABLE projects ADD COLUMN cost_projection INTEGER;
ALTER TABLE departments ADD COLUMN overhead_cost INTEGER;
ALTER TABLE departments ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_members ADD COLUMN join_source VARCHAR(50);
ALTER TABLE project_members ADD COLUMN exit_reason VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_tester_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50)