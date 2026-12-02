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
##  ./_variables.tf
##  This file contains code written only by Raring Group LLC.
## ----------------------------------------------------------------------------

variable "eventbus_name" {
  type        = string
  default     = null
  description = "(Optional) The exact name of the event bus. When set, the bus is named exactly this (no context id, no \"eventbus\" attribute). When null or empty, the bus is named from the context id plus the attribute \"eventbus\", as in v0.1.0. The names of custom event buses can't contain the / character. To create a partner event bus, ensure the name matches the event_source_name."

  validation {
    condition     = var.eventbus_name == null || !can(regex("/", var.eventbus_name))
    error_message = "eventbus_name can't contain the / character."
  }
}

variable "kms_key_identifier" {
  type        = string
  default     = null
  description = "Optional) The identifier of the AWS KMS customer managed key for EventBridge to use, if you choose to use a customer managed key to encrypt events on this event bus. The identifier can be the key Amazon Resource Name (ARN), KeyId, key alias, or key alias ARN."
}

variable "event_source_name" {
  type        = string
  default     = null
  description = "(Optional) The partner event source that the new event bus will be matched with. Must match eventbus_name."
}

variable "policy_document" {
  type        = string
  default     = ""
  description = "(Optional) The text of the policy. For more information about building AWS IAM policy documents with Terraform, see the AWS IAM Policy Document Guide."
}


## Archive
variable "archive_enabled" {
  type        = bool
  default     = false
  description = "Create an event archive for the bus."
}

variable "archive_name" {
  type        = string
  default     = null
  description = "Name of the archive (up to 48 characters). When null, \"<bus name>-archive\"."
}

variable "archive_retention_days" {
  type        = number
  default     = 0
  description = "Days to retain archived events. 0 retains them indefinitely."

  validation {
    condition     = var.archive_retention_days >= 0
    error_message = "archive_retention_days must be 0 or greater."
  }
}

variable "archive_event_pattern" {
  type        = any
  default     = null
  description = "Event pattern that selects what is archived, as an HCL value encoded with jsonencode. When null, every event on the bus is archived."
}

variable "archive_description" {
  type        = string
  default     = null
  description = "Description of the archive."
}


## Schemas
variable "schema_registry_enabled" {
  type        = bool
  default     = false
  description = "Create an EventBridge schema registry."
}

variable "schema_registry_name" {
  type        = string
  default     = null
  description = "Name of the schema registry. When null, the context id with the attribute \"events\"."
}

variable "schema_registry_description" {
  type        = string
  default     = null
  description = "Description of the schema registry."
}

variable "schema_discoverer_enabled" {
  type        = bool
  default     = false
  description = "Create a schema discoverer for the bus. It writes to the service-managed discovered-schemas registry, so it is independent of schema_registry_enabled."
}

variable "schema_discoverer_description" {
  type        = string
  default     = null
  description = "Description of the schema discoverer."
}
