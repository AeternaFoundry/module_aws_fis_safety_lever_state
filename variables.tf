variable "fis_safety_lever_states" {
  description = <<EOT
Map of fis_safety_lever_states, attributes below
Optional:
    - region
    - state (block):
        - reason (required)
        - status (required)
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    region = optional(string)
    state = optional(list(object({
      reason = string
      status = string
    })))
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
}

