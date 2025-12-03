variable "subnet_id" {}
variable "security_group" {}
variable "key_name" {}
variable "private_key_path" {}
variable "ami" { default = "ami-0ecb62995f68bb549" }
variable "instance_type" { default = "t2.micro" }
variable "provision_commands" {
  type = list(string)
  default = [
    "mkdir -p /home/ubuntu/flaskapp",
    "sudo apt update -y",
    "sudo apt install -y python3 python3-pip python3-venv",
    "python3 -m venv /home/ubuntu/flaskapp/venv",
    "/home/ubuntu/flaskapp/venv/bin/pip install Flask",
    "bash -c 'source /home/ubuntu/flaskapp/venv/bin/activate && python3 /home/ubuntu/flaskapp/app.py > /home/ubuntu/flaskapp/app.log 2>&1 &'"
  ]
}
