/*terraform {
  required_providers {
    local = {
        source = "hashicorp/local"
        version = "1.4.0"
    }
  }
}
resource "local_file" "example" {
    filename = "$(path.module)/hello.txt"
    content = var.content
    file_permission = "0644"
}
/*variable "content" {
    description = "the content of the file"
    type = string
    default = "Hello world! Not a content"
}*/
