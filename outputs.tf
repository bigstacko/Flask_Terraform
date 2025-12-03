output "instance_public_ip" { value = module.compute.public_ip }
output "flask_app_url" { value = "http://${module.compute.public_ip}:5000" }
