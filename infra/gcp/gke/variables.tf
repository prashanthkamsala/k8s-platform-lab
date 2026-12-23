variable "project_id" {
  type    = string
  default = "project-0732a8d8-67b9-48c8-a9d"
}

variable "region" {
  type    = string
  default = "asia-south1"
}

variable "zone" {
  type    = string
  default = "asia-south1-a"
}

variable "cluster_name" {
  type    = string
  default = "platform-gke-prod"
}

variable "authorized_cidr" {
  description = "Your current public IP in /32 CIDR format for control plane access"
  type        = string
}