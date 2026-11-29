terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "lab" {
  input = "Bash scripting lab"
}

output "lab_value" {
  value = terraform_data.lab.output
}
