use clap::Parser;

pub mod project;

#[derive(Parser)]
pub struct Cli {
    #[clap(subcommand)]
    pub commands: Commands,
}

#[derive(Parser)]
pub enum Commands {
    #[clap(subcommand)]
    Project(project::ProjectCommand),
}
