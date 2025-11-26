terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = ">= 3.0.0"
    }
  }
}

resource "null_resource" "hello" {
  provisioner "local-exec" {
    # use cmd so this runs consistently on Windows PowerShell
    command = "cmd /c echo Hello from Terraform > hello.txt"
  }
}

output "hello_file" {
  value = "${path.module}/hello.txt"
}
