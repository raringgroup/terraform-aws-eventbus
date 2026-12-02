# Changelog

## v0.2.0

### Behavior change

- `eventbus_name` is now used. When it is set (non-empty) the bus is named exactly that value. In v0.1.0 the input was required but ignored and the bus was named `<context id>-eventbus`. A caller that sets `eventbus_name` gets a different bus name, and Terraform replaces the bus. Callers that omit it keep the v0.1.0 name.

### Fixed

- The bus policy is no longer created with an empty document when `policy_document` is `""` (the default). It is created only when `policy_document` is neither `null` nor `""`.

### Added

- Optional inputs, all off by default: `archive_enabled`, `archive_name`, `archive_retention_days`, `archive_event_pattern`, `archive_description`, `schema_registry_enabled`, `schema_registry_name`, `schema_registry_description`, `schema_discoverer_enabled`, `schema_discoverer_description`.
- Resources: `aws_cloudwatch_event_archive`, `aws_schemas_registry`, `aws_schemas_discoverer`.
- Outputs: `event_archive_arn`, `schema_registry_name`, `schema_registry_arn`, `schema_discoverer_id` (all null when disabled or off).
- Example `examples/domain-events`.

### Changed

- `eventbus_name` is optional (default `null`) and rejects a `/` in the name.

### Not included

- Archive replay is an on-demand action and is not provisioned by this module.

## v0.1.0

- First release under the Raring Group organisation.
