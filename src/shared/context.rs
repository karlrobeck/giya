use std::rc::Rc;

use rusqlite::Connection;

#[derive(Debug, Clone)]
pub struct Context {
    pub connection: Rc<Connection>,
}
