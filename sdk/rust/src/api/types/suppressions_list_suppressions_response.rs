pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ListSuppressionsResponse {
    #[serde(default)]
    pub suppressions: Vec<Suppression>,
    #[serde(rename = "nextCursor")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub next_cursor: Option<String>,
}

impl ListSuppressionsResponse {
    pub fn builder() -> ListSuppressionsResponseBuilder {
        <ListSuppressionsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListSuppressionsResponseBuilder {
    suppressions: Option<Vec<Suppression>>,
    next_cursor: Option<String>,
}

impl ListSuppressionsResponseBuilder {
    pub fn suppressions(mut self, value: Vec<Suppression>) -> Self {
        self.suppressions = Some(value);
        self
    }

    pub fn next_cursor(mut self, value: impl Into<String>) -> Self {
        self.next_cursor = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ListSuppressionsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`suppressions`](ListSuppressionsResponseBuilder::suppressions)
    pub fn build(self) -> Result<ListSuppressionsResponse, BuildError> {
        Ok(ListSuppressionsResponse {
            suppressions: self
                .suppressions
                .ok_or_else(|| BuildError::missing_field("suppressions"))?,
            next_cursor: self.next_cursor,
        })
    }
}
