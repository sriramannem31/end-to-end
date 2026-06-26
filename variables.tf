variable "vpc_cidr" {
  description = "VPC_CIDR RANGE"
  type        = string
}

variable "subnet_cidr" {
  description = "subnet CIDRS"
  type        = list(string)

}

variable "subnet_names" {
  description = "Subnet names"
  type        = list(string)

}