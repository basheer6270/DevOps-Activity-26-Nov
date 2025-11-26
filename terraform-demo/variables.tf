variable "region" {
  description = "Logical region for the demo"
  type        = string
  default     = "local-region-1"
}

variable "instance_count" {
  description = "Number of simulated web instances"
  type        = number
  default     = 2
}

variable "instance_type" {
  description = "Simulated instance type"
  type        = string
  default     = "t2.micro-sim"
}
