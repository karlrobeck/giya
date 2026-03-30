-- Drop projects table and indexes
DROP INDEX IF EXISTS idx_projects_status_deleted;
DROP INDEX IF EXISTS idx_projects_created_at;
DROP INDEX IF EXISTS idx_projects_status;
DROP TABLE IF EXISTS projects;
