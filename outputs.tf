output "fis_safety_lever_states_arn" {
  description = "Map of arn values across all fis_safety_lever_states, keyed the same as var.fis_safety_lever_states except keys with no arn are omitted"
  value       = { for k, v in aws_fis_safety_lever_state.fis_safety_lever_states : k => v.arn if v.arn != null && length(v.arn) > 0 }
}
output "fis_safety_lever_states_region" {
  description = "Map of region values across all fis_safety_lever_states, keyed the same as var.fis_safety_lever_states except keys with no region are omitted"
  value       = { for k, v in aws_fis_safety_lever_state.fis_safety_lever_states : k => v.region if v.region != null && length(v.region) > 0 }
}
output "fis_safety_lever_states_state" {
  description = "Map of state values across all fis_safety_lever_states, keyed the same as var.fis_safety_lever_states except keys with no state are omitted"
  value       = { for k, v in aws_fis_safety_lever_state.fis_safety_lever_states : k => v.state if v.state != null && length(v.state) > 0 }
}

