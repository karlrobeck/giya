use std::rc::Rc;

use clap::Parser;
use rusqlite::Connection;

use crate::{features::Cli, shared::traits::CliExecutor};

mod features;
mod shared;

fn main() -> anyhow::Result<()> {
    let cli = Cli::parse();

    let connection = Connection::open_in_memory()?;

    let context = shared::context::Context {
        connection: Rc::new(connection),
    };

    match cli.commands {
        features::Commands::Project(project_command) => match project_command {
            features::project::ProjectCommand::New(args) => args.execute(&context),
        },
    }
}
