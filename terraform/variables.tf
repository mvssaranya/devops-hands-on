variable "filename" {
  description = "Name of the file Terraform will create"
  type        = string
  default     = "hello.txt"
}

variable "file_content" {
  description = "Content to write into the file"
  type        = string
  default     = "Hello Saranya! Learning Terraform variables."
}