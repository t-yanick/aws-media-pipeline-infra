variable "aws_region" {
    description = "The AWS region to deploy resources into"
    type        = string
    default     = "ca-central-1"
}
variable "project_name" {
    description = "AWS Media Pipeline"
    type = string
    default = "aws-media-pipeline"
}