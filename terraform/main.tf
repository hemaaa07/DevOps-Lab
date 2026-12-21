terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "s3" {
    bucket = "hemaa-s3-bucket"
    key    ="terraform-dev.tfstate" 
    region="us-east-2"   
  }
}

provider "aws" {
  region = "us-east-2"
}
/*resource "aws_secretsmanager_secret" "mysecret" {
  name = "my-demo-secret"
}
resource "aws_secretsmanager_secret_version" "secret_value" {
  secret_id = aws_secretsmanager_secret.mysecret.id

  secret_string = jsondecode({
    username="admin"
    password=
  })
  
}*/

provider "aws" {
  # Configuration options
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key
  region = var.aws_region
}
provider "azurerm" {
  
}
resource "aws_vpc" "vpc01" {
  
}
resource "aws_ami" "example" {
  name                = "terraform-example"
  virtualization_type = "hvm"
  root_device_name    = "/dev/xvda"
  imds_support        = "v2.0" # Enforce usage of IMDSv2. You can safely remove this line if your application explicitly doesn't support it.
  ebs_block_device {
    device_name = "/dev/xvda"
    snapshot_id = "snap-xxxxxxxx"
    volume_size = 8
  }
}
resource "aws_ebs_volume" "example" {
  availability_zone = "us-west-2a"
  size              = 40

  tags = {
    Name = "HelloWorld"
  }
}
