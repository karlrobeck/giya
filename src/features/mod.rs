use clap::Parser;

pub mod project;

#[derive(Parser)]
pub struct Cli {
    /// Path to the SQLite database file (default: ./giya.db)
    #[clap(global = true, long, default_value = "./giya.db")]
    pub db_path: String,

    #[clap(subcommand)]
    pub commands: Commands,
}

#[derive(Parser)]
pub enum Commands {
    #[clap(subcommand)]
    Project(project::ProjectCommand),
}
