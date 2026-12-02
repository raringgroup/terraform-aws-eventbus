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
##  schemas.tf
##
##  Schema registry and schema discoverer.
## ----------------------------------------------------------------------------


## Schema Registry
module "schema_registry_context" {
  source          = "git::https://github.com/raringgroup/terraform-null-context.git?ref=v0.1.0"
  context         = module.context.self
  id_length_limit = 64
  attributes      = ["events"]
}

resource "aws_schemas_registry" "schema_registry" {
  count = module.context.enabled && var.schema_registry_enabled ? 1 : 0

  name        = var.schema_registry_name != null ? var.schema_registry_name : module.schema_registry_context.id
  description = var.schema_registry_description

  tags = module.context.tags
}


## Schema Discoverer
## The discoverer writes to the service-managed discovered-schemas registry. It does not use the registry above and does not need schema_registry_enabled.
resource "aws_schemas_discoverer" "schema_discoverer" {
  count = module.context.enabled && var.schema_discoverer_enabled ? 1 : 0

  source_arn  = one(aws_cloudwatch_event_bus.event_bus[*].arn)
  description = var.schema_discoverer_description

  tags = module.context.tags
}
