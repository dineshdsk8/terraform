variable "aws_region" {
  description = "AWS Region"
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  default     = "t3.micro"
}

variable "aws_access_key" {
  description = "AWS Access Key"
  type        = string
}  

variable "aws_secret_key" {
  description = "AWS Secret Key"
  type        = string
}

variable "key_name" {
  description = "EC2 Key Pair"
  type        = string
}

variable "ami_id" {
  description = "Ubuntu AMI ID for ap-south-1 region"
  type        = string
}