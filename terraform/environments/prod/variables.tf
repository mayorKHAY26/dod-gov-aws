variable "project_name" {
  default = "dod-rmf"
}

variable "environment" {
  default = "prod"
}

variable "vpc_cidr" {
  default = "10.1.0.0/16"
}

variable "public_subnet_cidrs" {
  type = list(string)

  default = [
    "10.1.1.0/24",
    "10.1.2.0/24"
  ]
}

variable "private_subnet_cidrs" {
  type = list(string)

  default = [
    "10.1.11.0/24",
    "10.1.12.0/24"
  ]
}

variable "azs" {
  type = list(string)

  default = [
    "us-east-1a",
    "us-east-1b"
  ]
}