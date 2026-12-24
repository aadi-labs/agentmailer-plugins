import type {
  JsonSchemaObject,
  JsonSchemaProperty,
  MutableJsonSchemaObject,
  MutableJsonSchemaProperty,
} from "../types.js";

export function isPlainObject(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

export function cloneSchemaProperty(prop: JsonSchemaProperty): MutableJsonSchemaProperty {
  const cloned: Record<string, unknown> = {};

  if (prop.type !== undefined) {
    cloned.type = Array.isArray(prop.type) ? [...prop.type] : prop.type;
  }
  if (prop.description !== undefined) cloned.description = prop.description;
  if (prop.enum !== undefined) cloned.enum = [...prop.enum];
  if (prop.minimum !== undefined) cloned.minimum = prop.minimum;
  if (prop.maximum !== undefined) cloned.maximum = prop.maximum;
  if (prop.minLength !== undefined) cloned.minLength = prop.minLength;
  if (prop.maxLength !== undefined) cloned.maxLength = prop.maxLength;
  if (prop.minItems !== undefined) cloned.minItems = prop.minItems;
  if (prop.maxItems !== undefined) cloned.maxItems = prop.maxItems;
  if (prop.items !== undefined) cloned.items = cloneSchemaProperty(prop.items);
  if (prop.properties !== undefined) {
    const nextProps: Record<string, MutableJsonSchemaProperty> = {};
    for (const [key, child] of Object.entries(prop.properties)) {
      nextProps[key] = cloneSchemaProperty(child);
    }
    cloned.properties = nextProps;
  }
  if (prop.required !== undefined) cloned.required = [...prop.required];
  if (prop.additionalProperties !== undefined) {
    cloned.additionalProperties =
      typeof prop.additionalProperties === "boolean"
        ? prop.additionalProperties
        : cloneSchemaProperty(prop.additionalProperties);
  }

  return cloned as MutableJsonSchemaProperty;
}

export function cloneSchemaObject(schema: JsonSchemaObject): MutableJsonSchemaObject {
  return cloneSchemaProperty(schema) as MutableJsonSchemaObject;
}
