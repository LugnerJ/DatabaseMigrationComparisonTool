DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
DROP USER IF EXISTS audit_user_01;

CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user_02;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_user_01;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-01', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2023-02-15', 82000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '2023-03-10', 65000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2023-04-20', 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', '2023-05-05', 70000.00);

INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Engineering', 'Building A', 4, 500000.00);
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Marketing', 'Building B', 2, 250000.00);

INSERT INTO projects (project_name, department_id, start_date, status, priority) VALUES ('Cloud Migration', 1, '2024-01-01', 'Active', 1);
INSERT INTO projects (project_name, department_id, start_date, status, priority) VALUES ('Brand Refresh', 2, '2024-02-01', 'Planning', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'QA');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Designer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours) VALUES (1, 1, 'Setup DB', '2024-02-01', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours) VALUES (1, 3, 'Write Tests', '2024-03-01', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, estimated_hours) VALUES (2, 5, 'Logo Sketch', '2024-02-15', 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN education VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_primary VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_secondary VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN health_insurance_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN office_days_per_week INTEGER;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN access_badge_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_working_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN total_leaves_taken INTEGER;
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN public_key_ssh TEXT;
ALTER TABLE employees ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_answer_2 VARCHAR(255)