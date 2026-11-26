DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT,
    preferences_settings TEXT,
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(50),
    job_title VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_operational BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    notes TEXT
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(200),
    performance_rating INTEGER,
    access_level VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    dependencies_json TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_history TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_logged INTEGER DEFAULT 0,
    role VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    review_status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO users (username, email, job_title) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, job_title) VALUES ('analyst_user', 'analyst@corp.com', 'Data Analyst');
INSERT INTO departments (dept_name, manager_id) VALUES ('Engineering', 1);
INSERT INTO projects (project_name, dept_id, project_lead_id) VALUES ('Database Migration', 1, 1);
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Schema Design', 'In Progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO department_staff (dept_id, user_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO users (username, email, job_title) VALUES ('user_3', 'u3@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_4', 'u4@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_5', 'u5@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_6', 'u6@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_7', 'u7@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_8', 'u8@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_9', 'u9@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_10', 'u10@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_11', 'u11@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_12', 'u12@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_13', 'u13@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_14', 'u14@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_15', 'u15@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_16', 'u16@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_17', 'u17@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_18', 'u18@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_19', 'u19@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_20', 'u20@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_21', 'u21@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_22', 'u22@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_23', 'u23@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_24', 'u24@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_25', 'u25@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_26', 'u26@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_27', 'u27@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_28', 'u28@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_29', 'u29@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_30', 'u30@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_31', 'u31@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_32', 'u32@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_33', 'u33@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_34', 'u34@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_35', 'u35@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_36', 'u36@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_37', 'u37@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_38', 'u38@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_39', 'u39@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_40', 'u40@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_41', 'u41@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_42', 'u42@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_43', 'u43@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_44', 'u44@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_45', 'u45@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_46', 'u46@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_47', 'u47@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_48', 'u48@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_49', 'u49@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_50', 'u50@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_51', 'u51@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_52', 'u52@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_53', 'u53@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_54', 'u54@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_55', 'u55@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_56', 'u56@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_57', 'u57@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_58', 'u58@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_59', 'u59@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_60', 'u60@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_61', 'u61@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_62', 'u62@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_63', 'u63@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_64', 'u64@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_65', 'u65@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_66', 'u66@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_67', 'u67@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_68', 'u68@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_69', 'u69@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_70', 'u70@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_71', 'u71@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_72', 'u72@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_73', 'u73@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_74', 'u74@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_75', 'u75@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_76', 'u76@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_77', 'u77@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_78', 'u78@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_79', 'u79@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_80', 'u80@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_81', 'u81@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_82', 'u82@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_83', 'u83@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_84', 'u84@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_85', 'u85@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_86', 'u86@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_87', 'u87@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_88', 'u88@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_89', 'u89@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_90', 'u90@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_91', 'u91@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_92', 'u92@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_93', 'u93@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_94', 'u94@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_95', 'u95@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_96', 'u96@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_97', 'u97@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_98', 'u98@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_99', 'u99@corp.com', 'Dev');
INSERT INTO users (username, email, job_title) VALUES ('user_100', 'u100@corp.com', 'Dev');