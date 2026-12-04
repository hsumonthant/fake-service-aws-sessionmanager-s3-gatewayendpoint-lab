
#####################################################
# enter ami folder then run under command step by step

# To check packer version
packer version

# To check Amazon plugin
packer plugins installed

# To check AWS Authentication
aws sts get-caller-identity --no-cli-pager

# To do packer initialize
packer init .

# To add plugin requirements
nano fake_service_images.pkr.hcl
packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "1.8.4"
    }
  }
}

# Run again
packer init .

# To check packer validate
packer validate -var-file=variables.pkrvars.hcl .

# To check packer source blocks
grep -n 'source "amazon-ebs"' fake_service_images.pkr.hcl

## packer fmt fake_service_images.pkr.hcl
## packer validate -var-file=variables.pkrvars.hcl .

# To build 3 AMI
packer build -parallel-builds=1 -var-file=variables.pkrvars.hcl .

# cd ..
####################################

# back to main folder
# check terraform fmt
terraform fmt
terraform init
terraform validate

# To check AWS account
aws sts get-caller-identity \
  --profile husmonthant \
  --no-cli-pager

# To run terraform plan
 terraform plan
 terraform apply

### To check session manager connection
terraform output

"instance01" = "aws ssm start-session --target i-043807849dc3a0156 --region ap-southeast-1 --profile husmonthant"
"instance02" = "aws ssm start-session --target i-01389a2b997653a14 --region ap-southeast-1 --profile husmonthant"
"instance03" = "aws ssm start-session --target i-07a50a960de0cd9ce --region ap-southeast-1 --profile husmonthant"

# ip addr
# hostname
# exit

# To enter Customer EC2 with Session Manager === instance 01 ( customer)
aws ssm start-session \
  --target i-043807849dc3a0156 \
  --region ap-southeast-1 \
  --profile husmonthant

# To check SSM Agent Status
sudo systemctl status amazon-ssm-agent

# exit

# account ( instance 02)
aws ssm start-session \
  --target i-01389a2b997653a14 \
  --region ap-southeast-1 \
  --profile husmonthant

# To check SSM Agent status
sudo systemctl status amazon-ssm-agent

# exit

# statement ( instance 03 )
aws ssm start-session \
  --target i-07a50a960de0cd9ce \
  --region ap-southeast-1 \
  --profile husmonthant

# To check SSM Agent Status
sudo systemctl status amazon-ssm-agent

# exit

# To enter Customer EC2
aws ssm start-session \
  --target i-043807849dc3a0156 \
  --region ap-southeast-1 \
  --profile husmonthant

# To check Customer Service
curl http://localhost:3333

# Port Forwarding
aws ssm start-session \
  --target i-043807849dc3a0156 \
  --document-name AWS-StartPortForwardingSession \
  --parameters '{"portNumber":["3333"],"localPortNumber":["3333"]}' \
  --region ap-southeast-1 \
  --profile husmonthant

# open in browser
 http://localhost:3333/ui

# Enter Customer EC2 with SSM
aws ssm start-session \
  --target i-043807849dc3a0156 \
  --region ap-southeast-1 \
  --profile husmonthant

# To check Docker in EC2
sudo docker ps -a

# exit

# To check Account EC2 with SSM
aws ssm start-session \
  --target i-01389a2b997653a14 \
  --region ap-southeast-1 \
  --profile husmonthant

# To check Docker in EC2
sudo docker ps -a

# exit

# To check Statement EC2 with SSM
aws ssm start-session \
  --target i-07a50a960de0cd9ce \
  --region ap-southeast-1 \
  --profile husmonthant

# To check Docker in EC2
sudo docker ps -a

# Clean up
terraform destroy -auto-approve
