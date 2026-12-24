export { AgentMailerToolkit, createAgentMailerToolkit } from "./toolkit.js";
export { TOOL_DEFINITIONS, TOOL_PRESETS } from "./definitions.js";
export { redactSecrets, validateToolArguments } from "./schema-validator.js";
export type {
  AgentMailerClientLike,
  ApprovalDecision,
  ExternalWriteApprovalRequest,
  JsonSchemaObject,
  JsonSchemaProperty,
  JsonSchemaType,
  MutableJsonSchemaObject,
  MutableJsonSchemaProperty,
  ToolErrorCode,
  ToolExecuteOptions,
  ToolExecutionError,
  ToolExecutionResult,
  ToolkitOptions,
  ToolkitPreset,
  ToolkitTool,
  ToolSafetyTier,
  ValidateArgumentsOptions,
  ValidationIssue,
  ValidationResult,
} from "./types.js";
