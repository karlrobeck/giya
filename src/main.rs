use std::rc::Rc;

use clap::Parser;
use rusqlite::Connection;

use crate::{features::Cli, shared::traits::CliExecutor};

mod features;
mod shared;

fn main() -> anyhow::Result<()> {
    let cli = Cli::parse();

    // Open persistent SQLite database
    let connection = Connection::open(&cli.db_path)?;

    // Enable foreign key constraints
    connection.execute_batch("PRAGMA foreign_keys = ON;")?;

    let context = shared::context::Context {
        connection: Rc::new(connection),
    };

    match cli.commands {
        features::Commands::Project(project_command) => match project_command {
            features::project::ProjectCommand::New(args) => args.execute(&context),
        },
    }
}
