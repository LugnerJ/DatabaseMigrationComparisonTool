DROP TABLE IF EXISTS project_comments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    CONSTRAINT fk_dept_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    status VARCHAR(20),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    CONSTRAINT fk_proj_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(100),
    joined_date DATE,
    CONSTRAINT fk_mem_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_mem_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN,
    progress_percentage INTEGER,
    CONSTRAINT fk_mile_proj FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER,
    task_description TEXT,
    assigned_employee_id INTEGER,
    priority_order INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    CONSTRAINT fk_task_mile FOREIGN KEY (milestone_id) REFERENCES project_milestones(milestone_id),
    CONSTRAINT fk_task_emp FOREIGN KEY (assigned_employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    employee_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP,
    CONSTRAINT fk_comm_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_comm_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_comments (
    comment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP,
    CONSTRAINT fk_pcomm_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_pcomm_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    assignment_type VARCHAR(50),
    is_billable BOOLEAN,
    CONSTRAINT fk_assign_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assign_emp FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

GRANT SELECT ON employees, departments, projects, project_members, project_milestones, project_tasks, task_comments, project_comments, project_assignments TO auditor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects, project_milestones, project_tasks, task_comments, project_comments, project_assignments TO manager_user;
GRANT SELECT ON employees, departments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN risks_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_comments ADD COLUMN response_to_comment_id INTEGER;
ALTER TABLE project_comments ADD COLUMN attachment_exists BOOLEAN;
ALTER TABLE project_comments ADD COLUMN view_count INTEGER;
ALTER TABLE project_comments ADD COLUMN rating_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_approval_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN work_location_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_comments ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_milestones ADD COLUMN budget_estimate NUMERIC(12, 2)