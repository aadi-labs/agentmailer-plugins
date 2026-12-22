pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2AContextRename {
    #[serde(default)]
    pub name: String,
}

impl A2AContextRename {
    pub fn builder() -> A2AContextRenameBuilder {
        <A2AContextRenameBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AContextRenameBuilder {
    name: Option<String>,
}

impl A2AContextRenameBuilder {
    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`A2AContextRename`].
    /// This method will fail if any of the following fields are not set:
    /// - [`name`](A2AContextRenameBuilder::name)
    pub fn build(self) -> Result<A2AContextRename, BuildError> {
        Ok(A2AContextRename {
            name: self.name.ok_or_else(|| BuildError::missing_field("name"))?,
        })
    }
}
