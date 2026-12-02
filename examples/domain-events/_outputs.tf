## ----------------------------------------------------------------------------
## Copyright 2026 Raring Group LLC
##
## Licensed under the Apache License, Version 2.0 (the "License");
## you may not use this file except in compliance with the License.
## You may obtain a copy of the License at
##
##     http://www.apache.org/licenses/LICENSE-2.0
##
## Unless required by applicable law or agreed to in writing, software
## distributed under the License is distributed on an "AS IS" BASIS,
## WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
## See the License for the specific language governing permissions and
## limitations under the License.
## ----------------------------------------------------------------------------
##
##  examples/domain-events/_outputs.tf
##
##  Output values.
## ----------------------------------------------------------------------------

output "event_bus_name" {
  description = "Name of the event bus."
  value       = module.eventbus.event_bus_name
}

output "event_bus_arn" {
  description = "ARN of the event bus."
  value       = module.eventbus.event_bus_arn
}

output "event_archive_arn" {
  description = "ARN of the event archive."
  value       = module.eventbus.event_archive_arn
}

output "schema_registry_name" {
  description = "Name of the schema registry."
  value       = module.eventbus.schema_registry_name
}

output "schema_discoverer_id" {
  description = "Id of the schema discoverer."
  value       = module.eventbus.schema_discoverer_id
}
