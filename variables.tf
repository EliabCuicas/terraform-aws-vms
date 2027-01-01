##Variables Red##
variable "vpc_cidr" {
  description = "CIDR block for the servers VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for the servers subnet"
  type        = string
}