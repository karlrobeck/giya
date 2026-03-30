-- Create requirements table
CREATE TABLE IF NOT EXISTS requirements (
    code TEXT PRIMARY KEY NOT NULL,
    project_code TEXT NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    type TEXT NOT NULL CHECK (type IN ('Functional', 'Non-Functional')),
    priority TEXT NOT NULL CHECK (priority IN ('High', 'Medium', 'Low')),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    UNIQUE(code),
    FOREIGN KEY (project_code) REFERENCES projects(code) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Create indexes for efficient querying
CREATE INDEX idx_requirements_project_code ON requirements(project_code) WHERE deleted_at IS NULL;
CREATE INDEX idx_requirements_type ON requirements(type) WHERE deleted_at IS NULL;
CREATE INDEX idx_requirements_priority ON requirements(priority) WHERE deleted_at IS NULL;
-- Composite index for filtering requirements by project and priority
CREATE INDEX idx_requirements_project_priority ON requirements(project_code, priority) WHERE deleted_at IS NULL;
