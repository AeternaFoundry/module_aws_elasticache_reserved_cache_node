variable "elasticache_reserved_cache_nodes" {
  description = <<EOT
Map of elasticache_reserved_cache_nodes, attributes below
Required:
    - reserved_cache_nodes_offering_id
Optional:
    - cache_node_count
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    reserved_cache_nodes_offering_id = string
    cache_node_count                 = optional(number)
    region                           = optional(string)
    tags                             = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

