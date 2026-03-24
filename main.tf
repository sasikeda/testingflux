terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

resource "null_resource" "hello" {
  triggers = {
    message = "Hello from tf-controller on OpenShift"
  }
}

output "message" {
  value = null_resource.hello.triggers.message
}
