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
##  examples/domain-events/main.tf
##
##  The Domain Events Bus: an exact bus name, a resource policy, a 90 day archive, a schema registry and the schema discoverer.
## ----------------------------------------------------------------------------

data "aws_caller_identity" "current" {}

locals {
  # The bus name is fixed, so the bus ARN can be built before the bus exists.
  eventbus_name = "ups-rcon-dev-core-domain-events"
  account_id    = data.aws_caller_identity.current.account_id
  eventbus_arn  = "arn:aws:events:${var.region}:${local.account_id}:event-bus/${local.eventbus_name}"
}

## Resource policy: PutEvents from this account only
data "aws_iam_policy_document" "eventbus_policy" {
  statement {
    sid       = "AllowOwnAccountPutEvents"
    effect    = "Allow"
    actions   = ["events:PutEvents"]
    resources = [local.eventbus_arn]

    principals {
      type        = "AWS"
      identifiers = [local.account_id]
    }
  }

  statement {
    sid       = "DenyOtherAccountsPutEvents"
    effect    = "Deny"
    actions   = ["events:PutEvents"]
    resources = [local.eventbus_arn]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringNotEquals"
      variable = "aws:PrincipalAccount"
      values   = [local.account_id]
    }
  }
}

module "eventbus" {
  source  = "../../"
  context = module.context.self

  eventbus_name   = local.eventbus_name
  policy_document = data.aws_iam_policy_document.eventbus_policy.json

  # Archive every event for 90 days.
  archive_enabled        = true
  archive_retention_days = 90
  archive_description    = "Every event on the Domain Events Bus, kept for 90 days."

  # Schema registry and discoverer.
  schema_registry_enabled     = true
  schema_registry_name        = "ups-rcon-dev-core-events"
  schema_registry_description = "Schemas of the Domain Events Bus."
  schema_discoverer_enabled   = true
}
