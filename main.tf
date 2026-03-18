data "terraform_remote_state" "security_project" {
  backend = "remote"

  config = {
    organization = "terraformlabs-org"
    
    workspaces = {
      name = "network-project"
    }
  }
}

output "network_public_ips" {
  description = "All public IP addresses defined in the network project workspace"
  value = data.terraform_remote_state.security_project.outputs.public_ips
}
