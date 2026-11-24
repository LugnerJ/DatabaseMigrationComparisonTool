CREATE SCHEMA research;
CREATE TABLE research.organizations (organization_id bigserial PRIMARY KEY, name text NOT NULL UNIQUE, created_at timestamptz NOT NULL DEFAULT now(), active boolean NOT NULL DEFAULT true);
CREATE TABLE research.projects (project_id bigserial PRIMARY KEY, organization_id bigint NOT NULL REFERENCES research.organizations(organization_id), title text NOT NULL, budget numeric(16,2) NOT NULL CHECK (budget >= 0), start_date date NOT NULL, end_date date, status text NOT NULL DEFAULT 'planned');
CREATE TABLE research.team_members (member_id bigserial PRIMARY KEY, project_id bigint NOT NULL REFERENCES research.projects(project_id), full_name text NOT NULL, role text NOT NULL, hours_allocated numeric(6,2) NOT NULL DEFAULT 0, UNIQUE(project_id, full_name));
CREATE TABLE research.project_documents (document_id bigserial PRIMARY KEY, project_id bigint NOT NULL REFERENCES research.projects(project_id), file_name text NOT NULL, file_type text NOT NULL, uploaded_by text NOT NULL, uploaded_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE research.audit_logs (audit_id bigserial PRIMARY KEY, project_id bigint REFERENCES research.projects(project_id), action text NOT NULL, performed_by text NOT NULL, performed_at timestamptz NOT NULL DEFAULT now(), metadata json);
CREATE TABLE research.external_resources (resource_id bigserial PRIMARY KEY, organization_id bigint NOT NULL REFERENCES research.organizations(organization_id), provider text NOT NULL, contact_email text NOT NULL, contract_start date, contract_end date);
CREATE TABLE research.resource_allocations (allocation_id bigserial PRIMARY KEY, member_id bigint NOT NULL REFERENCES research.team_members(member_id) ON DELETE CASCADE, allocation_percentage numeric(5,2) NOT NULL CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100), allocation_notes text);
CREATE USER research_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER research_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA research TO research_analyst;
GRANT USAGE ON SCHEMA research TO research_manager;
GRANT SELECT, INSERT ON research.organizations TO research_analyst;
GRANT SELECT, INSERT, UPDATE ON research.projects TO research_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON research.team_members TO research_manager;
GRANT SELECT, INSERT ON research.project_documents TO research_manager;
GRANT SELECT ON research.audit_logs TO research_manager;
GRANT SELECT, INSERT ON research.external_resources TO research_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON research.resource_allocations TO research_manager