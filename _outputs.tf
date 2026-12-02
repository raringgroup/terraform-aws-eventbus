## ----------------------------------------------------------------------------
##  Copyright 2026 Raring Group LLC
##
##  Licensed under the Apache License, Version 2.0 (the "License");
##  you may not use this file except in compliance with the License.
##  You may obtain a copy of the License at
##
##     http://www.apache.org/licenses/LICENSE-2.0
##
##  Unless required by applicable law or agreed to in writing, software
##  distributed under the License is distributed on an "AS IS" BASIS,
##  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
##  See the License for the specific language governing permissions and
##  limitations under the License.
## ----------------------------------------------------------------------------

## ----------------------------------------------------------------------------
##  ./_outputs.tf
##  This file contains code written only by Raring Group LLC.
## ----------------------------------------------------------------------------

output "event_bus_arn" {
  value = try(aws_cloudwatch_event_bus.event_bus[0].arn, null)
}

output "event_bus_name" {
  value = try(aws_cloudwatch_event_bus.event_bus[0].name, null)
}

output "event_archive_arn" {
  description = "ARN of the event archive (null when disabled or when archive_enabled is false)."
  value       = one(aws_cloudwatch_event_archive.event_archive[*].arn)
}

output "schema_registry_name" {
  description = "Name of the schema registry (null when disabled or when schema_registry_enabled is false)."
  value       = one(aws_schemas_registry.schema_registry[*].name)
}

output "schema_registry_arn" {
  description = "ARN of the schema registry (null when disabled or when schema_registry_enabled is false)."
  value       = one(aws_schemas_registry.schema_registry[*].arn)
}

output "schema_discoverer_id" {
  description = "Id of the schema discoverer (null when disabled or when schema_discoverer_enabled is false)."
  value       = one(aws_schemas_discoverer.schema_discoverer[*].id)
}
