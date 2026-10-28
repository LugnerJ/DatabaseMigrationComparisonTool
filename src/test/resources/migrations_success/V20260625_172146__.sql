CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app;
GRANT USAGE ON SCHEMA app TO app_admin;
GRANT USAGE ON SCHEMA app TO app_user;
GRANT USAGE ON SCHEMA app TO readonly_user;
CREATE TABLE app.organizations (
  id bigserial PRIMARY KEY,
  name varchar(255) NOT NULL UNIQUE,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.users (
  id bigserial PRIMARY KEY,
  organization_id bigint NOT NULL REFERENCES app.organizations(id) ON DELETE CASCADE,
  username varchar(100) NOT NULL UNIQUE,
  email varchar(255) NOT NULL UNIQUE,
  password_hash varchar(255) NOT NULL,
  user_role varchar(50) NOT NULL DEFAULT 'member',
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.projects (
  id bigserial PRIMARY KEY,
  organization_id bigint NOT NULL REFERENCES app.organizations(id) ON DELETE CASCADE,
  name varchar(255) NOT NULL,
  description text,
  status varchar(50) NOT NULL DEFAULT 'active',
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE(organization_id, name)
);
CREATE TABLE app.tasks (
  id bigserial PRIMARY KEY,
  project_id bigint NOT NULL REFERENCES app.projects(id) ON DELETE CASCADE,
  title varchar(255) NOT NULL,
  description text,
  assigned_user_id bigint REFERENCES app.users(id),
  status varchar(50) NOT NULL DEFAULT 'pending',
  due_date date,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.time_entries (
  id bigserial PRIMARY KEY,
  task_id bigint NOT NULL REFERENCES app.tasks(id) ON DELETE CASCADE,
  user_id bigint NOT NULL REFERENCES app.users(id) ON DELETE CASCADE,
  start_time timestamptz NOT NULL,
  end_time timestamptz NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.audit_logs (
  id bigserial PRIMARY KEY,
  event_type varchar(100) NOT NULL,
  schema_name varchar(100) NOT NULL,
  table_name varchar(100) NOT NULL,
  record_id bigint,
  changed_data json,
  performed_by bigint REFERENCES app.users(id),
  performed_at timestamptz NOT NULL DEFAULT now()
);
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT SELECT, INSERT, UPDATE ON app.organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON app.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON app.tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON app.time_entries TO app_user;
GRANT SELECT ON app.users TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO readonly_user;