# Copyright 2025 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

variable "project_id" {}
variable "region" {}
variable "db_name" { default = "creative_studio" }
variable "db_user" { default = "studio_user" }
variable "db_password" { sensitive = true }

variable "vpc_network" {
  description = "The VPC network for private IP connectivity"
  type        = string
}

variable "private_ip_range_name" {
  description = "Name of the allocated IP range for Google Service Networking"
  type        = string
  default     = "google-managed-services-island-network"
}

variable "private_ip_address" {
  description = "Starting IP address for the private range"
  type        = string
  default     = "10.1.0.0"
}

variable "private_ip_prefix_length" {
  description = "Prefix length for the private IP range"
  type        = number
  default     = 16
}
