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
##  archive.tf
##
##  Event archive for the bus.
## ----------------------------------------------------------------------------


## Event Archive
## Archived events can be replayed on demand. Replay is an action, not a resource, and is not provisioned here.
resource "aws_cloudwatch_event_archive" "event_archive" {
  count = module.context.enabled && var.archive_enabled ? 1 : 0

  name             = var.archive_name != null ? var.archive_name : "${local.event_bus_name}-archive"
  description      = var.archive_description
  event_source_arn = one(aws_cloudwatch_event_bus.event_bus[*].arn)
  retention_days   = var.archive_retention_days
  event_pattern    = var.archive_event_pattern == null ? null : jsonencode(var.archive_event_pattern)
}
