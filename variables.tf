variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "cluster_name" {
  type    = string
  default = "prod-eks-cluster"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  type        = list(string)
  description = "If empty, module will create subnets"
  default     = []
}

variable "private_subnets" {
  type        = list(string)
  description = "If empty, module will create subnets"
  default     = []
}

variable "node_groups" {
  type = map(any)
  default = {
    worker-ng-1 = {
      desired_capacity     = 2
      max_capacity         = 4
      min_capacity         = 2
      instance_types       = ["t3.medium"]
      asg_desired_capacity = 2
      key_name             = "my-ssh-key"
    }
  }
}