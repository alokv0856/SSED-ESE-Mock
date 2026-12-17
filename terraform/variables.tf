variable "environment" {
  description = "Deployment environment label"
  type        = string
  default     = "local"
}

variable "frontend_image" {
  description = "Frontend container image"
  type        = string
  default     = "localhost:5000/ssed-frontend:1.0.0"
}

variable "backend_image" {
  description = "Backend container image"
  type        = string
  default     = "localhost:5000/ssed-backend:1.0.0"
}

variable "frontend_host_port" {
  description = "Host port exposed for the frontend Nginx proxy"
  type        = number
  default     = 8080
}

variable "db_name" {
  description = "PostgreSQL database name"
  type        = string
  default     = "taskflow"
}

variable "db_user" {
  description = "PostgreSQL user"
  type        = string
  default     = "taskflow_user"
}

variable "db_password" {
  description = "PostgreSQL password (set via TF_VAR_db_password)"
  type        = string
  sensitive   = true
  default     = "taskflow_local_dev"
}

variable "jwt_secret" {
  description = "JWT signing secret (set via TF_VAR_jwt_secret)"
  type        = string
  sensitive   = true
  default     = "taskflow_local_jwt_dev"
}
