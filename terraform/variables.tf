variable "repository" {
  description = "Source repository"
  type        = string
}

variable "domain_name" {
  description = "The domain name to host site"
  type        = string
}

variable "comment" {
  description = "AWS Route53 Hosted Zone comment"
  type        = string
}

variable "aliases" {
  description = "Additional aliases for Cloudfront"
  type        = list(string)
  default     = []
}

variable "aws_profile" {
  description = "AWS CLI profile for workload access"
  type        = string
  default     = "terraform-workload"
}
