use clap::Args;

use crate::shared::traits::CliExecutor;

#[derive(Debug, Clone, Args)]
pub struct NewProjectArgs {
    /// The name of the new project
    #[clap(short, long)]
    name: String,
}

impl CliExecutor for NewProjectArgs {
    fn execute(&self, context: &crate::shared::context::Context) -> anyhow::Result<()> {
        println!("Creating new project: {}", self.name);
        println!("Using database connection: {:?}", context.connection);

        Ok(())
    }
}
