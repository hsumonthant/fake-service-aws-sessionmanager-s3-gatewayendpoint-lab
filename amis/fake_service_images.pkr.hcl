
packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "1.8.4"
    }
  }
}

###################################
# customer_profile_ami
###################################

source "amazon-ebs" "customer" {
  ami_name      = "${var.owner}-customer-fakeservice-{{timestamp}}"
  region        = var.aws_region
  instance_type = var.aws_instance_type

  # Allow SSH only from my public IP
  temporary_security_group_source_cidrs = ["121.46.71.52/32"]

  tags = {
    Name    = "${var.owner}-customer-fakeservice"
    Service = "customer"
  }

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = ["source.amazon-ebs.customer"]

  provisioner "shell" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get install -y docker.io",
      "sudo systemctl enable --now docker",
      "sudo docker pull nicholasjackson/fake-service:v0.23.1",
      "sudo docker run -d --name customer-service --restart unless-stopped -p 3333:3333 -e NAME=customer -e LISTEN_ADDR=0.0.0.0:3333 nicholasjackson/fake-service:v0.23.1",
      "sudo snap remove amazon-ssm-agent || true",
      "sudo apt-get purge -y amazon-ssm-agent || true"
    ]
  }
}

###################################
# account_ami
###################################

source "amazon-ebs" "account" {
  ami_name      = "${var.owner}-account-fakeservice-{{timestamp}}"
  region        = var.aws_region
  instance_type = var.aws_instance_type

  # Allow SSH only from my public IP
  temporary_security_group_source_cidrs = ["121.46.71.52/32"]

  tags = {
    Name    = "${var.owner}-account-fakeservice"
    Service = "account"
  }

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = ["source.amazon-ebs.account"]

  provisioner "shell" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get install -y docker.io",
      "sudo systemctl enable --now docker",
      "sudo docker pull nicholasjackson/fake-service:v0.23.1",
      "sudo docker run -d --name account-service --restart unless-stopped -p 5555:5555 -e NAME=account -e LISTEN_ADDR=0.0.0.0:5555 nicholasjackson/fake-service:v0.23.1",
      "sudo snap remove amazon-ssm-agent || true",
      "sudo apt-get purge -y amazon-ssm-agent || true"
    ]
  }
}

###################################
# statement_ami
###################################

source "amazon-ebs" "statement" {
  ami_name      = "${var.owner}-statement-fakeservice-{{timestamp}}"
  region        = var.aws_region
  instance_type = var.aws_instance_type

  # Allow SSH only from my public IP
  temporary_security_group_source_cidrs = ["121.46.71.52/32"]

  tags = {
    Name    = "${var.owner}-statement-fakeservice"
    Service = "statement"
  }

  source_ami_filter {
    filters = {
      virtualization-type = "hvm"
      name                = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
      root-device-type    = "ebs"
    }
    owners      = ["099720109477"]
    most_recent = true
  }

  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = ["source.amazon-ebs.statement"]

  provisioner "shell" {
    inline = [
      "sudo apt-get update",
      "sudo apt-get install -y docker.io",
      "sudo systemctl enable --now docker",
      "sudo docker pull nicholasjackson/fake-service:v0.23.1",
      "sudo docker run -d --name statement-service --restart unless-stopped -p 7777:7777 -e NAME=statement -e LISTEN_ADDR=0.0.0.0:7777 nicholasjackson/fake-service:v0.23.1",
      "sudo snap remove amazon-ssm-agent || true",
      "sudo apt-get purge -y amazon-ssm-agent || true"
    ]
  }
}
