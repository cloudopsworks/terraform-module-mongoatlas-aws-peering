##
# (c) 2021-2026
#     Cloud Ops Works LLC - https://cloudops.works/
#     Find us on:
#       GitHub: https://github.com/cloudopsworks
#       WebSite: https://cloudops.works
#     Distributed Under Apache v2.0 License
#

# project_id: "" # (Optional) Atlas project ID. Takes precedence over project_name. Default: "".
variable "project_id" {
  description = "Atlas project ID for the peering connection. Takes precedence over project_name; provide one of them."
  type        = string
  default     = ""
}

# project_name: "" # (Optional) A nonempty name triggers lookup even if project_id is set. Supply only one selector.
variable "project_name" {
  description = "Atlas project name used for the peering connection when project_id is empty."
  type        = string
  default     = ""
}

# atlas_container_id: "container-id" # (Required) The ID of the Atlas network container for this peering.
variable "atlas_container_id" {
  description = "(Required) The ID of the MongoDB Atlas network container to peer with."
  type        = string
}

## settings:
#   enable_vpc_dns_resolution: true     # (Optional) Allow DNS resolution across the peering connection. Default: true
#   enable_vpc_route_tables: false      # (Optional) Add Atlas CIDR routes to the VPC route tables. Default: false
#   enable_mongo_ip_access_list: false  # Required key (no fallback). If true, add the actual VPC CIDR to the Atlas project IP access list.
variable "settings" {
  description = "(Optional) Behaviour settings for the peering module. Controls DNS resolution, route table updates, and Atlas IP access list."
  type        = any
  default     = {}
}

## vpc:
#   vpc_id: "vpc-12345678"          # (Required) The ID of the AWS VPC to peer with.
#   region: "us-east-1"             # (Required) The AWS region of the VPC (e.g. us-east-1, eu-west-1). Default: "us-east-1"
#   cidr_block: "10.0.0.0/16"      # (Required) The CIDR block of the AWS VPC. Default: "0.0.0.0/0"
#   route_table_ids: []             # (Optional) List of route table IDs to update when enable_vpc_route_tables is true. Default: []
variable "vpc" {
  description = "(Required) The AWS VPC configuration for the peering connection."
  type = object({
    vpc_id          = string
    region          = string
    cidr_block      = string
    route_table_ids = list(string)
  })
  default = {
    vpc_id          = ""
    region          = "us-east-1"
    cidr_block      = "0.0.0.0/0"
    route_table_ids = []
  }
}
