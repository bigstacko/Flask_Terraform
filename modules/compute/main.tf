resource "aws_instance" "web" {
  ami = var.ami
  instance_type = var.instance_type
  subnet_id = var.subnet_id
  vpc_security_group_ids = [var.security_group]
  key_name = var.key_name

  connection {
    type = "ssh"
    user = "ubuntu"
    private_key = file(var.private_key_path)
    host = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "sudo mkdir -p /home/ubuntu/flaskapp",
      "sudo chown -R ubuntu:ubuntu /home/ubuntu/flaskapp"
    ]
  }

  provisioner "file" {
    source = "${path.root}/app/app.py"
    destination = "/home/ubuntu/flaskapp/app.py"
  }

  provisioner "remote-exec" {
    inline = var.provision_commands
  }
}
