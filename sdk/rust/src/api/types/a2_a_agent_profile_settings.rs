pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2AAgentProfileSettings {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub name: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub description: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub skills: Option<Vec<A2AAgentProfileSettingsSkillsItem>>,
}

impl A2AAgentProfileSettings {
    pub fn builder() -> A2AAgentProfileSettingsBuilder {
        <A2AAgentProfileSettingsBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AAgentProfileSettingsBuilder {
    name: Option<String>,
    description: Option<String>,
    skills: Option<Vec<A2AAgentProfileSettingsSkillsItem>>,
}

impl A2AAgentProfileSettingsBuilder {
    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    pub fn description(mut self, value: impl Into<String>) -> Self {
        self.description = Some(value.into());
        self
    }

    pub fn skills(mut self, value: Vec<A2AAgentProfileSettingsSkillsItem>) -> Self {
        self.skills = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AAgentProfileSettings`].
    pub fn build(self) -> Result<A2AAgentProfileSettings, BuildError> {
        Ok(A2AAgentProfileSettings {
            name: self.name,
            description: self.description,
            skills: self.skills,
        })
    }
}
