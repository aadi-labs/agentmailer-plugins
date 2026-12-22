pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct A2AContextDetail {
    #[serde(default)]
    pub id: String,
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub tasks: Vec<HashMap<String, serde_json::Value>>,
    /// Additional properties that are not part of the defined schema.
    #[serde(flatten)]
    pub extra: std::collections::HashMap<String, serde_json::Value>,
}

impl A2AContextDetail {
    pub fn builder() -> A2AContextDetailBuilder {
        <A2AContextDetailBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AContextDetailBuilder {
    id: Option<String>,
    name: Option<String>,
    tasks: Option<Vec<HashMap<String, serde_json::Value>>>,
}

impl A2AContextDetailBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    pub fn tasks(mut self, value: Vec<HashMap<String, serde_json::Value>>) -> Self {
        self.tasks = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AContextDetail`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](A2AContextDetailBuilder::id)
    /// - [`name`](A2AContextDetailBuilder::name)
    /// - [`tasks`](A2AContextDetailBuilder::tasks)
    pub fn build(self) -> Result<A2AContextDetail, BuildError> {
        Ok(A2AContextDetail {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            name: self.name.ok_or_else(|| BuildError::missing_field("name"))?,
            tasks: self
                .tasks
                .ok_or_else(|| BuildError::missing_field("tasks"))?,
            extra: Default::default(),
        })
    }
}
