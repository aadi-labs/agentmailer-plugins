pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
#[serde(untagged)]
pub enum A2AExternalCallSchema0 {
    String(String),

    Double(f64),

    Boolean(bool),

    OptionalA2AExternalCallSchema0List(Vec<Option<A2AExternalCallSchema0>>),

    StringToOptionalA2AExternalCallSchema0Map(HashMap<String, Option<A2AExternalCallSchema0>>),
}

impl A2AExternalCallSchema0 {
    pub fn is_string(&self) -> bool {
        matches!(self, Self::String(_))
    }

    pub fn is_double(&self) -> bool {
        matches!(self, Self::Double(_))
    }

    pub fn is_boolean(&self) -> bool {
        matches!(self, Self::Boolean(_))
    }

    pub fn is_optional_a2a_external_call_schema0_list(&self) -> bool {
        matches!(self, Self::OptionalA2AExternalCallSchema0List(_))
    }

    pub fn is_string_to_optional_a2a_external_call_schema0_map(&self) -> bool {
        matches!(self, Self::StringToOptionalA2AExternalCallSchema0Map(_))
    }

    pub fn as_string(&self) -> Option<&str> {
        match self {
            Self::String(value) => Some(value),
            _ => None,
        }
    }

    pub fn into_string(self) -> Option<String> {
        match self {
            Self::String(value) => Some(value),
            _ => None,
        }
    }

    pub fn as_double(&self) -> Option<&f64> {
        match self {
            Self::Double(value) => Some(value),
            _ => None,
        }
    }

    pub fn into_double(self) -> Option<f64> {
        match self {
            Self::Double(value) => Some(value),
            _ => None,
        }
    }

    pub fn as_boolean(&self) -> Option<&bool> {
        match self {
            Self::Boolean(value) => Some(value),
            _ => None,
        }
    }

    pub fn into_boolean(self) -> Option<bool> {
        match self {
            Self::Boolean(value) => Some(value),
            _ => None,
        }
    }

    pub fn as_optional_a2a_external_call_schema0_list(
        &self,
    ) -> Option<&Vec<Option<A2AExternalCallSchema0>>> {
        match self {
            Self::OptionalA2AExternalCallSchema0List(value) => Some(value),
            _ => None,
        }
    }

    pub fn into_optional_a2a_external_call_schema0_list(
        self,
    ) -> Option<Vec<Option<A2AExternalCallSchema0>>> {
        match self {
            Self::OptionalA2AExternalCallSchema0List(value) => Some(value),
            _ => None,
        }
    }

    pub fn as_string_to_optional_a2a_external_call_schema0_map(
        &self,
    ) -> Option<&HashMap<String, Option<A2AExternalCallSchema0>>> {
        match self {
            Self::StringToOptionalA2AExternalCallSchema0Map(value) => Some(value),
            _ => None,
        }
    }

    pub fn into_string_to_optional_a2a_external_call_schema0_map(
        self,
    ) -> Option<HashMap<String, Option<A2AExternalCallSchema0>>> {
        match self {
            Self::StringToOptionalA2AExternalCallSchema0Map(value) => Some(value),
            _ => None,
        }
    }
}
