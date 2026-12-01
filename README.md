# EC2 Sample Web App

This folder contains a minimal sample web application and a user-data script to install NGINX and serve a static page on an EC2 instance.

Files:
- `userdata.sh`: Cloud-init / user-data script that installs NGINX and writes `/var/www/html/index.html`.
- `index.html`: A sample static page (mirrors the page created by `userdata.sh`).

Usage (Terraform `aws_instance` example):

```hcl
resource "aws_instance" "web" {
  ami           = "ami-..."
  instance_type = "t3.micro"

  user_data = file("${path.module}/ec2-sample-app/userdata.sh")

  tags = {
    Name = "sample-ec2-web"
  }
}
```

After the instance boots, NGINX will be installed and the sample page will be available on port 80.
