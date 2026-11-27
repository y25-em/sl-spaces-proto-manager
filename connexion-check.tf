data "spacelift_account" "current" {}

output "spacelift_account_name" {
  value = data.spacelift_account.current.name
}