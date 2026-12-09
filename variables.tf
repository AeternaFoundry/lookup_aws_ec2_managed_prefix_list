variable "ec2_managed_prefix_list_lookup" {
  description = <<EOT
Map of ec2_managed_prefix_list_lookup, attributes below
Optional:
    - name
    - region
    - tags
    - filter (block):
        - name (required)
        - values (required)
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name   = optional(string)
    region = optional(string)
    tags   = optional(map(string))
    filter = optional(list(object({
      name   = string
      values = set(string)
    })))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
}

