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

variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region for the VPC connector"
  type        = string
}

variable "connector_name" {
  description = "Name of the VPC Access Connector"
  type        = string
}

variable "vpc_network" {
  description = "The VPC network name to attach the connector to"
  type        = string
}

variable "ip_cidr_range" {
  description = "The IP CIDR range for the VPC connector (must be /28)"
  type        = string
  default     = "10.0.176.0/28"
}

variable "min_instances" {
  description = "Minimum number of connector instances"
  type        = number
  default     = 2
}

variable "max_instances" {
  description = "Maximum number of connector instances"
  type        = number
  default     = 3
}
