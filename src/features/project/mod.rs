use clap::Parser;

pub mod delete;
pub mod export;
pub mod list;
pub mod new;
pub mod rename;

#[derive(Debug, Clone, Parser)]
pub enum ProjectCommand {
    New(new::NewProjectArgs),
    // List(list::ListProjectsArgs),
    // Delete(delete::DeleteProjectArgs),
    // Rename(rename::RenameProjectArgs),
    // Export(export::ExportProjectArgs),
}
