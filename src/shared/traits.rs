use clap::Args;

use crate::shared::context::Context;

pub trait CliExecutor
where
    Self: Args + Sized,
{
    fn execute(&self, context: &Context) -> anyhow::Result<()>;
}
