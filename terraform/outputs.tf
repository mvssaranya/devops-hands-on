output "created_file_path" {
  description = "Path of the file created by Terraform"
  value       = local_file.demo.filename
}

output "created_file_content" {
  description = "Content of the file created by Terraform"
  value       = local_file.demo.content
}